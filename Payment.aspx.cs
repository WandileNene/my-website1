using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class Payment : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["CustomerID"] == null)
                {
                    // Redirect to login page (adjust if you have a different page)
                    Response.Redirect("Login.aspx");
                    return;
                }

                // Clear any selection and hide payment details
                GridView1.SelectedIndex = -1;
                paymentDetailsSection.Visible = false;
                originalButtons.Visible = true;

                // Ensure grid is visible and shows all quotations
                GridView1.Visible = true;

                // Configure and bind the data source
                ConfigureDataSource();
            }
        }

        private void ConfigureDataSource()
        {
            // The SqlDataSource is already configured in the ASPX with the proper SELECT command
            // We just need to ensure it's bound and parameters are set
            SqlDataSourcePayments.SelectParameters.Clear();

            // Add parameters
            SqlDataSourcePayments.SelectParameters.Add("customerId", Session["CustomerID"].ToString());

            if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
            {
                SqlDataSourcePayments.SelectParameters.Add("search", "%" + txtSearch.Text.Trim() + "%");
            }
            else
            {
                // If search is empty, still need the parameter but with wildcard
                SqlDataSourcePayments.SelectParameters.Add("search", "%%");
            }

            GridView1.DataBind();
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            try
            {
                // Safety: ensure a DataKey is selected
                if (GridView1.SelectedDataKey == null)
                {
                    ClearAmountFields();
                    return;
                }

                string selectedQuotationId = GridView1.SelectedDataKey.Value.ToString();

                // Get all rows returned by SqlDataSourcePayments (already filtered by CustomerID and search)
                DataView dv = (DataView)SqlDataSourcePayments.Select(DataSourceSelectArguments.Empty);

                if (dv == null || dv.Count == 0)
                {
                    ClearAmountFields();
                    return;
                }

                // Find the DataRowView that matches the selected quotation_id
                DataRowView matched = null;
                foreach (DataRowView drv in dv)
                {
                    if (drv["quotation_id"] != DBNull.Value &&
                        drv["quotation_id"].ToString().Equals(selectedQuotationId, StringComparison.OrdinalIgnoreCase))
                    {
                        matched = drv;
                        break;
                    }
                }

                if (matched == null)
                {
                    ClearAmountFields();
                    return;
                }

                // Update the GridView to show only the selected row
                DataTable dt = new DataTable();
                dt.Columns.Add("quotation_id");
                dt.Columns.Add("progress_status");
                dt.Columns.Add("initiation_date");
                dt.Columns.Add("estimated_start_date");
                dt.Columns.Add("estimated_end_date");
                dt.Columns.Add("customer_id");
                dt.Columns.Add("total_amount", typeof(decimal));
                dt.Columns.Add("totalPaid", typeof(decimal));
                dt.Columns.Add("paymentDate", typeof(DateTime));

                DataRow row = dt.NewRow();
                row["quotation_id"] = matched["quotation_id"];
                row["progress_status"] = matched["progress_status"];
                row["initiation_date"] = matched["initiation_date"];
                row["estimated_start_date"] = matched["estimated_start_date"];
                row["estimated_end_date"] = matched["estimated_end_date"];
                row["customer_id"] = matched["customer_id"];
                row["total_amount"] = matched["total_amount"];
                row["totalPaid"] = matched["totalPaid"];
                row["paymentDate"] = matched["paymentDate"];
                dt.Rows.Add(row);

                GridView1.DataSourceID = null;
                GridView1.DataSource = dt;
                GridView1.DataBind();

                // Calculate and display payment details
                decimal totalAmount = 0m;
                if (matched["total_amount"] != DBNull.Value)
                {
                    decimal.TryParse(matched["total_amount"].ToString(), out totalAmount);
                }
                txtTotalAmount.Text = totalAmount.ToString("0.00");

                decimal totalPaid = 0m;
                if (matched["totalPaid"] != DBNull.Value)
                {
                    decimal.TryParse(matched["totalPaid"].ToString(), out totalPaid);
                }
                txtAmountPaid.Text = totalPaid.ToString("0.00");

                // amount due = total - lastPaid
                decimal amountDue = totalAmount - totalPaid;
                if (amountDue < 0) amountDue = 0;
                txtAmountDue.Text = amountDue.ToString("0.00");

                // paymentDate (last payment date)
                if (matched["paymentDate"] != DBNull.Value)
                {
                    DateTime pd;
                    if (DateTime.TryParse(matched["paymentDate"].ToString(), out pd))
                    {
                        txtPaymentDate.Text = pd.ToShortDateString();
                    }
                    else
                    {
                        txtPaymentDate.Text = "No payment yet";
                    }
                }
                else
                {
                    txtPaymentDate.Text = "No payment yet";
                }

                // Show payment details section and hide original buttons
                paymentDetailsSection.Visible = true;
                originalButtons.Visible = false;
                GridView1.Visible = true;
            }
            catch (Exception)
            {
                // optional: log the exception
                ClearAmountFields();
                paymentDetailsSection.Visible = false;
                // Optionally show a message to user via a Label control (if you add one)
                //lblMessage.Text = "Error loading payment details.";
            }
        }

        /// <summary>
        /// Fires when the user types in the search box (AutoPostBack=true).
        /// This rebinds the GridView with the SqlDataSource which uses the txtSearch text.
        /// </summary>
        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            // Reset selection and rebind filtered data
            GridView1.SelectedIndex = -1;
            paymentDetailsSection.Visible = false;
            originalButtons.Visible = true;

            // Reconfigure and bind the data source with search filter
            ConfigureDataSource();
        }

        private void ClearAmountFields()
        {
            txtAmountPaid.Text = "0.00";
            txtAmountDue.Text = "0.00";
            txtPaymentDate.Text = "No payment yet";
            txtTotalAmount.Text = "0.00";
        }

        protected void btnAddPayment_Click(object sender, EventArgs e)
        {
            // Since this button is only visible when a quotation is selected and payment details are shown,
            // we can directly read the pre-filled textbox values

            // Get quotation ID from ViewState (set when row was selected)
            string quotationId = ViewState["SelectedQuotationID"]?.ToString();

            if (!string.IsNullOrEmpty(quotationId))
            {
                // Get the pre-filled values from the textboxes
                decimal amountDue = decimal.Parse(txtAmountDue.Text);

                // Redirect to AddPayment.aspx with quotation ID and amount due
                Response.Redirect($"AddPayment.aspx?quotation_id={quotationId}&amount_due={amountDue}");
            }
            else
            {
                // Fallback - try to get from GridView if ViewState is empty
                if (GridView1.Rows.Count > 0 && GridView1.DataKeys != null && GridView1.DataKeys.Count > 0)
                {
                    quotationId = GridView1.DataKeys[0].Value.ToString();
                    decimal amountDue = decimal.Parse(txtAmountDue.Text);
                    Response.Redirect($"AddPayment.aspx?quotation_id={quotationId}&amount_due={amountDue}");
                }
                else
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "unexpectedError",
                        "alert('Unexpected error: No quotation data available.');", true);
                }
            }
        }

        protected void btnBack_Click(object sender, EventArgs e)
        {
            if (paymentDetailsSection.Visible)
            {
                // Return to full list view
                paymentDetailsSection.Visible = false;
                originalButtons.Visible = true;
                GridView1.SelectedIndex = -1;

                // Reset to use the SqlDataSource for full list
                GridView1.DataSourceID = "SqlDataSourcePayments";
                ConfigureDataSource();
            }
            else
            {
                Response.Redirect("LoggedInViewer.aspx");
            }
        }
    }
}
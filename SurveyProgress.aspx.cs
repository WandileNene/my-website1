using System;
using System.Data.SqlClient;
using System.Configuration;
using System.Web;
using System.Web.UI;
using System.Data;

namespace MES_M4
{
    public partial class SurveyProgress : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ConfigureDataSource();
                GridView1.Visible = true;
                statusSection.Visible = false;
            }
        }

        private void ConfigureDataSource()
        {
            var userInfo = GetCurrentUserInfo();

            if (string.IsNullOrEmpty(userInfo.Email))
            {
                Response.Redirect("Login.aspx");
                return;
            }

            // Build the SQL query based on user role from session
            string baseQuery = @"
                SELECT q.quotation_id, q.progress_status, q.initiation_date 
                FROM Quotation q 
                WHERE 1=1";

            // Add role-based filtering using session role
            if (userInfo.Role == "Manager" || userInfo.Role == "Admin" || userInfo.UserType == "Manager" || userInfo.UserType == "Admin")
            {
                // Manager/Admin sees all quotations
                // No additional filters needed
            }
            else if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
            {
                baseQuery += @"
                    AND EXISTS (
                        SELECT 1 FROM Assigned_Surveyor a 
                        INNER JOIN Staff s ON a.staff_id = s.staff_id 
                        WHERE a.quotation_id = q.quotation_id 
                        AND s.email = @user_email
                    )";
            }
            else if (userInfo.UserType == "Customer")
            {
                // ✅ CORRECTED: Use CustomerID directly from Quotation table
                baseQuery += " AND q.customer_id = @customer_id";
            }
            else
            {
                baseQuery += " AND 1=0"; // No access for unknown roles
            }

            // Add search filter if applicable
            if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
            {
                baseQuery += " AND q.quotation_id LIKE @search_id";
            }

            SqlDataSource1.SelectCommand = baseQuery;
            SqlDataSource1.SelectParameters.Clear();

            // Add parameters based on role
            if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
            {
                SqlDataSource1.SelectParameters.Add("user_email", userInfo.Email);
            }
            else if (userInfo.UserType == "Customer")
            {
                // ✅ CORRECTED: Convert CustomerID to integer
                if (int.TryParse(userInfo.CustomerID, out int customerId))
                {
                    SqlDataSource1.SelectParameters.Add("customer_id", customerId.ToString());
                }
                else
                {
                    // If CustomerID is invalid, show no results
                    SqlDataSource1.SelectCommand += " AND 1=0";
                }
            }

            if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
            {
                SqlDataSource1.SelectParameters.Add("search_id", "%" + txtSearch.Text.Trim() + "%");
            }

            GridView1.DataBind();
        }

        // ✅ UPDATED METHOD: Now includes CustomerID
        private (string Email, string Role, string UserType, string CustomerID) GetCurrentUserInfo()
        {
            try
            {
                // Try multiple session variable names (with fallbacks)
                string email = Session["Email"]?.ToString() ??
                              Session["email"]?.ToString() ??
                              Session["Username"]?.ToString();

                string role = Session["Role"]?.ToString() ??
                              Session["role"]?.ToString();

                string userType = Session["UserType"]?.ToString();
                string customerID = Session["CustomerID"]?.ToString();

                if (string.IsNullOrEmpty(email))
                {
                    Response.Redirect("~/Account/Login.aspx");
                    return (null, null, null, null);
                }

                return (email, role, userType, customerID);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"User info error: {ex.Message}");
                Response.Redirect("~/Account/Login.aspx");
                return (null, null, null, null);
            }
        }

        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            ConfigureDataSource();
        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            if (GridView1.SelectedRow != null)
            {
                string quotationID = GridView1.SelectedDataKey.Value.ToString();
                var userInfo = GetCurrentUserInfo();

                if (string.IsNullOrEmpty(userInfo.Email))
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                ShowSurveyStatus(quotationID, userInfo);
            }
        }

        // ✅ UPDATED METHOD: Now uses the 4-field tuple including CustomerID
        private void ShowSurveyStatus(string quotationID, (string Email, string Role, string UserType, string CustomerID) userInfo)
        {
            string status = null;
            string connString = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

            using (SqlConnection conn = new SqlConnection(connString))
            {
                string query = @"SELECT progress_status FROM Quotation WHERE quotation_id = @quotation_id";

                SqlCommand cmd = new SqlCommand(query, conn);
                cmd.Parameters.AddWithValue("@quotation_id", quotationID);

                conn.Open();
                object result = cmd.ExecuteScalar();
                if (result != null)
                    status = result.ToString();
            }

            // Show only the selected row in GridView with role-based filtering
            DataTable dt = new DataTable();
            using (SqlConnection conn = new SqlConnection(connString))
            {
                string baseQuery = @"SELECT q.quotation_id, q.progress_status, q.initiation_date 
                                FROM Quotation q 
                                WHERE q.quotation_id = @quotation_id";

                // Add role-based filtering for the single row query
                if (userInfo.Role == "Manager" || userInfo.Role == "Admin" || userInfo.UserType == "Manager" || userInfo.UserType == "Admin")
                {
                    // No additional filters for Manager/Admin
                }
                else if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                {
                    baseQuery += @"
                        AND EXISTS (
                            SELECT 1 FROM Assigned_Surveyor a 
                            INNER JOIN Staff s ON a.staff_id = s.staff_id 
                            WHERE a.quotation_id = q.quotation_id 
                            AND s.email = @user_email
                        )";
                }
                else if (userInfo.UserType == "Customer")
                {
                    // ✅ CORRECTED: Use CustomerID directly from Quotation table
                    baseQuery += " AND q.customer_id = @customer_id";
                }
                else
                {
                    baseQuery += " AND 1=0";
                }

                SqlCommand cmd = new SqlCommand(baseQuery, conn);
                cmd.Parameters.AddWithValue("@quotation_id", quotationID);

                if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                {
                    cmd.Parameters.AddWithValue("@user_email", userInfo.Email);
                }
                else if (userInfo.UserType == "Customer")
                {
                    // ✅ CORRECTED: Convert CustomerID to integer
                    if (int.TryParse(userInfo.CustomerID, out int customerId))
                    {
                        cmd.Parameters.AddWithValue("@customer_id", customerId);
                    }
                    else
                    {
                        // If CustomerID is invalid, return empty data table
                        statusSection.Visible = false;
                        ScriptManager.RegisterStartupScript(this, GetType(), "invalidCustomerID",
                            "alert('Invalid customer ID.');", true);
                        return;
                    }
                }

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }

            if (dt.Rows.Count == 0)
            {
                statusSection.Visible = false;
                ScriptManager.RegisterStartupScript(this, GetType(), "accessDenied",
                    "alert('You do not have permission to view this quotation.');", true);
                return;
            }

            GridView1.DataSourceID = null;
            GridView1.DataSource = dt;
            GridView1.DataBind();

            GridView1.Visible = true;
            statusSection.Visible = true;
            ResetStatusCircles();

            if (string.IsNullOrEmpty(status))
                return;

            switch (status)
            {
                case "Pending":
                    stepPending.Attributes["class"] = "status-circle status-active";
                    break;
                case "Reviewed":
                    stepPending.Attributes["class"] = "status-circle status-active";
                    stepReviewed.Attributes["class"] = "status-circle status-active";
                    break;
                case "Approved":
                    stepPending.Attributes["class"] = "status-circle status-active";
                    stepReviewed.Attributes["class"] = "status-circle status-active";
                    stepApproved.Attributes["class"] = "status-circle status-active";
                    break;
                case "In Progress":
                    stepPending.Attributes["class"] = "status-circle status-active";
                    stepReviewed.Attributes["class"] = "status-circle status-active";
                    stepApproved.Attributes["class"] = "status-circle status-active";
                    stepInProgress.Attributes["class"] = "status-circle status-active";
                    break;
                case "Completed":
                    stepPending.Attributes["class"] = "status-circle status-active";
                    stepReviewed.Attributes["class"] = "status-circle status-active";
                    stepApproved.Attributes["class"] = "status-circle status-active";
                    stepInProgress.Attributes["class"] = "status-circle status-active";
                    stepCompleted.Attributes["class"] = "status-circle status-active";
                    break;
            }
        }

        private void ResetStatusCircles()
        {
            stepPending.Attributes["class"] = "status-circle";
            stepReviewed.Attributes["class"] = "status-circle";
            stepApproved.Attributes["class"] = "status-circle";
            stepInProgress.Attributes["class"] = "status-circle";
            stepCompleted.Attributes["class"] = "status-circle";
        }

        protected void backBtn_Click(object sender, EventArgs e)
        {
            if (statusSection.Visible)
            {
                statusSection.Visible = false;
                GridView1.Visible = true;
                GridView1.SelectedIndex = -1;
                GridView1.DataSourceID = "SqlDataSource1";
                ConfigureDataSource();
            }
        }
    }
}
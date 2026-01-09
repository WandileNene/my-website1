using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class ManageSurveys : System.Web.UI.Page
    {
        string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadQuotations();
        }

        private void LoadQuotations()
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT q.quotation_id, c.name AS CustomerName, q.initiation_date, 
                           q.estimated_start_date, q.estimated_end_date, q.total_amount, q.progress_status
                    FROM Quotation q
                    INNER JOIN Customer c ON q.customer_id = c.customer_id";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridViewSurveys.DataSource = dt;
                GridViewSurveys.DataBind();
            }
        }

        protected void txtCustomerSearch_TextChanged(object sender, EventArgs e)
        {
            string search = txtCustomerSearch.Text.Trim();
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT q.quotation_id, c.name AS CustomerName, q.initiation_date, 
                           q.estimated_start_date, q.estimated_end_date, q.total_amount, q.progress_status
                    FROM Quotation q
                    INNER JOIN Customer c ON q.customer_id = c.customer_id
                    WHERE c.name LIKE '%' + @search + '%'";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@search", search);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                GridViewSurveys.DataSource = dt;
                GridViewSurveys.DataBind();
            }
        }

        private List<KeyValuePair<int, string>> GetAllSurveyors()
        {
            List<KeyValuePair<int, string>> staff = new List<KeyValuePair<int, string>>();
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "SELECT staff_id, name FROM Staff";
                SqlCommand cmd = new SqlCommand(query, con);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();
                while (reader.Read())
                    staff.Add(new KeyValuePair<int, string>(Convert.ToInt32(reader["staff_id"]), reader["name"].ToString()));
            }
            return staff;
        }

        protected void GridViewSurveys_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridViewSurveys.EditIndex = e.NewEditIndex;
            LoadQuotations();
        }

        protected void GridViewSurveys_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridViewSurveys.EditIndex = -1;
            LoadQuotations();
        }

        protected void GridViewSurveys_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int quotationId = Convert.ToInt32(GridViewSurveys.DataKeys[e.RowIndex].Value);
            TextBox txtStart = (TextBox)GridViewSurveys.Rows[e.RowIndex].FindControl("txtStart");
            TextBox txtEnd = (TextBox)GridViewSurveys.Rows[e.RowIndex].FindControl("txtEnd");
            DropDownList ddlStatus = (DropDownList)GridViewSurveys.Rows[e.RowIndex].FindControl("ddlStatus");

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"UPDATE Quotation SET estimated_start_date=@start, 
                                 estimated_end_date=@end, progress_status=@status
                                 WHERE quotation_id=@id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@start", txtStart.Text);
                cmd.Parameters.AddWithValue("@end", txtEnd.Text);
                cmd.Parameters.AddWithValue("@status", ddlStatus.SelectedValue);
                cmd.Parameters.AddWithValue("@id", quotationId);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            GridViewSurveys.EditIndex = -1;
            LoadQuotations();
        }

        protected void btnAddSurveyor_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            GridViewRow row = (GridViewRow)btn.NamingContainer;
            int quotationId = Convert.ToInt32(btn.CommandArgument);
            DropDownList ddl = (DropDownList)row.FindControl("ddlSurveyors");
            int staffId = Convert.ToInt32(ddl.SelectedValue);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "INSERT INTO Assigned_Surveyor (quotation_id, staff_id) VALUES(@qid,@sid)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@qid", quotationId);
                cmd.Parameters.AddWithValue("@sid", staffId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
            // Refresh edit row
            int editIndex = row.RowIndex;
            GridViewSurveys.EditIndex = editIndex;
            LoadQuotations();

            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                $"Swal.fire('Added','Surveyor added successfully','success');", true);
        }

        // This is the new Remove for existing surveyors (in Repeater)
        protected void btnRemoveExisting_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int assignedSurveyorId = Convert.ToInt32(btn.CommandArgument);

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "DELETE FROM Assigned_Surveyor WHERE assigned_surveyor_id = @id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@id", assignedSurveyorId);
                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Keep the row in edit mode
            int editIndex = GridViewSurveys.EditIndex;
            LoadQuotations();
            GridViewSurveys.EditIndex = editIndex;
            ScriptManager.RegisterStartupScript(this, GetType(), "alert", "Swal.fire('Removed','Surveyor removed successfully','info');", true);

        }

        protected void GridViewSurveys_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                int quotationId = Convert.ToInt32(GridViewSurveys.DataKeys[e.Row.RowIndex].Value);

                Repeater rptAssigned = (Repeater)e.Row.FindControl("rptAssignedSurveyors");
                HtmlGenericControl addSurveyorPanel = (HtmlGenericControl)e.Row.FindControl("addSurveyorPanel");


                // Bind Repeater
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT asv.assigned_surveyor_id, s.name AS StaffName
                             FROM Assigned_Surveyor asv
                             INNER JOIN Staff s ON asv.staff_id = s.staff_id
                             WHERE asv.quotation_id = @quotation_id";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@quotation_id", quotationId);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    rptAssigned.DataSource = dt;
                    rptAssigned.DataBind();
                }

                // Show Remove buttons and Add panel only in edit mode
                bool isEditing = e.Row.RowIndex == GridViewSurveys.EditIndex;
                foreach (RepeaterItem item in rptAssigned.Items)
                {
                    Button btnRemove = (Button)item.FindControl("btnRemoveExisting");
                    if (btnRemove != null)
                        btnRemove.Visible = isEditing;
                }

                if (addSurveyorPanel != null)
                    addSurveyorPanel.Visible = isEditing;

                // Bind Add dropdown if editing
                
                    DropDownList ddlSurveyors = (DropDownList)e.Row.FindControl("ddlSurveyors");
                    ddlSurveyors.DataSource = GetAllSurveyors();
                    ddlSurveyors.DataTextField = "Value";
                    ddlSurveyors.DataValueField = "Key";
                    ddlSurveyors.DataBind();
                

                // Status controls
                if (isEditing)
                {
                    DropDownList ddlStatus = (DropDownList)e.Row.FindControl("ddlStatus");
                    Label lblStatus = (Label)e.Row.FindControl("lblStatus");
                    string status = DataBinder.Eval(e.Row.DataItem, "progress_status").ToString();

                    if (lblStatus != null) lblStatus.Visible = false;
                    if (ddlStatus != null)
                    {
                        ddlStatus.Visible = true;
                        if (ddlStatus.Items.FindByValue(status) == null)
                            ddlStatus.Items.Add(new ListItem(status, status));
                        ddlStatus.SelectedValue = status;
                        ddlStatus.Enabled = status == "Pending" || status == "Reviewed";
                    }
                }
                else
                {
                    Label lblStatus = (Label)e.Row.FindControl("lblStatus");
                    DropDownList ddlStatus = (DropDownList)e.Row.FindControl("ddlStatus");
                    if (lblStatus != null) lblStatus.Visible = true;
                    if (ddlStatus != null) ddlStatus.Visible = false;
                }
            }
        }






        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoggedInViewer.aspx");
        }
    }
}

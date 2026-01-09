using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class UploadData : System.Web.UI.Page
    {
        string connectionString = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                pnlSites.Visible = false;
                pnlUploadData.Visible = false;

                // 🆕 Load all sites when page first loads
                LoadAllSites();
            }
        }

        // 🆕 NEW METHOD: Load all sites for the current user when page loads
        private void LoadAllSites()
        {
            try
            {
                var userInfo = GetCurrentUserInfo();

                if (string.IsNullOrEmpty(userInfo.Email))
                {
                    return; // Already redirected to login
                }

                DataTable dt = new DataTable();

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "";

                    // ROLE-BASED QUERIES
                    if (userInfo.Role == "Manager" || userInfo.Role == "Admin" || userInfo.UserType == "Manager" || userInfo.UserType == "Admin")
                    {
                        // Manager/Admin sees ALL sites
                        query = @"SELECT s.site_id, s.name, s.quotation_id, s.Site_Owner_Name, 
                                         q.progress_status AS quotation_status
                                  FROM Site AS s
                                  INNER JOIN Quotation AS q ON s.quotation_id = q.quotation_id";
                    }
                    else if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                    {
                        // Surveyor sees only assigned sites
                        query = @"SELECT s.site_id, s.name, s.quotation_id, s.Site_Owner_Name, 
                                         q.progress_status AS quotation_status
                                  FROM Site AS s
                                  INNER JOIN Assigned_Surveyor AS a ON s.quotation_id = a.quotation_id
                                  INNER JOIN Staff AS sf ON a.staff_id = sf.staff_id
                                  INNER JOIN Quotation AS q ON s.quotation_id = q.quotation_id
                                  WHERE sf.email = @email";
                    }
                    else
                    {
                        ShowAlert("Access Denied", "Your role does not have access to this feature.", "error");
                        return;
                    }

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        // Only add email parameter for Surveyor queries
                        if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                        {
                            cmd.Parameters.AddWithValue("@email", userInfo.Email);
                        }

                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        da.Fill(dt);
                    }
                }

                if (dt.Rows.Count == 0)
                {
                    ShowAlert("No Sites", "No sites found for your account.", "info");
                    pnlSites.Visible = false;
                }
                else
                {
                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                    pnlSites.Visible = true;
                }

                pnlUploadData.Visible = false;
            }
            catch (Exception ex)
            {
                ShowAlert("Load Error", $"An error occurred while loading sites: {ex.Message}", "error");
                System.Diagnostics.Debug.WriteLine($"Load All Sites Error: {ex.ToString()}");
            }
        }

        // 🔍 Search site by name - UPDATED to filter existing data or requery
        protected void txtSearch_TextChanged(object sender, EventArgs e)
        {
            try
            {
                string search = txtSearch.Text.Trim();

                if (!string.IsNullOrEmpty(search))
                {
                    // Option 1: Filter existing GridView data (faster, no DB call)
                    FilterExistingData(search);

                    // Option 2: Uncomment below to query database again (always fresh data)
                    // SearchInDatabase(search);
                }
                else
                {
                    // If search is empty, reload all sites
                    LoadAllSites();
                }
            }
            catch (Exception ex)
            {
                ShowAlert("Search Error", $"An error occurred during search: {ex.Message}", "error");
            }
        }

        // 🆕 NEW METHOD: Filter existing GridView data without database call
        private void FilterExistingData(string searchTerm)
        {
            if (GridView1.DataSource != null)
            {
                DataTable dt = (DataTable)GridView1.DataSource;
                DataTable filteredDt = dt.Clone();

                string lowerSearch = searchTerm.ToLower();

                foreach (DataRow row in dt.Rows)
                {
                    if (row["name"].ToString().ToLower().Contains(lowerSearch) ||
                        row["Site_Owner_Name"].ToString().ToLower().Contains(lowerSearch) ||
                        row["quotation_id"].ToString().ToLower().Contains(lowerSearch))
                    {
                        filteredDt.ImportRow(row);
                    }
                }

                if (filteredDt.Rows.Count == 0)
                {
                    ShowAlert("No Results", $"No sites found matching '{searchTerm}'.", "info");
                    pnlSites.Visible = false;
                }
                else
                {
                    GridView1.DataSource = filteredDt;
                    GridView1.DataBind();
                    pnlSites.Visible = true;
                }
            }
            else
            {
                // If no existing data, search in database
                SearchInDatabase(searchTerm);
            }
        }

        // 🆕 NEW METHOD: Search in database (always fresh data)
        private void SearchInDatabase(string searchTerm)
        {
            var userInfo = GetCurrentUserInfo();

            if (string.IsNullOrEmpty(userInfo.Email))
            {
                return;
            }

            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "";

                if (userInfo.Role == "Manager" || userInfo.Role == "Admin" || userInfo.UserType == "Manager" || userInfo.UserType == "Admin")
                {
                    query = @"SELECT s.site_id, s.name, s.quotation_id, s.Site_Owner_Name, 
                                     q.progress_status AS quotation_status
                              FROM Site AS s
                              INNER JOIN Quotation AS q ON s.quotation_id = q.quotation_id
                              WHERE s.name LIKE '%'+@search+'%' 
                                 OR s.Site_Owner_Name LIKE '%'+@search+'%'
                                 OR s.quotation_id LIKE '%'+@search+'%'";
                }
                else if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                {
                    query = @"SELECT s.site_id, s.name, s.quotation_id, s.Site_Owner_Name, 
                                     q.progress_status AS quotation_status
                              FROM Site AS s
                              INNER JOIN Assigned_Surveyor AS a ON s.quotation_id = a.quotation_id
                              INNER JOIN Staff AS sf ON a.staff_id = sf.staff_id
                              INNER JOIN Quotation AS q ON s.quotation_id = q.quotation_id
                              WHERE sf.email = @email 
                                AND (s.name LIKE '%'+@search+'%' 
                                  OR s.Site_Owner_Name LIKE '%'+@search+'%'
                                  OR s.quotation_id LIKE '%'+@search+'%')";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                    {
                        cmd.Parameters.AddWithValue("@email", userInfo.Email);
                    }
                    cmd.Parameters.AddWithValue("@search", searchTerm);

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(dt);
                }
            }

            if (dt.Rows.Count == 0)
            {
                ShowAlert("No Results", $"No sites found matching '{searchTerm}'.", "info");
                pnlSites.Visible = false;
            }
            else
            {
                GridView1.DataSource = dt;
                GridView1.DataBind();
                pnlSites.Visible = true;
            }
        }

        // ✅ CORRECTED: Get user info with proper session variable names
        private (string Email, string Role, string UserType) GetCurrentUserInfo()
        {
            try
            {
                string email = Session["Email"]?.ToString() ??
                              Session["email"]?.ToString() ??
                              Session["Username"]?.ToString();

                string role = Session["Role"]?.ToString() ??
                              Session["role"]?.ToString();

                string userType = Session["UserType"]?.ToString();

                if (string.IsNullOrEmpty(email))
                {
                    ShowAlert("Session Expired", "Please login again.", "error");
                    Response.Redirect("~/Account/Login.aspx");
                    return (null, null, null);
                }

                if (string.IsNullOrEmpty(role))
                {
                    role = GetUserRole(email);
                }

                return (email, role, userType);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"User info error: {ex.Message}");
                Response.Redirect("~/Account/Login.aspx");
                return (null, null, null);
            }
        }

        // ✅ METHOD: Get user role from database
        private string GetUserRole(string email)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"SELECT r.role_name 
                                    FROM Staff AS s
                                    INNER JOIN Role AS r ON s.role_id = r.role_id
                                    WHERE s.email = @email";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@email", email);
                        con.Open();
                        var result = cmd.ExecuteScalar();
                        return result?.ToString() ?? "Unknown";
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Role check error: {ex.Message}");
                return "Error";
            }
        }

        // ✅ METHOD: Reusable alert function
        private void ShowAlert(string title, string message, string type)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                $"Swal.fire('{title}', '{message.Replace("'", "\\'")}', '{type}');", true);
        }

        // 📋 Handle "Upload Data" button in GridView
        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "UploadData")
            {
                try
                {
                    var userInfo = GetCurrentUserInfo();
                    if (string.IsNullOrEmpty(userInfo.Email))
                    {
                        return;
                    }

                    string siteId = e.CommandArgument.ToString();

                    // ✅ Validate if this site is allowed to have data uploaded
                    string currentStatus = GetQuotationStatus(siteId, userInfo.Email, userInfo.Role);

                    if (currentStatus != "In Progress")
                    {
                        string statusMessage = GetStatusMessage(currentStatus);
                        ShowAlert("Access Denied",
                                 $"You are not allowed to upload data for this site. {statusMessage}", "error");
                        return;
                    }

                    // Show only the selected row
                    DataTable dt = GetSiteDetails(siteId, userInfo.Email, userInfo.Role);

                    if (dt.Rows.Count > 0)
                    {
                        GridView1.DataSource = dt;
                        GridView1.DataBind();

                        ViewState["SelectedSiteID"] = siteId;

                        pnlSites.Visible = true;
                        pnlUploadData.Visible = true;
                    }
                    else
                    {
                        ShowAlert("Error", "Site details not found.", "error");
                    }
                }
                catch (Exception ex)
                {
                    ShowAlert("Error", $"An error occurred: {ex.Message}", "error");
                }
            }
        }

        // ✅ METHOD: Get current quotation status with role support
        private string GetQuotationStatus(string siteId, string email, string role)
        {
            try
            {
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = "";

                    if (role == "Manager" || role == "Admin")
                    {
                        query = @"SELECT q.progress_status 
                                FROM Site AS s 
                                INNER JOIN Quotation AS q ON s.quotation_id = q.quotation_id
                                WHERE s.site_id = @site_id";
                    }
                    else
                    {
                        query = @"SELECT q.progress_status 
                                FROM Site AS s 
                                INNER JOIN Assigned_Surveyor AS a ON s.quotation_id = a.quotation_id 
                                INNER JOIN Staff AS sf ON a.staff_id = sf.staff_id 
                                INNER JOIN Quotation AS q ON s.quotation_id = q.quotation_id
                                WHERE sf.email = @email AND s.site_id = @site_id";
                    }

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@site_id", siteId);
                        if (role != "Manager" && role != "Admin")
                        {
                            cmd.Parameters.AddWithValue("@email", email);
                        }

                        con.Open();
                        var result = cmd.ExecuteScalar();
                        return result?.ToString() ?? "Unknown";
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Status check error: {ex.Message}");
                return "Error";
            }
        }

        // ✅ METHOD: Get site details with role support
        private DataTable GetSiteDetails(string siteId, string email, string role)
        {
            DataTable dt = new DataTable();

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = "";

                if (role == "Manager" || role == "Admin")
                {
                    query = @"SELECT s.site_id, s.name, s.quotation_id, s.Site_Owner_Name, 
                                     q.progress_status AS quotation_status
                              FROM Site AS s 
                              INNER JOIN Quotation AS q ON s.quotation_id = q.quotation_id
                              WHERE s.site_id = @site_id";
                }
                else
                {
                    query = @"SELECT s.site_id, s.name, s.quotation_id, s.Site_Owner_Name, 
                                     q.progress_status AS quotation_status
                              FROM Site AS s 
                              INNER JOIN Assigned_Surveyor AS a ON s.quotation_id = a.quotation_id 
                              INNER JOIN Staff AS sf ON a.staff_id = sf.staff_id 
                              INNER JOIN Quotation AS q ON s.quotation_id = q.quotation_id
                              WHERE sf.email = @email AND s.site_id = @site_id";
                }

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@site_id", siteId);
                    if (role != "Manager" && role != "Admin")
                    {
                        cmd.Parameters.AddWithValue("@email", email);
                    }

                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    da.Fill(dt);
                }
            }

            return dt;
        }

        // 🔘 Conditionally enable/disable Upload Data button based on quotation status
        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string quotationStatus = DataBinder.Eval(e.Row.DataItem, "quotation_status")?.ToString() ?? "";

                LinkButton btn = (LinkButton)e.Row.FindControl("lnkUpload");

                if (btn != null)
                {
                    var userInfo = GetCurrentUserInfo();
                    string role = userInfo.Role ?? userInfo.UserType ?? "";

                    if (quotationStatus.Equals("In Progress", StringComparison.OrdinalIgnoreCase) &&
                        (role == "Surveyor" || userInfo.UserType == "Surveyor"))
                    {
                        btn.Enabled = true;
                        btn.CssClass = "btn btn-sm btn-primary";
                        btn.ToolTip = "Click to upload survey data";
                    }
                    else
                    {
                        btn.Enabled = false;
                        btn.CssClass = "btn btn-sm btn-secondary disabled";

                        if (role != "Surveyor" && userInfo.UserType != "Surveyor")
                        {
                            btn.ToolTip = "Upload data is only available for Surveyors";
                        }
                        else
                        {
                            btn.ToolTip = $"Upload not available. Quotation status: {quotationStatus}";
                        }
                    }
                }
            }
        }

        // 💾 Save button click
        protected void btnSave_Click(object sender, EventArgs e)
        {
            try
            {
                if (ViewState["SelectedSiteID"] == null)
                {
                    ShowAlert("Warning", "Please select a site first.", "warning");
                    return;
                }

                string siteId = ViewState["SelectedSiteID"].ToString();
                var userInfo = GetCurrentUserInfo();

                if (string.IsNullOrEmpty(userInfo.Email))
                {
                    return;
                }

                string currentStatus = GetQuotationStatus(siteId, userInfo.Email, userInfo.Role);

                if (currentStatus != "In Progress")
                {
                    string statusMessage = GetStatusMessage(currentStatus);
                    ShowAlert("Access Denied",
                             $"You are no longer allowed to upload data for this site. {statusMessage}", "error");

                    pnlUploadData.Visible = false;
                    LoadAllSites(); // 🆕 Reload all sites instead of searching
                    return;
                }

                if (userInfo.Role != "Surveyor" && userInfo.UserType != "Surveyor")
                {
                    ShowAlert("Access Denied", "Only Surveyors are allowed to upload survey data.", "error");
                    return;
                }

                string soilType = DropDownList1.SelectedValue;
                string observedFeatures = TextBox1.Text.Trim();
                string zoningInfo = TextBox2.Text.Trim();
                string status = DropDownList2.SelectedValue;
                string siteSketch = TextBox3.Text.Trim();
                string siteElevation = TextBox4.Text.Trim();

                // Validations
                if (soilType == "Select" || string.IsNullOrEmpty(soilType))
                {
                    ShowAlert("Warning", "Please select a soil type.", "warning");
                    return;
                }

                if (string.IsNullOrWhiteSpace(observedFeatures))
                {
                    ShowAlert("Warning", "Please enter observed features.", "warning");
                    return;
                }

                if (string.IsNullOrWhiteSpace(zoningInfo))
                {
                    ShowAlert("Warning", "Please enter zoning information.", "warning");
                    return;
                }

                if (status == "Select" || string.IsNullOrEmpty(status))
                {
                    ShowAlert("Warning", "Please select a status.", "warning");
                    return;
                }

                if (string.IsNullOrWhiteSpace(siteSketch))
                {
                    ShowAlert("Warning", "Please enter a site sketch URL or description.", "warning");
                    return;
                }

                if (string.IsNullOrWhiteSpace(siteElevation))
                {
                    ShowAlert("Warning", "Please enter site elevation details.", "warning");
                    return;
                }

                // ✅ Insert into DB
                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    string query = @"INSERT INTO Survey_Data
                            (site_id, soil_type, observed_features, zoning_info, status, site_sketch_url, site_elevation)
                             VALUES (@site_id, @soil_type, @observed_features, @zoning_info, @status, @site_sketch_url, @site_elevation)";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@site_id", siteId);
                        cmd.Parameters.AddWithValue("@soil_type", soilType);
                        cmd.Parameters.AddWithValue("@observed_features", observedFeatures);
                        cmd.Parameters.AddWithValue("@zoning_info", zoningInfo);
                        cmd.Parameters.AddWithValue("@status", status);
                        cmd.Parameters.AddWithValue("@site_sketch_url", siteSketch);
                        cmd.Parameters.AddWithValue("@site_elevation", siteElevation);

                        con.Open();
                        cmd.ExecuteNonQuery();
                    }
                }

                ShowAlert("Success", "Survey data uploaded successfully!", "success");

                pnlUploadData.Visible = false;
                ClearForm();
                LoadAllSites(); // 🆕 Reload all sites after successful upload
            }
            catch (Exception ex)
            {
                ShowAlert("Error", $"An error occurred: {ex.Message}", "error");
            }
        }

        // ✅ METHOD: Get user-friendly status message
        private string GetStatusMessage(string status)
        {
            switch (status?.ToLower())
            {
                case "completed":
                    return "The quotation has been completed and no further data can be uploaded.";
                case "pending":
                case "pending approval":
                    return "The quotation is pending approval from management.";
                case "approved":
                    return "The quotation has been approved and data upload is no longer allowed.";
                case "rejected":
                case "declined":
                    return "The quotation has been rejected.";
                case "cancelled":
                    return "The quotation has been cancelled.";
                case "unknown":
                    return "The quotation status could not be determined.";
                case "error":
                    return "There was an error checking the quotation status.";
                default:
                    return $"Current quotation status: {status}. Only 'In Progress' quotations allow data upload.";
            }
        }

        // ✅ METHOD: Clear form fields
        private void ClearForm()
        {
            DropDownList1.SelectedIndex = 0;
            TextBox1.Text = "";
            TextBox2.Text = "";
            DropDownList2.SelectedIndex = 0;
            TextBox3.Text = "";
            TextBox4.Text = "";
        }

        // ❌ Cancel button click
        protected void btnCancel_Click(object sender, EventArgs e)
        {
            try
            {
                pnlUploadData.Visible = false;
                Label1.Text = "";

                // Reload all sites when cancel is clicked
                LoadAllSites();
                ShowAlert("Cancelled", "Upload cancelled.", "info");
            }
            catch (Exception ex)
            {
                ShowAlert("Error", $"An error occurred: {ex.Message}", "error");
            }
        }
    }
}
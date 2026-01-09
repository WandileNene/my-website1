using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class RequestSurvey : System.Web.UI.Page
    {
        private readonly string connectionString = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string emailAddress = Session["Email"]?.ToString();
                if (string.IsNullOrEmpty(emailAddress))
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                LoadCustomerData(emailAddress);
                LoadSites(emailAddress);

                // Check for new or updated site from AddSite.aspx
                string newSiteId = Request.QueryString["new_site_id"];
                string updatedSiteId = Request.QueryString["updated_site_id"];

                if (!string.IsNullOrEmpty(newSiteId) && int.TryParse(newSiteId, out int nid))
                {
                    LoadUpdatedSiteForQuotation(nid, false);
                    LoadSites(emailAddress);
                }
                else if (!string.IsNullOrEmpty(updatedSiteId) && int.TryParse(updatedSiteId, out int uid))
                {
                    LoadUpdatedSiteForQuotation(uid, false);
                    LoadSites(emailAddress);
                }

                LoadSelectedSitesFromSession();
                CalculateAndDisplayTotalAmount();
                CalculateAndDisplayEstimatedDates();
            }
        }

        private void LoadSelectedSitesFromSession()
        {
            if (Session["SelectedSites"] != null)
            {
                DataTable selectedSites = (DataTable)Session["SelectedSites"];
                gvCurrentQuotation.DataSource = selectedSites;
                gvCurrentQuotation.DataBind();
                gvCurrentQuotation.Visible = selectedSites.Rows.Count > 0;

                CalculateAndDisplayTotalAmount();
                CalculateAndDisplayEstimatedDates();
            }
            else
            {
                gvCurrentQuotation.Visible = false;
                txtExpectedMinimumAmount.Text = "R 0.00";
            }
        }

        private void LoadUpdatedSiteForQuotation(int siteId, bool clearExisting = false)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = @"
            SELECT s.site_id, s.Name AS name, s.visualDescription, s.distanceToSite,
                   s.infrastructureDetails, s.terrainType, s.streetNumber, s.streetName,
                   s.suburb, s.city, s.postalCode, s.province, s.quotation_id, s.Site_Owner_Name,
                   STUFF((
                      SELECT ', ' + st.typename
                      FROM Site_Survey ss
                      JOIN Survey_Type st ON ss.surveyType_id = st.surveyType_id
                      WHERE ss.site_id = s.site_id
                      FOR XML PATH('')), 1, 2, '') AS SurveyTypes
            FROM Site s
            WHERE s.site_id = @site_id";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@site_id", siteId);
                    using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                    {
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count == 0) return;

                        DataTable existingQuotationData;

                        // Check if we should clear existing sites or keep them - using SESSION
                        if (clearExisting || Session["SelectedSites"] == null)
                        {
                            existingQuotationData = CreateSelectedSitesTable();
                        }
                        else
                        {
                            existingQuotationData = (DataTable)Session["SelectedSites"];
                        }

                        // Check if site already exists in the quotation grid (for updates)
                        bool alreadyAdded = existingQuotationData.AsEnumerable()
                            .Any(r => r["site_id"].ToString() == siteId.ToString());

                        DataRow sourceRow = dt.Rows[0];

                        if (alreadyAdded)
                        {
                            // UPDATE existing row with fresh data (same site_id - normal update)
                            foreach (DataRow row in existingQuotationData.Rows)
                            {
                                if (row["site_id"].ToString() == siteId.ToString())
                                {
                                    row["name"] = sourceRow["name"]?.ToString();
                                    row["visualDescription"] = sourceRow["visualDescription"]?.ToString();
                                    row["distanceToSite"] = sourceRow["distanceToSite"]?.ToString();
                                    row["infrastructureDetails"] = sourceRow["infrastructureDetails"]?.ToString();
                                    row["terrainType"] = sourceRow["terrainType"]?.ToString();
                                    row["streetNumber"] = sourceRow["streetNumber"]?.ToString();
                                    row["streetName"] = sourceRow["streetName"]?.ToString();
                                    row["suburb"] = sourceRow["suburb"]?.ToString();
                                    row["city"] = sourceRow["city"]?.ToString();
                                    row["postalCode"] = sourceRow["postalCode"]?.ToString();
                                    row["province"] = sourceRow["province"]?.ToString();
                                    row["quotation_id"] = sourceRow["quotation_id"] != DBNull.Value ? Convert.ToInt32(sourceRow["quotation_id"]) : 0;
                                    row["Site_Owner_Name"] = sourceRow["Site_Owner_Name"]?.ToString();
                                    row["SurveyTypes"] = sourceRow["SurveyTypes"]?.ToString();
                                    break;
                                }
                            }
                        }
                        else
                        {
                            // NEW SITE - Check if we need to remove the old site that was edited
                            string oldSiteId = Session["EditingSiteID"]?.ToString();

                            if (!string.IsNullOrEmpty(oldSiteId))
                            {
                                // REMOVE the old site that was being edited
                                DataRow rowToRemove = existingQuotationData.AsEnumerable()
                                    .FirstOrDefault(r => r["site_id"].ToString() == oldSiteId);

                                if (rowToRemove != null)
                                {
                                    existingQuotationData.Rows.Remove(rowToRemove);
                                }

                                // Clear the editing session
                                Session.Remove("EditingSiteID");
                            }

                            // ADD new row (the updated site)
                            DataRow newRow = existingQuotationData.NewRow();

                            newRow["site_id"] = Convert.ToInt32(sourceRow["site_id"]);
                            newRow["name"] = sourceRow["name"]?.ToString();
                            newRow["visualDescription"] = sourceRow["visualDescription"]?.ToString();
                            newRow["distanceToSite"] = sourceRow["distanceToSite"]?.ToString();
                            newRow["infrastructureDetails"] = sourceRow["infrastructureDetails"]?.ToString();
                            newRow["terrainType"] = sourceRow["terrainType"]?.ToString();
                            newRow["streetNumber"] = sourceRow["streetNumber"]?.ToString();
                            newRow["streetName"] = sourceRow["streetName"]?.ToString();
                            newRow["suburb"] = sourceRow["suburb"]?.ToString();
                            newRow["city"] = sourceRow["city"]?.ToString();
                            newRow["postalCode"] = sourceRow["postalCode"]?.ToString();
                            newRow["province"] = sourceRow["province"]?.ToString();
                            newRow["quotation_id"] = sourceRow["quotation_id"] != DBNull.Value ? Convert.ToInt32(sourceRow["quotation_id"]) : 0;
                            newRow["Site_Owner_Name"] = sourceRow["Site_Owner_Name"]?.ToString();
                            newRow["SurveyTypes"] = sourceRow["SurveyTypes"]?.ToString();

                            existingQuotationData.Rows.Add(newRow);
                        }

                        // Save to SESSION and refresh grid
                        Session["SelectedSites"] = existingQuotationData;
                        gvCurrentQuotation.DataSource = existingQuotationData;
                        gvCurrentQuotation.DataBind();
                        gvCurrentQuotation.Visible = true;

                        CalculateAndDisplayTotalAmount();
                        txtEstimatedStartDate.Text = ""; // Clear start date
                        txtEstimatedEndDate.Text = ""; // Clear end date
                    }
                }
            }
        }

        /// <summary>
        /// Ensure the selected-site datatable uses a consistent schema.
        /// Use this when creating a new "SelectedSites" DataTable.
        /// </summary>
        private DataTable CreateSelectedSitesTable()
        {
            DataTable dt = new DataTable();
            dt.Columns.Add("site_id", typeof(int));
            dt.Columns.Add("name", typeof(string));
            dt.Columns.Add("visualDescription", typeof(string));
            dt.Columns.Add("distanceToSite", typeof(string));
            dt.Columns.Add("infrastructureDetails", typeof(string));
            dt.Columns.Add("terrainType", typeof(string));
            dt.Columns.Add("streetNumber", typeof(string));
            dt.Columns.Add("streetName", typeof(string));
            dt.Columns.Add("suburb", typeof(string));
            dt.Columns.Add("city", typeof(string));
            dt.Columns.Add("postalCode", typeof(string));
            dt.Columns.Add("province", typeof(string));
            dt.Columns.Add("quotation_id", typeof(int));
            dt.Columns.Add("Site_Owner_Name", typeof(string));
            dt.Columns.Add("SurveyTypes", typeof(string)); // optional
            return dt;
        }

        void LoadCustomerData(string email)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand("SELECT Name FROM Customer WHERE emailAddress=@emailAddress", con))
            {
                cmd.Parameters.AddWithValue("@emailAddress", email);
                con.Open();
                var name = cmd.ExecuteScalar();
                if (name != null)
                    txtCustomer.Text = name.ToString();
            }
        }

        private void LoadSites(string email)
        {
            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(@"
                    SELECT s.site_id, s.Name AS name, s.visualDescription, s.distanceToSite,
                           s.infrastructureDetails, s.terrainType, s.streetNumber, s.streetName, s.suburb, s.city, s.postalCode, s.province, s.quotation_id, s.Site_Owner_Name
                    FROM Site s
                    INNER JOIN Quotation q ON s.quotation_id = q.quotation_id
                    INNER JOIN Customer c ON q.customer_id = c.customer_id
                    WHERE c.emailAddress = @emailAddress", con))
            {
                cmd.Parameters.AddWithValue("@emailAddress", email);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count == 0)
                    {
                        gvSites.Visible = false;
                        ScriptManager.RegisterStartupScript(this, GetType(), "NoSitesInfo",
                    "Swal.fire('No Sites Found', 'ℹ️ You currently have no sites. Please add a new site to request a survey.', 'info');", true);
                        btnAddNewSite.Visible = true;
                    }
                    else
                    {
                        gvSites.Visible = true;
                        lblNoSites.Visible = false;
                        btnAddNewSite.Visible = true;

                        gvSites.DataSource = dt;
                        gvSites.DataBind();
                    }
                }
            }
        }

        protected void gvSites_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Get the selected row
            GridViewRow row = gvSites.SelectedRow;
            if (row == null) return;

            // Assume your site_id is in the first column (adjust the index if different)
            int selectedSiteID = 0;
            if (!int.TryParse(row.Cells[1].Text, out selectedSiteID)) return; // Cells[0] is select button

            // Fetch site details from DB
            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(@"
        SELECT site_id, Name AS name, visualDescription, distanceToSite,
               infrastructureDetails, terrainType, streetNumber, streetName,
               suburb, city, postalCode, province, quotation_id, Site_Owner_Name
        FROM Site 
        WHERE site_id = @site_id", con))
            {
                cmd.Parameters.AddWithValue("@site_id", selectedSiteID);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count == 0) return;

                    // Use SESSION instead of ViewState
                    DataTable dtAllSelected = Session["SelectedSites"] as DataTable ?? CreateSelectedSitesTable();

                    // Add if not already added
                    if (!dtAllSelected.AsEnumerable().Any(r => r["site_id"].ToString() == selectedSiteID.ToString()))
                    {
                        DataRow newRow = dtAllSelected.NewRow();
                        DataRow src = dt.Rows[0];

                        newRow["site_id"] = Convert.ToInt32(src["site_id"]);
                        newRow["name"] = src["name"]?.ToString();
                        newRow["visualDescription"] = src["visualDescription"]?.ToString();
                        newRow["distanceToSite"] = src["distanceToSite"]?.ToString();
                        newRow["infrastructureDetails"] = src["infrastructureDetails"]?.ToString();
                        newRow["terrainType"] = src["terrainType"]?.ToString();
                        newRow["streetNumber"] = src["streetNumber"]?.ToString();
                        newRow["streetName"] = src["streetName"]?.ToString();
                        newRow["suburb"] = src["suburb"]?.ToString();
                        newRow["city"] = src["city"]?.ToString();
                        newRow["postalCode"] = src["postalCode"]?.ToString();
                        newRow["province"] = src["province"]?.ToString();
                        newRow["quotation_id"] = src["quotation_id"] != DBNull.Value ? Convert.ToInt32(src["quotation_id"]) : 0;
                        newRow["Site_Owner_Name"] = src["Site_Owner_Name"]?.ToString();
                        newRow["SurveyTypes"] = ""; // optional

                        dtAllSelected.Rows.Add(newRow);
                    }

                    // Save to SESSION
                    Session["SelectedSites"] = dtAllSelected;
                    gvCurrentQuotation.DataSource = dtAllSelected;
                    gvCurrentQuotation.DataBind();
                    gvCurrentQuotation.Visible = true;

                    CalculateAndDisplayTotalAmount();
                    CalculateAndDisplayEstimatedDates();
                }
            }
        }

        protected void gvCurrentQuotation_SelectedIndexChanged(object sender, EventArgs e)
        {
            // Prefer DataKey; fallback to row cell
            int siteId = 0;
            if (gvCurrentQuotation.SelectedDataKey != null && int.TryParse(gvCurrentQuotation.SelectedDataKey.Value.ToString(), out siteId))
            {
                // ok
            }
            else
            {
                if (gvCurrentQuotation.SelectedRow != null && gvCurrentQuotation.SelectedRow.Cells.Count > 1)
                    int.TryParse(gvCurrentQuotation.SelectedRow.Cells[1].Text, out siteId);
            }

            if (siteId <= 0) return;

            // store for editing - using ViewState for page-specific editing state is fine
            ViewState["EditingSiteID"] = siteId;
            btnEditSite.Visible = true;
        }

        protected void btnEditSite_Click(object sender, EventArgs e)
        {
            // Make sure a site is selected in the current quotation grid
            object key = gvCurrentQuotation.SelectedDataKey?.Value;
            if (gvCurrentQuotation.SelectedRow == null && key == null)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "SelectionError",
            "Swal.fire('Selection Required', '❌ Please select a site first from the quotation grid.', 'error');", true);
                return;
            }

            int siteId = 0;
            if (key != null) int.TryParse(key.ToString(), out siteId);
            else if (gvCurrentQuotation.SelectedRow != null && gvCurrentQuotation.SelectedRow.Cells.Count > 1)
                int.TryParse(gvCurrentQuotation.SelectedRow.Cells[1].Text, out siteId);

            if (siteId <= 0)
                ScriptManager.RegisterStartupScript(this, GetType(), "IdentificationError",
           "Swal.fire('Identification Error', '❌ Could not identify the selected site. Please try again.', 'error');", true);
            return;

            // Store editing session with the OLD site ID that we're editing
            Session["EditingSiteID"] = siteId;
            Response.Redirect($"AddSite.aspx?mode=edit&site_id={siteId}");
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            string email = Session["Email"]?.ToString();

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(@"
                    SELECT s.site_id, s.Name AS name, s.visualDescription, s.distanceToSite,
                           s.infrastructureDetails, s.terrainType, s.streetNumber, s.streetName, s.suburb, s.city, s.postalCode, s.province, s.quotation_id, s.Site_Owner_Name
                    FROM Site s
                    INNER JOIN Quotation q ON s.quotation_id = q.quotation_id
                    INNER JOIN Customer c ON q.customer_id = c.customer_id
                    WHERE c.emailAddress = @emailAddress AND s.Name LIKE @Search", con))
            {
                cmd.Parameters.AddWithValue("@emailAddress", email);
                cmd.Parameters.AddWithValue("@Search", "%" + txtSearchSite.Text.Trim() + "%");

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    gvSites.DataSource = dt;
                    gvSites.DataBind();
                }
            }
        }

        protected void btnAddNewSite_Click(object sender, EventArgs e)
        {
            // CLEAR session to start fresh with new quotation
            Session.Remove("CurrentQuotationID");
            Session.Remove("EditingSiteID");
            Response.Redirect("AddSite.aspx");
        }

        private void CalculateAndDisplayTotalAmount()
        {
            decimal ExpectedMinimumAmount = 0;

            if (Session["SelectedSites"] != null)
            {
                DataTable selectedSites = (DataTable)Session["SelectedSites"];

                foreach (DataRow siteRow in selectedSites.Rows)
                {
                    int siteId = Convert.ToInt32(siteRow["site_id"]);
                    decimal siteCost = CalculateSiteSurveyCost(siteId);
                    ExpectedMinimumAmount += siteCost;
                }
            }

            // Update the total amount label
            txtExpectedMinimumAmount.Text = ExpectedMinimumAmount.ToString("C");
        }

        private void CalculateAndDisplayEstimatedDates()
        {
            if (Session["SelectedSites"] == null || ((DataTable)Session["SelectedSites"]).Rows.Count == 0)
            {
                txtEstimatedStartDate.Text = "";
                txtEstimatedEndDate.Text = "";
                return;
            }

            // Start date is 3 days from now
            DateTime startDate = DateTime.Now.AddDays(3);
            txtEstimatedStartDate.Text = startDate.ToString("dd MMMM yyyy");

            // Calculate end date based on total expected duration from all survey types
            int totalDuration = CalculateTotalExpectedDuration();
            DateTime endDate = startDate.AddDays(totalDuration);
            txtEstimatedEndDate.Text = endDate.ToString("dd MMMM yyyy");
        }

        private int CalculateTotalExpectedDuration()
        {
            int totalDuration = 0;

            if (Session["SelectedSites"] != null)
            {
                DataTable selectedSites = (DataTable)Session["SelectedSites"];

                foreach (DataRow siteRow in selectedSites.Rows)
                {
                    int siteId = Convert.ToInt32(siteRow["site_id"]);
                    totalDuration += CalculateSiteExpectedDuration(siteId);
                }
            }
            return totalDuration;
        }

        private int CalculateSiteExpectedDuration(int siteId)
        {
            int siteTotalDuration = 0;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                // Assuming your Survey_Type table has an 'expected_duration' column (in days)
                string query = @"
                    SELECT SUM(st.expectedDuration) as total_duration
                    FROM Site_Survey ss
                    INNER JOIN Survey_Type st ON ss.surveyType_id = st.surveyType_id
                    WHERE ss.site_id = @SiteId";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@SiteId", siteId);
                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null && result != DBNull.Value)
                    {
                        siteTotalDuration = Convert.ToInt32(result);
                    }
                }
            }
            return siteTotalDuration;
        }
        private decimal CalculateSiteSurveyCost(int siteId)
        {
            decimal siteMinimumCost = 0;

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT SUM(st.equipment_cost) as Expected_minimum_cost
                    FROM Site_Survey ss
                    INNER JOIN Survey_Type st ON ss.surveyType_id = st.surveyType_id
                    WHERE ss.site_id = @SiteId";

                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@SiteId", siteId);
                    conn.Open();
                    object result = cmd.ExecuteScalar();
                    if (result != null && result != DBNull.Value)
                    {
                        siteMinimumCost = Convert.ToDecimal(result);
                    }
                }
            }
            return siteMinimumCost;
        }
        /// <summary>
        /// Finalize / Save Quotation: if Session has CurrentQuotationID, mark it as 'Submitted' (or final).
        /// Otherwise create new quotation and link selected sites to it.
        /// </summary>
        protected void saveButton_Click(object sender, EventArgs e)
        {
            string emailAddress = Session["Email"]?.ToString();

            if (string.IsNullOrEmpty(emailAddress))
            {
                Response.Redirect("Login.aspx");
                return;
            }

            int currentQuotationId = 0;
            if (Session["CurrentQuotationID"] != null)
            {
                int.TryParse(Session["CurrentQuotationID"].ToString(), out currentQuotationId);
            }

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                if (currentQuotationId > 0)
                {
                    // Mark existing quotation as submitted
                    using (SqlCommand cmdUpdate = new SqlCommand("UPDATE Quotation SET progress_status = @status WHERE quotation_id = @qid", con))
                    {
                        cmdUpdate.Parameters.AddWithValue("@status", "Submitted");
                        cmdUpdate.Parameters.AddWithValue("@qid", currentQuotationId);
                        cmdUpdate.ExecuteNonQuery();
                    }

                    // Ensure selected sites are linked to this quotation - using SESSION
                    LinkSelectedSitesToQuotation((DataTable)Session["SelectedSites"], currentQuotationId, con);
                }
                else
                {
                    // Step 1: Get customer id
                    int customerId = 0;
                    using (SqlCommand cmdGetCustomer = new SqlCommand("SELECT customer_id FROM Customer WHERE emailAddress = @Email", con))
                    {
                        cmdGetCustomer.Parameters.AddWithValue("@Email", emailAddress);
                        object result = cmdGetCustomer.ExecuteScalar();

                        if (result == null)
                        {
                            ScriptManager.RegisterStartupScript(this, GetType(), "CustomerNotFound",
                        "Swal.fire('Customer Not Found', '❌ Error: Customer not found.', 'error');", true);
                            return;
                        }

                        customerId = Convert.ToInt32(result);
                    }

                    // Step 2: Insert a new quotation
                    int newQuotationId = 0;
                    string insertQuery = @"
                        INSERT INTO Quotation (progress_status, initiation_date, customer_id)
                        OUTPUT INSERTED.quotation_id
                        VALUES (@status, @initiation_date, @customer_id)";

                    using (SqlCommand cmdInsertQuotation = new SqlCommand(insertQuery, con))
                    {
                        cmdInsertQuotation.Parameters.AddWithValue("@status", "Submitted");
                        cmdInsertQuotation.Parameters.AddWithValue("@initiation_date", DateTime.Now);
                        cmdInsertQuotation.Parameters.AddWithValue("@customer_id", customerId);
                        newQuotationId = Convert.ToInt32(cmdInsertQuotation.ExecuteScalar());
                    }

                    // Step 3: Link selected sites to quotation - using SESSION
                    LinkSelectedSitesToQuotation((DataTable)Session["SelectedSites"], newQuotationId, con);

                    currentQuotationId = newQuotationId;
                    Session["CurrentQuotationID"] = currentQuotationId;
                }

                con.Close();
            }

            // After finalizing, clear SESSION data
            Session.Remove("CurrentQuotationID");
            Session.Remove("SelectedSites"); // Clear SESSION instead of ViewState
            gvCurrentQuotation.DataSource = null;
            gvCurrentQuotation.DataBind();
            gvCurrentQuotation.Visible = false;

            txtExpectedMinimumAmount.Text = "R 0.00";
            txtEstimatedStartDate.Text = "";
            txtEstimatedEndDate.Text = "";

            // Show success message with SweetAlert
            ScriptManager.RegisterStartupScript(this, GetType(), "QuotationSuccess",
                "Swal.fire('Success!', '✅ Quotation created successfully!', 'success');", true);
        }

        /// <summary>
        /// Link selected sites to given quotation id (update Site.quotation_id).
        /// Uses an open SqlConnection.
        /// </summary>
        private void LinkSelectedSitesToQuotation(DataTable selectedSites, int quotationId, SqlConnection con)
        {
            if (selectedSites == null || selectedSites.Rows.Count == 0) return;

            foreach (DataRow row in selectedSites.Rows)
            {
                if (!int.TryParse(row["site_id"].ToString(), out int siteId)) continue;

                using (SqlCommand cmdUpdateSite = new SqlCommand(
                    "UPDATE Site SET quotation_id = @quotation_id WHERE site_id = @site_id", con))
                {
                    cmdUpdateSite.Parameters.AddWithValue("@quotation_id", quotationId);
                    cmdUpdateSite.Parameters.AddWithValue("@site_id", siteId);
                    cmdUpdateSite.ExecuteNonQuery();
                }
            }
        }

        protected void gvCurrentQuotation_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                // Make rows more clickable
                e.Row.Style["cursor"] = "pointer";

                // Add some visual feedback when row is selected
                if (e.Row.RowIndex == gvCurrentQuotation.SelectedIndex)
                {
                    e.Row.BackColor = System.Drawing.Color.LightCyan;
                }
            }
        }

        protected void btnClearSelection_Click(object sender, EventArgs e)
        {
            if (gvCurrentQuotation.SelectedRow == null)
            {
                // No site selected - show error message and DO NOT clear anything
                //lblMessage.Text = "Please select a site from the quotation grid first by clicking on a row.";
                //lblMessage.ForeColor = System.Drawing.Color.Red;
                //lblMessage.Visible = true;
                //return;
                ScriptManager.RegisterStartupScript(this, GetType(), "SelectionError",
             "Swal.fire('Selection Required', '❌ Please select a site from the quotation grid first by clicking on a row.', 'error');", true);
                return;

            }

            // Get the selected site ID from DataKey
            int selectedSiteId = 0;
            if (gvCurrentQuotation.SelectedDataKey != null)
            {
                selectedSiteId = Convert.ToInt32(gvCurrentQuotation.SelectedDataKey.Value);
            }

            if (selectedSiteId <= 0)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "IdentificationError",
             "Swal.fire('Identification Error', '❌ Could not identify the selected site. Please try again.', 'error');", true);
                return;
            }

            // Remove the selected site from Session data
            if (Session["SelectedSites"] != null)
            {
                DataTable selectedSites = (DataTable)Session["SelectedSites"];

                // Find and remove the selected row
                DataRow rowToRemove = selectedSites.AsEnumerable()
                    .FirstOrDefault(r => r["site_id"].ToString() == selectedSiteId.ToString());

                if (rowToRemove != null)
                {
                    string siteName = rowToRemove["name"]?.ToString();
                    selectedSites.Rows.Remove(rowToRemove);

                    // Update Session
                    Session["SelectedSites"] = selectedSites;

                    // Refresh grid and clear the selection
                    gvCurrentQuotation.DataSource = selectedSites;
                    gvCurrentQuotation.DataBind();
                    gvCurrentQuotation.Visible = selectedSites.Rows.Count > 0;

                    // Clear the selection
                    gvCurrentQuotation.SelectedIndex = -1;

                    CalculateAndDisplayTotalAmount();
                    CalculateAndDisplayEstimatedDates();
                }

            }

        }
    }
}

using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text.RegularExpressions;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class addSite : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadSurveyTypes();

                string mode = Request.QueryString["mode"];
                string siteId = Request.QueryString["site_id"];

                if (mode == "edit" && !string.IsNullOrEmpty(siteId))
                {
                    LoadSiteDetails(Convert.ToInt32(siteId));
                    btnSubmit.Text = "Update Site";
                }
                else
                {
                    btnSubmit.Text = "Add Site";
                }
            }
        }

        private void LoadSurveyTypes()
        {
            string connStr = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT surveyType_id, typename FROM Survey_Type";
                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                chkSurveyTypes.DataSource = dt;
                chkSurveyTypes.DataTextField = "typename";
                chkSurveyTypes.DataValueField = "surveyType_id";
                chkSurveyTypes.DataBind();
            }
        }

        private void LoadSiteDetails(int siteId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT s.* FROM Site s WHERE s.site_id = @site_id";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@site_id", siteId);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    txtSiteName.Text = reader["Name"].ToString();
                    txtVisualDescription.Text = reader["VisualDescription"].ToString();
                    txtDistanceToSite.Text = reader["DistanceToSite"].ToString();
                    txtInfrastructureDetails.Text = reader["InfrastructureDetails"].ToString();
                    ddlTerrainType.SelectedValue = reader["TerrainType"].ToString();
                    txtStreetNumber.Text = reader["StreetNumber"].ToString();
                    txtStreetName.Text = reader["StreetName"].ToString();
                    txtSuburb.Text = reader["Suburb"].ToString();
                    txtCity.Text = reader["City"].ToString();
                    ddlProvince.SelectedValue = reader["Province"].ToString();
                    txtPostalCode.Text = reader["PostalCode"].ToString();
                    txtSiteOwner.Text = reader["Site_Owner_Name"].ToString();
                }
                reader.Close();

                // Load survey types for this site
                using (SqlCommand cmd2 = new SqlCommand("SELECT surveyType_id FROM Site_Survey WHERE site_id = @site_id", con))
                {
                    cmd2.Parameters.AddWithValue("@site_id", siteId);
                    SqlDataAdapter da2 = new SqlDataAdapter(cmd2);
                    DataTable dt2 = new DataTable();
                    da2.Fill(dt2);

                    foreach (ListItem li in chkSurveyTypes.Items)
                    {
                        li.Selected = dt2.AsEnumerable().Any(r => r["surveyType_id"].ToString() == li.Value);
                    }
                }
            }
        }

        private bool ValidateFields()
        {
            bool isValid = true;

            // Clear previous errors/styles
            RemoveErrorStyles();

            errSiteOwner.Text = "";
            errSiteName.Text = "";
            errStreetNumber.Text = "";
            errStreetName.Text = "";
            errSuburb.Text = "";
            errCity.Text = "";
            errPostalCode.Text = "";
            errInfrastructureDetails.Text = "";
            errVisualDescription.Text = "";
            errProvince.Text = "";
            errSurveyTypes.Text = "";
            lblMessage.Text = "";

            // Regex rules
            var lettersOnly = new System.Text.RegularExpressions.Regex(@"^[A-Za-z\s]+$");
            var digitsOnly = new System.Text.RegularExpressions.Regex(@"^\d+$");
            var postalCodeRegex = new System.Text.RegularExpressions.Regex(@"^\d{4}$");

            // Site Owner (required + letters only)
            if (string.IsNullOrWhiteSpace(txtSiteOwner.Text))
            {
                errSiteOwner.Text = "Site Owner is required.";
                txtSiteOwner.CssClass += " input-error";
                isValid = false;
            }
            else if (!lettersOnly.IsMatch(txtSiteOwner.Text.Trim()))
            {
                errSiteOwner.Text = "Site Owner must contain letters only.";
                txtSiteOwner.CssClass += " input-error";
                isValid = false;
            }

            // Site Name (required + letters only)
            if (string.IsNullOrWhiteSpace(txtSiteName.Text))
            {
                errSiteName.Text = "Site Name is required.";
                txtSiteName.CssClass += " input-error";
                isValid = false;
            }
            else if (!lettersOnly.IsMatch(txtSiteName.Text.Trim()))
            {
                errSiteName.Text = "Site Name must contain letters only.";
                txtSiteName.CssClass += " input-error";
                isValid = false;
            }

            // Street Number (required + digits only)
            if (string.IsNullOrWhiteSpace(txtStreetNumber.Text))
            {
                errStreetNumber.Text = "Street Number is required.";
                txtStreetNumber.CssClass += " input-error";
                isValid = false;
            }
            else if (!digitsOnly.IsMatch(txtStreetNumber.Text.Trim()))
            {
                errStreetNumber.Text = "Street Number must be digits only.";
                txtStreetNumber.CssClass += " input-error";
                isValid = false;
            }

            // Street Name (required + letters only)
            if (string.IsNullOrWhiteSpace(txtStreetName.Text))
            {
                errStreetName.Text = "Street Name is required.";
                txtStreetName.CssClass += " input-error";
                isValid = false;
            }
            else if (!lettersOnly.IsMatch(txtStreetName.Text.Trim()))
            {
                errStreetName.Text = "Street Name must contain letters only.";
                txtStreetName.CssClass += " input-error";
                isValid = false;
            }

            // Suburb (required + letters only)
            if (string.IsNullOrWhiteSpace(txtSuburb.Text))
            {
                errSuburb.Text = "Suburb is required.";
                txtSuburb.CssClass += " input-error";
                isValid = false;
            }
            else if (!lettersOnly.IsMatch(txtSuburb.Text.Trim()))
            {
                errSuburb.Text = "Suburb must contain letters only.";
                txtSuburb.CssClass += " input-error";
                isValid = false;
            }

            // City (required + letters only)
            if (string.IsNullOrWhiteSpace(txtCity.Text))
            {
                errCity.Text = "City is required.";
                txtCity.CssClass += " input-error";
                isValid = false;
            }
            else if (!lettersOnly.IsMatch(txtCity.Text.Trim()))
            {
                errCity.Text = "City must contain letters only.";
                txtCity.CssClass += " input-error";
                isValid = false;
            }

            // Province (required — ensure user selected something other than placeholder)
            if (ddlProvince == null || ddlProvince.SelectedIndex <= 0 || string.IsNullOrWhiteSpace(ddlProvince.SelectedValue))
            {
                errProvince.Text = "Province is required.";
                if (ddlProvince != null) ddlProvince.CssClass += " input-error";
                isValid = false;
            }

            // Postal Code (required + exactly 4 digits)
            if (string.IsNullOrWhiteSpace(txtPostalCode.Text))
            {
                errPostalCode.Text = "Postal Code is required.";
                txtPostalCode.CssClass += " input-error";
                isValid = false;
            }
            else if (!postalCodeRegex.IsMatch(txtPostalCode.Text.Trim()))
            {
                errPostalCode.Text = "Postal Code must be exactly 4 digits.";
                txtPostalCode.CssClass += " input-error";
                isValid = false;
            }

            // Infrastructure Details (optional, max 500 chars)
            if (!string.IsNullOrWhiteSpace(txtInfrastructureDetails.Text) && txtInfrastructureDetails.Text.Length > 500)
            {
                errInfrastructureDetails.Text = "Infrastructure Details cannot exceed 500 characters.";
                txtInfrastructureDetails.CssClass += " input-error";
                isValid = false;
            }
            //else if (!lettersOnly.IsMatch(txtInfrastructureDetails.Text.Trim()))
            //{
            //    errInfrastructureDetails.Text = "City must contain letters only.";
            //    txtInfrastructureDetails.CssClass += " input-error";
            //    isValid = false;
            //}

            // Visual Description (optional, max 500 chars)
            if (!string.IsNullOrWhiteSpace(txtVisualDescription.Text) && txtVisualDescription.Text.Length > 500)
            {
                errVisualDescription.Text = "Visual Description cannot exceed 500 characters.";
                txtVisualDescription.CssClass += " input-error";
                isValid = false;
            }
            //else if (!lettersOnly.IsMatch(txtVisualDescription.Text.Trim()))
            //{
            //    errVisualDescription.Text = "City must contain letters only.";
            //    txtVisualDescription.CssClass += " input-error";
            //    isValid = false;
            //}

            // Survey Types (at least one must be selected)
            bool surveySelected = chkSurveyTypes != null && chkSurveyTypes.Items.Cast<ListItem>().Any(i => i.Selected);
            if (!surveySelected)
            {
                errSurveyTypes.Text = "Select at least one survey type.";
                isValid = false;
            }

            // Final message
            if (!isValid)
            {
                lblMessage.Text = "Fix the highlighted errors.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
            }

            return isValid;
        }


        /// <summary>
        /// SaveSiteToDatabase:
        /// - If session has CurrentQuotationID, use it.
        /// - Otherwise, create a new quotation and store the id in session.
        /// - Returns saved site_id (>0) on success, 0 on failure.
        /// </summary>



        private bool UpdateSite(int oldSiteId)
        {
            string connStr = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;
            string emailAddress = Session["Email"]?.ToString();

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // ==============================
                    // 1. GET CUSTOMER ID
                    // ==============================
                    int customerId;
                    using (SqlCommand getCustomer = new SqlCommand(
                        "SELECT customer_id FROM Customer WHERE emailAddress = @email", con))
                    {
                        getCustomer.Parameters.AddWithValue("@email", emailAddress);
                        object result = getCustomer.ExecuteScalar();

                        if (result == null)
                        {
                            lblMessage.Text = "Customer not found.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            return false;
                        }
                        customerId = Convert.ToInt32(result);
                    }

                    // ==============================
                    // 2. CREATE NEW QUOTATION FOR EDITED SITE
                    // ==============================
                    int newQuotationId;
                    using (SqlCommand insertQuotation = new SqlCommand(@"
                INSERT INTO Quotation 
                (customer_id, initiation_date, progress_status)
                OUTPUT INSERTED.quotation_id
                VALUES (@customer_id, GETDATE(), 'Pending')", con))
                    {
                        insertQuotation.Parameters.AddWithValue("@customer_id", customerId);
                        newQuotationId = Convert.ToInt32(insertQuotation.ExecuteScalar());
                    }

                    // ==============================
                    // 3. CREATE BRAND NEW SITE RECORD (NOT UPDATE)
                    // ==============================
                    int newSiteId;
                    using (SqlCommand insertSite = new SqlCommand(@"
                INSERT INTO Site 
                (quotation_id, Name, VisualDescription, DistanceToSite, InfrastructureDetails,
                 TerrainType, StreetNumber, StreetName, Suburb, City, Province, PostalCode, Site_Owner_Name)
                OUTPUT INSERTED.site_id
                VALUES (@quotation_id, @Name, @VisualDescription, @DistanceToSite, @InfrastructureDetails,
                        @TerrainType, @StreetNumber, @StreetName, @Suburb, @City, @Province, @PostalCode, @Site_Owner_Name)", con))
                    {
                        insertSite.Parameters.AddWithValue("@quotation_id", newQuotationId);
                        insertSite.Parameters.AddWithValue("@Name", txtSiteName.Text);
                        insertSite.Parameters.AddWithValue("@VisualDescription", txtVisualDescription.Text);
                        insertSite.Parameters.AddWithValue("@DistanceToSite", txtDistanceToSite.Text);
                        insertSite.Parameters.AddWithValue("@InfrastructureDetails", txtInfrastructureDetails.Text);
                        insertSite.Parameters.AddWithValue("@TerrainType", ddlTerrainType.SelectedValue);
                        insertSite.Parameters.AddWithValue("@StreetNumber", txtStreetNumber.Text);
                        insertSite.Parameters.AddWithValue("@StreetName", txtStreetName.Text);
                        insertSite.Parameters.AddWithValue("@Suburb", txtSuburb.Text);
                        insertSite.Parameters.AddWithValue("@City", txtCity.Text);
                        insertSite.Parameters.AddWithValue("@Province", ddlProvince.SelectedValue);
                        insertSite.Parameters.AddWithValue("@PostalCode", txtPostalCode.Text);
                        insertSite.Parameters.AddWithValue("@Site_Owner_Name", txtSiteOwner.Text);

                        newSiteId = Convert.ToInt32(insertSite.ExecuteScalar());
                    }

                    // ==============================
                    // 4. INSERT SURVEY TYPE LINKS FOR NEW SITE
                    // ==============================
                    foreach (ListItem item in chkSurveyTypes.Items)
                    {
                        if (item.Selected)
                        {
                            using (SqlCommand linkSurvey = new SqlCommand(@"
                        INSERT INTO Site_Survey (site_id, surveyType_id)
                        VALUES (@site_id, @surveyType_id)", con))
                            {
                                linkSurvey.Parameters.AddWithValue("@site_id", newSiteId);
                                linkSurvey.Parameters.AddWithValue("@surveyType_id", Convert.ToInt32(item.Value));
                                linkSurvey.ExecuteNonQuery();
                            }
                        }
                    }
                    ScriptManager.RegisterStartupScript(this, GetType(), "updateSuccess",
              "Swal.fire('Success!', '✅ Site updated successfully!', 'success').then(() => { window.location='RequestSurvey.aspx?new_site_id=" + newSiteId + "'; });", true);

                    return true;
                }
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error updating site: " + ex.Message;
                return false;
            }
        }



        private bool SaveSite()
        {
            string connStr = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;
            string emailAddress = Session["Email"]?.ToString();

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    con.Open();

                    // ==============================
                    // 1. GET CUSTOMER ID
                    // ==============================
                    int customerId;
                    using (SqlCommand getCustomer = new SqlCommand(
                        "SELECT customer_id FROM Customer WHERE emailAddress = @email", con))
                    {
                        getCustomer.Parameters.AddWithValue("@email", emailAddress);
                        object result = getCustomer.ExecuteScalar();

                        if (result == null)
                        {
                            lblMessage.Text = "Customer not found.";
                            lblMessage.ForeColor = System.Drawing.Color.Red;
                            return false;
                        }

                        customerId = Convert.ToInt32(result);
                    }

                    // ==============================
                    // 2. CHECK OR CREATE QUOTATION
                    // ==============================
                    int quotation_id;

                    // ALWAYS use session quotation ID if it exists
                    if (Session["CurrentQuotationID"] != null)
                    {
                        quotation_id = Convert.ToInt32(Session["CurrentQuotationID"]);
                    }
                    else
                    {
                        // Create new quotation and store in session
                        using (SqlCommand insertQuotation = new SqlCommand(@"
                    INSERT INTO Quotation 
                    (customer_id, initiation_date, progress_status)
                    OUTPUT INSERTED.quotation_id
                    VALUES (@customer_id, GETDATE(), 'Pending')", con))
                        {
                            insertQuotation.Parameters.AddWithValue("@customer_id", customerId);
                            quotation_id = Convert.ToInt32(insertQuotation.ExecuteScalar());
                            Session["CurrentQuotationID"] = quotation_id;
                        }
                    }

                    // ==============================
                    // 3. INSERT SITE RECORD
                    // ==============================
                    int newSiteId;
                    using (SqlCommand insertSite = new SqlCommand(@"
                INSERT INTO Site 
                (quotation_id, Name, VisualDescription, DistanceToSite, InfrastructureDetails,
                 TerrainType, StreetNumber, StreetName, Suburb, City, Province, PostalCode, Site_Owner_Name)
                OUTPUT INSERTED.site_id
                VALUES (@quotation_id, @Name, @VisualDescription, @DistanceToSite, @InfrastructureDetails,
                        @TerrainType, @StreetNumber, @StreetName, @Suburb, @City, @Province, @PostalCode, @Site_Owner_Name)", con))
                    {
                        insertSite.Parameters.AddWithValue("@quotation_id", quotation_id);
                        insertSite.Parameters.AddWithValue("@Name", txtSiteName.Text);
                        insertSite.Parameters.AddWithValue("@VisualDescription", txtVisualDescription.Text);
                        insertSite.Parameters.AddWithValue("@DistanceToSite", txtDistanceToSite.Text);
                        insertSite.Parameters.AddWithValue("@InfrastructureDetails", txtInfrastructureDetails.Text);
                        insertSite.Parameters.AddWithValue("@TerrainType", ddlTerrainType.SelectedValue);
                        insertSite.Parameters.AddWithValue("@StreetNumber", txtStreetNumber.Text);
                        insertSite.Parameters.AddWithValue("@StreetName", txtStreetName.Text);
                        insertSite.Parameters.AddWithValue("@Suburb", txtSuburb.Text);
                        insertSite.Parameters.AddWithValue("@City", txtCity.Text);
                        insertSite.Parameters.AddWithValue("@Province", ddlProvince.SelectedValue);
                        insertSite.Parameters.AddWithValue("@PostalCode", txtPostalCode.Text);
                        insertSite.Parameters.AddWithValue("@Site_Owner_Name", txtSiteOwner.Text);

                        newSiteId = Convert.ToInt32(insertSite.ExecuteScalar());
                    }

                    // ==============================
                    // 4. INSERT SURVEY TYPE LINKS
                    // ==============================
                    foreach (ListItem item in chkSurveyTypes.Items)
                    {
                        if (item.Selected)
                        {
                            using (SqlCommand linkSurvey = new SqlCommand(@"
                        INSERT INTO Site_Survey (site_id, surveyType_id)
                        VALUES (@site_id, @surveyType_id)", con))
                            {
                                linkSurvey.Parameters.AddWithValue("@site_id", newSiteId);
                                linkSurvey.Parameters.AddWithValue("@surveyType_id", Convert.ToInt32(item.Value));
                                linkSurvey.ExecuteNonQuery();
                            }
                        }
                    }
                    ScriptManager.RegisterStartupScript(this, GetType(), "siteSuccess",
               "Swal.fire('Success!', '✅ Site added successfully!', 'success').then(() => { window.location='RequestSurvey.aspx?new_site_id=" + newSiteId + "'; });", true);

                    // ==============================
                    // 5. REDIRECT TO RequestSurvey
                    // ==============================

                    return true;
                }
            }
            catch (Exception ex)
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Error: " + ex.Message;
                return false;
            }
        }
        // Submit: either update (edit) or insert then redirect back to RequestSurvey with new_site_id or updated_site_id


        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!ValidateFields())
            {
                lblMessage.Text = "Please fill in all required fields before submitting.";
                lblMessage.ForeColor = System.Drawing.Color.Red;
                return;
            }

            string mode = Request.QueryString["mode"];
            string siteId = Request.QueryString["site_id"];

            if (mode == "edit" && !string.IsNullOrEmpty(siteId))
            {
                // UPDATE EXISTING SITE - CREATES NEW QUOTATION
                if (UpdateSite(Convert.ToInt32(siteId)))
                {
                    // Redirect back to RequestSurvey with updated_site_id parameter
                    Response.Redirect($"RequestSurvey.aspx?updated_site_id={siteId}");
                }
                else
                {
                    lblMessage.Text = "Update failed. Please fix the errors.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
            else
            {
                // ADD NEW SITE
                bool saved = SaveSite(); // No parameters needed now
                if (!saved)
                {
                    lblMessage.Text = "Saving failed. Please fix the errors.";
                    lblMessage.ForeColor = System.Drawing.Color.Red;
                }
            }
        }


        // ===== Utilities =====
        private void ClearFields()
        {
            txtSiteOwner.Text = "";
            txtSiteName.Text = "";
            txtVisualDescription.Text = "";
            txtDistanceToSite.Text = "";
            txtInfrastructureDetails.Text = "";
            ddlTerrainType.SelectedIndex = 0;
            txtStreetNumber.Text = "";
            txtStreetName.Text = "";
            txtSuburb.Text = "";
            txtCity.Text = "";
            ddlProvince.SelectedIndex = 0;
            txtPostalCode.Text = "";
            chkSurveyTypes.ClearSelection();

            RemoveErrorStyles();

            errSiteOwner.Text = "";
            errSiteName.Text = "";
            errStreetNumber.Text = "";
            errStreetName.Text = "";
            errSuburb.Text = "";
            errPostalCode.Text = "";
            errProvince.Text = "";
            errSurveyTypes.Text = "";
        }

        private void RemoveErrorStyles()
        {
            txtSiteOwner.CssClass = "form-control";
            txtSiteName.CssClass = "form-control";
            txtStreetNumber.CssClass = "form-control";
            txtStreetName.CssClass = "form-control";
            txtSuburb.CssClass = "form-control";
            txtPostalCode.CssClass = "form-control";
            ddlProvince.CssClass = "form-control";
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            string returnUrl = Request.QueryString["returnUrl"];
            if (!string.IsNullOrEmpty(returnUrl))
            {
                Response.Redirect(returnUrl);
            }
            else
            {
                Response.Redirect("RequestSurvey.aspx");
            }
        }

    }
}

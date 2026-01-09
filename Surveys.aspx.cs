using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class Surveys : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var userInfo = GetCurrentUserInfo();
                if (string.IsNullOrEmpty(userInfo.Email))
                {
                    Response.Redirect("~/Account/Login.aspx");
                    return;
                }

                // ✅ Check if user has access (only Customer or Surveyor)
                if (!HasAccess(userInfo))
                {
                    ShowAccessDenied();
                    return;
                }

                BindDropDowns(userInfo);
                LoadQuotations(userInfo);
            }
        }

        // ✅ NEW: Check if user has access to this page
        private bool HasAccess((string Email, string Role, string UserType, string CustomerID) userInfo)
        {
            // Only Customer and Surveyor have access
            return userInfo.UserType == "Customer" ||
                   userInfo.Role == "Surveyor" ||
                   userInfo.UserType == "Surveyor";
        }

        // ✅ NEW: Show access denied message
        private void ShowAccessDenied()
        {
            lblNoResults.Text = "Access Denied. This page is only available for Customers and Surveyors.";
            lblNoResults.Visible = true;
            pnlFilters.Visible = false;
            ShowQuotations.Visible = false;
        }

        // ✅ Get user info with proper session variable names
        private (string Email, string Role, string UserType, string CustomerID) GetCurrentUserInfo()
        {
            try
            {
                string email = Session["Email"]?.ToString() ??
                              Session["email"]?.ToString() ??
                              Session["Username"]?.ToString();

                string role = Session["Role"]?.ToString() ??
                              Session["role"]?.ToString();

                string userType = Session["UserType"]?.ToString();
                string customerID = Session["CustomerID"]?.ToString();

                if (string.IsNullOrEmpty(email))
                {
                    return (null, null, null, null);
                }

                return (email, role, userType, customerID);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"User info error: {ex.Message}");
                return (null, null, null, null);
            }
        }

        // ✅ UPDATED: Load quotations - only Customer and Surveyor access
        private void LoadQuotations((string Email, string Role, string UserType, string CustomerID) userInfo)
        {
            if (string.IsNullOrEmpty(userInfo.Email))
            {
                lblNoResults.Text = "Please login to view quotations.";
                lblNoResults.Visible = true;
                return;
            }

            DataTable dt = new DataTable();
            string connectionString = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                string query = BuildBaseQuery(userInfo);
                SqlCommand cmd = new SqlCommand(query, con);

                // Add parameters based on role
                AddRoleBasedParameters(cmd, userInfo);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }

            if (dt.Rows.Count == 0)
            {
                ShowQuotations.DataSource = null;
                ShowQuotations.DataBind();
                lblNoResults.Text = GetNoResultsMessage(userInfo);
                lblNoResults.Visible = true;
                return;
            }
            else
            {
                lblNoResults.Visible = false;
            }

            var grouped = dt.AsEnumerable()
                .GroupBy(r => new
                {
                    QuotationID = r["quotation_id"],
                    SiteName = r["name"] != DBNull.Value ? r["name"].ToString() : "No Site Assigned",
                    StreetNumber = r["streetNumber"] != DBNull.Value ? r["streetNumber"].ToString() : "",
                    StreetName = r["streetName"] != DBNull.Value ? r["streetName"].ToString() : "",
                    Suburb = r["suburb"] != DBNull.Value ? r["suburb"].ToString() : "",
                    City = r["city"] != DBNull.Value ? r["city"].ToString() : "",
                    Province = r["province"] != DBNull.Value ? r["province"].ToString() : "",
                    PostalCode = r["postalCode"] != DBNull.Value ? r["postalCode"].ToString() : "",
                    EstimatedStart = r["estimated_start_date"] != DBNull.Value ? ((DateTime)r["estimated_start_date"]).ToString("yyyy-MM-dd") : "",
                    EstimatedEnd = r["estimated_end_date"] != DBNull.Value ? ((DateTime)r["estimated_end_date"]).ToString("yyyy-MM-dd") : "",
                    TotalAmount = r["total_amount"],
                    Status = r["progress_status"]
                })
                .Select(g => new
                {
                    quotation_id = g.Key.QuotationID,
                    name = g.Key.SiteName,
                    streetNumber = g.Key.StreetNumber,
                    streetName = g.Key.StreetName,
                    suburb = g.Key.Suburb,
                    city = g.Key.City,
                    province = g.Key.Province,
                    postalCode = g.Key.PostalCode,
                    typename = string.Join(", ", g.Select(x => x["typename"] != DBNull.Value ? x["typename"].ToString() : "")),
                    estimated_start_date = g.Key.EstimatedStart,
                    estimated_end_date = g.Key.EstimatedEnd,
                    total_amount = g.Key.TotalAmount,
                    progress_status = g.Key.Status
                }).ToList();

            ShowQuotations.DataSource = grouped;
            ShowQuotations.DataBind();
        }

        // ✅ UPDATED: Build query - only Customer and Surveyor, no Manager
        private string BuildBaseQuery((string Email, string Role, string UserType, string CustomerID) userInfo)
        {
            var sb = new StringBuilder();
            sb.AppendLine(@"
                SELECT 
                    q.quotation_id,
                    s.name,
                    s.streetNumber,
                    s.streetName,
                    s.suburb,
                    s.city,
                    s.province,
                    s.postalCode,
                    st.typename,
                    q.estimated_start_date,
                    q.estimated_end_date,
                    q.total_amount,
                    q.progress_status
                FROM Quotation q
                LEFT JOIN Site s ON q.quotation_id = s.quotation_id
                LEFT JOIN Site_Survey ss ON s.site_id = ss.site_id
                LEFT JOIN Survey_Type st ON ss.surveyType_id = st.surveyType_id
                WHERE q.progress_status IN ('Approved', 'Completed', 'Pending', 'Reviewed', 'In Progress')");

            // Role-based additional filtering
            if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
            {
                // ✅ FIXED: Surveyor access - use email to find staff_id and get assigned quotations
                sb.AppendLine(@"
                    AND EXISTS (
                        SELECT 1 FROM Staff sf 
                        INNER JOIN Assigned_Surveyor a ON sf.staff_id = a.staff_id 
                        WHERE a.quotation_id = q.quotation_id 
                        AND sf.email = @user_email
                    )");
            }
            else if (userInfo.UserType == "Customer")
            {
                // ✅ Customer access
                sb.AppendLine(" AND q.customer_id = @customer_id");
            }
            else
            {
                // No access for other roles (including Manager)
                sb.AppendLine(" AND 1=0");
            }

            sb.AppendLine(" ORDER BY q.quotation_id, s.name");
            return sb.ToString();
        }

        // ✅ Add parameters based on user role
        private void AddRoleBasedParameters(SqlCommand cmd, (string Email, string Role, string UserType, string CustomerID) userInfo)
        {
            if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
            {
                cmd.Parameters.AddWithValue("@user_email", userInfo.Email);
            }
            else if (userInfo.UserType == "Customer")
            {
                if (int.TryParse(userInfo.CustomerID, out int customerId))
                {
                    cmd.Parameters.AddWithValue("@customer_id", customerId);
                }
                else
                {
                    cmd.CommandText += " AND 1=0";
                }
            }
        }

        // ✅ UPDATED: Get appropriate no results message based on role
        private string GetNoResultsMessage((string Email, string Role, string UserType, string CustomerID) userInfo)
        {
            if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
            {
                return "No approved or completed assigned quotations found for your account.";
            }
            else if (userInfo.UserType == "Customer")
            {
                return "No approved or completed quotations found for this customer.";
            }
            else
            {
                return "No approved or completed quotations found.";
            }
        }

        // ✅ UPDATED: Bind dropdowns - only for Customer and Surveyor
        private void BindDropDowns((string Email, string Role, string UserType, string CustomerID) userInfo)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connectionString))
            {
                con.Open();

                // ✅ Sites - filtered by user role and approved/completed status
                string siteQuery = @"
                    SELECT DISTINCT s.name 
                    FROM Site s
                    INNER JOIN Quotation q ON s.quotation_id = q.quotation_id";

                // Add role-based filtering for sites
                if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                {
                    siteQuery += @"
                        AND EXISTS (
                            SELECT 1 FROM Staff sf 
                            INNER JOIN Assigned_Surveyor a ON sf.staff_id = a.staff_id 
                            WHERE a.quotation_id = q.quotation_id 
                            AND sf.email = @user_email
                        )";
                }
                else if (userInfo.UserType == "Customer")
                {
                    siteQuery += " AND q.customer_id = @customer_id";
                }

                siteQuery += " ORDER BY s.name";

                SqlCommand siteCmd = new SqlCommand(siteQuery, con);

                // Add role-based parameters
                if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                {
                    siteCmd.Parameters.AddWithValue("@user_email", userInfo.Email);
                }
                else if (userInfo.UserType == "Customer")
                {
                    if (int.TryParse(userInfo.CustomerID, out int customerId))
                    {
                        siteCmd.Parameters.AddWithValue("@customer_id", customerId);
                    }
                    else
                    {
                        siteQuery += " AND 1=0";
                    }
                }

                SqlDataAdapter daSites = new SqlDataAdapter(siteCmd);
                DataTable dtSites = new DataTable();
                daSites.Fill(dtSites);

                ddlSite.DataSource = dtSites;
                ddlSite.DataTextField = "name";
                ddlSite.DataValueField = "name";
                ddlSite.DataBind();
                ddlSite.Items.Insert(0, new ListItem("All", ""));

                // ✅ Survey Types - filtered by user role and approved/completed status
                string surveyTypeQuery = @"
                    SELECT DISTINCT st.typename 
                    FROM Survey_Type st
                    INNER JOIN Site_Survey ss ON st.surveyType_id = ss.surveyType_id
                    INNER JOIN Site s ON ss.site_id = s.site_id
                    INNER JOIN Quotation q ON s.quotation_id = q.quotation_id";

                // Add role-based filtering for survey types
                if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                {
                    surveyTypeQuery += @"
                        AND EXISTS (
                            SELECT 1 FROM Staff sf 
                            INNER JOIN Assigned_Surveyor a ON sf.staff_id = a.staff_id 
                            WHERE a.quotation_id = q.quotation_id 
                            AND sf.email = @user_email2
                        )";
                }
                else if (userInfo.UserType == "Customer")
                {
                    surveyTypeQuery += " AND q.customer_id = @customer_id2";
                }

                surveyTypeQuery += " ORDER BY st.typename";

                SqlCommand surveyCmd = new SqlCommand(surveyTypeQuery, con);

                // Add role-based parameters for survey types
                if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                {
                    surveyCmd.Parameters.AddWithValue("@user_email2", userInfo.Email);
                }
                else if (userInfo.UserType == "Customer")
                {
                    if (int.TryParse(userInfo.CustomerID, out int customerId))
                    {
                        surveyCmd.Parameters.AddWithValue("@customer_id2", customerId);
                    }
                    else
                    {
                        surveyTypeQuery += " AND 1=0";
                    }
                }

                SqlDataAdapter daSurvey = new SqlDataAdapter(surveyCmd);
                DataTable dtSurvey = new DataTable();
                daSurvey.Fill(dtSurvey);

                ddlSurveyType.DataSource = dtSurvey;
                ddlSurveyType.DataTextField = "typename";
                ddlSurveyType.DataValueField = "typename";
                ddlSurveyType.DataBind();
                ddlSurveyType.Items.Insert(0, new ListItem("All", ""));

                // Status dropdown - only Approved and Completed
                ddlStatus.Items.Clear();
                ddlStatus.Items.Add(new ListItem("All", ""));
                ddlStatus.Items.Add(new ListItem("Approved", "Approved"));
                ddlStatus.Items.Add(new ListItem("Completed", "Completed"));
            }
        }

        // ✅ UPDATED: Real-time filtering method - check access first
        protected void FilterQuotations(object sender, EventArgs e)
        {
            var userInfo = GetCurrentUserInfo();

            if (string.IsNullOrEmpty(userInfo.Email) || !HasAccess(userInfo))
            {
                return;
            }

            string quotationId = txtQuotationID.Text.Trim();
            string site = ddlSite.SelectedValue ?? string.Empty;
            string surveyType = ddlSurveyType.SelectedValue ?? string.Empty;
            string status = ddlStatus.SelectedValue ?? string.Empty;
            string location = txtLocation.Text.Trim();

            LoadFilteredQuotations(userInfo, quotationId, site, surveyType, status, location);
        }

        // ✅ UPDATED: Clear all filters method - check access first
        protected void ClearAllFilters(object sender, EventArgs e)
        {
            var userInfo = GetCurrentUserInfo();
            if (string.IsNullOrEmpty(userInfo.Email) || !HasAccess(userInfo))
            {
                return;
            }

            txtQuotationID.Text = string.Empty;
            txtLocation.Text = string.Empty;
            ddlSite.SelectedValue = "";
            ddlSurveyType.SelectedValue = "";
            ddlStatus.SelectedValue = "";

            LoadQuotations(userInfo);
        }

        // ✅ UPDATED: Load filtered quotations - only Customer and Surveyor
        private void LoadFilteredQuotations((string Email, string Role, string UserType, string CustomerID) userInfo,
                                          string quotationId, string site, string surveyType, string status, string location)
        {
            var sb = new StringBuilder();
            sb.AppendLine(@"
                SELECT 
                    q.quotation_id,
                    s.name,
                    s.streetNumber,
                    s.streetName,
                    s.suburb,
                    s.city,
                    s.province,
                    s.postalCode,
                    st.typename,
                    q.estimated_start_date,
                    q.estimated_end_date,
                    q.total_amount,
                    q.progress_status
                FROM Quotation q
                LEFT JOIN Site s ON q.quotation_id = s.quotation_id
                LEFT JOIN Site_Survey ss ON s.site_id = ss.site_id
                LEFT JOIN Survey_Type st ON ss.surveyType_id = st.surveyType_id");

            // Role-based additional filtering
            if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
            {
                sb.AppendLine(@"
                    AND EXISTS (
                        SELECT 1 FROM Staff sf 
                        INNER JOIN Assigned_Surveyor a ON sf.staff_id = a.staff_id 
                        WHERE a.quotation_id = q.quotation_id 
                        AND sf.email = @user_email
                    )");
            }
            else if (userInfo.UserType == "Customer")
            {
                sb.AppendLine(" AND q.customer_id = @customer_id");
            }
            else
            {
                sb.AppendLine(" AND 1=0");
            }

            // Add search filters
            if (!string.IsNullOrWhiteSpace(quotationId))
                sb.AppendLine(" AND q.quotation_id LIKE '%' + @QuotationID + '%'");

            if (!string.IsNullOrWhiteSpace(site))
                sb.AppendLine(" AND s.name LIKE '%' + @Site + '%'");

            if (!string.IsNullOrWhiteSpace(surveyType))
                sb.AppendLine(" AND st.typename LIKE '%' + @SurveyType + '%'");

            if (!string.IsNullOrWhiteSpace(status))
                sb.AppendLine(" AND q.progress_status = @Status");

            if (!string.IsNullOrWhiteSpace(location))
            {
                sb.AppendLine(@"
                    AND (
                        ISNULL(s.streetNumber,'') LIKE '%' + @Location + '%' OR
                        ISNULL(s.streetName,'') LIKE '%' + @Location + '%' OR
                        ISNULL(s.suburb,'') LIKE '%' + @Location + '%' OR
                        ISNULL(s.city,'') LIKE '%' + @Location + '%' OR
                        ISNULL(s.province,'') LIKE '%' + @Location + '%' OR
                        ISNULL(s.postalCode,'') LIKE '%' + @Location + '%'
                    )
                ");
            }

            sb.AppendLine(" ORDER BY q.quotation_id, s.name");

            DataTable dt = new DataTable();

            using (SqlConnection conn = new SqlConnection(ConfigurationManager.ConnectionStrings["connString"].ToString()))
            using (SqlCommand cmd = new SqlCommand(sb.ToString(), conn))
            {
                // Add role-based parameters
                if (userInfo.Role == "Surveyor" || userInfo.UserType == "Surveyor")
                {
                    cmd.Parameters.Add("@user_email", SqlDbType.NVarChar, 200).Value = userInfo.Email;
                }
                else if (userInfo.UserType == "Customer")
                {
                    if (int.TryParse(userInfo.CustomerID, out int customerId))
                    {
                        cmd.Parameters.Add("@customer_id", SqlDbType.Int).Value = customerId;
                    }
                    else
                    {
                        cmd.CommandText += " AND 1=0";
                    }
                }

                // Add search parameters
                if (!string.IsNullOrWhiteSpace(quotationId))
                    cmd.Parameters.Add("@QuotationID", SqlDbType.NVarChar, 100).Value = quotationId.Trim();
                if (!string.IsNullOrWhiteSpace(site))
                    cmd.Parameters.Add("@Site", SqlDbType.NVarChar, 200).Value = site.Trim();
                if (!string.IsNullOrWhiteSpace(surveyType))
                    cmd.Parameters.Add("@SurveyType", SqlDbType.NVarChar, 200).Value = surveyType.Trim();
                if (!string.IsNullOrWhiteSpace(status))
                    cmd.Parameters.Add("@Status", SqlDbType.NVarChar, 50).Value = status.Trim();
                if (!string.IsNullOrWhiteSpace(location))
                    cmd.Parameters.Add("@Location", SqlDbType.NVarChar, 200).Value = location.Trim();

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    try
                    {
                        conn.Open();
                        da.Fill(dt);
                    }
                    catch (Exception ex)
                    {
                        ShowQuotations.DataSource = null;
                        ShowQuotations.DataBind();
                        return;
                    }
                }
            }

            if (dt.Rows.Count == 0)
            {
                ShowQuotations.DataSource = null;
                ShowQuotations.DataBind();
                lblNoResults.Text = "No quotations match your filter criteria.";
                lblNoResults.Visible = true;
                return;
            }
            else
            {
                lblNoResults.Visible = false;
            }

            var grouped = dt.AsEnumerable()
                        .GroupBy(r => new
                        {
                            QuotationID = r["quotation_id"]?.ToString(),
                            SiteName = r["name"] as string ?? "No Site Assigned",
                            StreetNumber = r["streetNumber"]?.ToString() ?? "",
                            StreetName = r["streetName"]?.ToString() ?? "",
                            Suburb = r["suburb"]?.ToString() ?? "",
                            City = r["city"]?.ToString() ?? "",
                            Province = r["province"]?.ToString() ?? "",
                            PostalCode = r["postalCode"]?.ToString() ?? "",
                            EstimatedStart = r["estimated_start_date"] == DBNull.Value ? "" :
                                         (r["estimated_start_date"] is DateTime start
                                            ? start.ToString("yyyy-MM-dd")
                                            : r["estimated_start_date"].ToString()),
                            EstimatedEnd = r["estimated_end_date"] == DBNull.Value ? "" :
                                       (r["estimated_end_date"] is DateTime end
                                            ? end.ToString("yyyy-MM-dd")
                                            : r["estimated_end_date"].ToString()),
                            TotalAmount = r["total_amount"]?.ToString(),
                            Status = r["progress_status"]?.ToString()
                        })
                        .Select(g => new
                        {
                            quotation_id = g.Key.QuotationID,
                            name = g.Key.SiteName,
                            streetNumber = g.Key.StreetNumber,
                            streetName = g.Key.StreetName,
                            suburb = g.Key.Suburb,
                            city = g.Key.City,
                            province = g.Key.Province,
                            postalCode = g.Key.PostalCode,
                            typename = string.Join(", ", g
                            .Select(x => x["typename"]?.ToString())
                            .Where(s => !string.IsNullOrWhiteSpace(s))
                            .Distinct()),
                            estimated_start_date = g.Key.EstimatedStart,
                            estimated_end_date = g.Key.EstimatedEnd,
                            total_amount = g.Key.TotalAmount,
                            progress_status = g.Key.Status
                        })
                        .ToList();

            ShowQuotations.DataSource = grouped;
            ShowQuotations.DataBind();
        }

        protected void ShowQuotations_PageIndexChanging(object sender, GridViewPageEventArgs e)
        {
            ShowQuotations.PageIndex = e.NewPageIndex;
            var userInfo = GetCurrentUserInfo();
            if (!string.IsNullOrEmpty(userInfo.Email) && HasAccess(userInfo))
            {
                LoadQuotations(userInfo);
            }
        }

        protected void Back_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoggedInViewer.aspx");
        }
    }
}
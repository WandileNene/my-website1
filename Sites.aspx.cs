using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public class Site
    {
        public string SiteID { get; set; }
        public string CustomerID { get; set; }
        public string SiteName { get; set; }
        public string Owner { get; set; }
        public string TerrainType { get; set; }
        public string InfrastructureDetails { get; set; }
        public string VisualDescription { get; set; }
        public string SoilType { get; set; }
        public string Zoning { get; set; }
        public string Elevation { get; set; }
        public DateTime DateUploaded { get; set; }
        public string Status { get; set; }
        public string ObservedFeatures { get; set; }
        public string AddressLine1 { get; set; }
        public string AddressLine2 { get; set; }
        public string City { get; set; }
        public string Province { get; set; }
        public string PostalCode { get; set; }
        public string SketchUrl { get; set; }
        public List<SurveyImage> SurveyImages { get; set; } = new List<SurveyImage>();
        public List<string> SurveyTypes { get; set; } = new List<string>();
        public string ThumbnailUrl { get; set; }
        public string FormattedAddress
        {
            get
            {
                var addressParts = new List<string>();
                if (!string.IsNullOrEmpty(AddressLine1))
                    addressParts.Add(AddressLine1.Trim());
                if (!string.IsNullOrEmpty(City))
                    addressParts.Add(City.Trim());
                if (!string.IsNullOrEmpty(Province))
                    addressParts.Add(Province.Trim());
                return string.Join(", ", addressParts);
            }
        }
    }

    public class SurveyImage
    {
        public string Image { get; set; }
        public DateTime DateUploaded { get; set; }
    }
    public partial class Sites : System.Web.UI.Page
    {
        

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                try
                {
                    // Set a longer timeout for the page
                    Server.ScriptTimeout = 300; // 5 minutes

                    var sites = GetSitesFromDb();
                    rptSite.DataSource = sites;
                    rptSite.DataBind();

                    // Show/hide no sites message
                    pnlNoSites.Visible = sites.Count == 0;
                }
                catch (SqlException sqlEx)
                {
                    HandleDatabaseError(sqlEx);
                }
                catch (Exception ex)
                {
                    HandleGeneralError(ex);
                }
            }
        }

        protected string GetFormattedAddress(object dataItem)
        {
            var site = dataItem as Site;
            if (site == null) return string.Empty;

            var addressParts = new List<string>();

            // Build address from individual components
            if (!string.IsNullOrEmpty(site.AddressLine1))
                addressParts.Add(site.AddressLine1.Trim());
            if (!string.IsNullOrEmpty(site.City))
                addressParts.Add(site.City.Trim());
            if (!string.IsNullOrEmpty(site.Province))
                addressParts.Add(site.Province.Trim());
            if (!string.IsNullOrEmpty(site.PostalCode))
                addressParts.Add(site.PostalCode.Trim());

            return string.Join(", ", addressParts);
        }
        protected void btnBack_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoggedInViewer.aspx");
        }
        private List<Site> GetSitesFromDb()
        {
            var sites = new List<Site>();
            string connStr = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Optimized query to get only basic site information needed for the grid
                string mainQuery = @"
                    SELECT 
                        s.site_id, s.name, s.Site_Owner_Name, s.streetName, s.streetNumber, s.Suburb, 
                        s.city, s.province, s.postalCode, s.terrainType, s.infrastructureDetails, s.visualDescription,
                        sd.soilType, sd.zoningInfo, sd.dateUploaded, sd.siteSketchURL, sd.observedFeatures, 
                        sd.siteElevation, sd.status,
                        q.customer_id
                    FROM Site s
                    LEFT JOIN Survey_Data sd ON s.site_id = sd.site_id
                    LEFT JOIN Quotation q ON s.quotation_id = q.quotation_id
                    ORDER BY s.site_id";

                using (SqlCommand cmd = new SqlCommand(mainQuery, con))
                {
                    cmd.CommandTimeout = 120; // 2 minutes timeout for main query
                    con.Open();

                    using (SqlDataReader reader = cmd.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            var site = new Site
                            {
                                SiteID = GetSafeValue(reader, "site_id"),
                                SiteName = GetSafeValue(reader, "name"),
                                Owner = GetSafeValue(reader, "Site_Owner_Name"),
                                TerrainType = GetSafeValue(reader, "terrainType"),
                                InfrastructureDetails = GetSafeValue(reader, "infrastructureDetails"),
                                VisualDescription = GetSafeValue(reader, "visualDescription"),
                                SoilType = GetSafeValue(reader, "soilType"),
                                Zoning = GetSafeValue(reader, "zoningInfo"),
                                Elevation = GetSafeValue(reader, "siteElevation"),
                                Status = GetSafeValue(reader, "status"),
                                DateUploaded = GetSafeDateTime(reader, "dateUploaded"),
                                ObservedFeatures = GetSafeValue(reader, "observedFeatures"),
                                AddressLine1 = $"{GetSafeValue(reader, "streetNumber")} {GetSafeValue(reader, "streetName")}".Trim(),
                                AddressLine2 = GetSafeValue(reader, "Suburb"),
                                City = GetSafeValue(reader, "city"),
                                Province = GetSafeValue(reader, "province"),
                                PostalCode = GetSafeValue(reader, "postalCode"),
                                SketchUrl = GetSafeValue(reader, "siteSketchURL"),
                                CustomerID = GetSafeValue(reader, "customer_id"),
                                ThumbnailUrl = !string.IsNullOrEmpty(GetSafeValue(reader, "siteSketchURL"))
                                    ? GetSafeValue(reader, "siteSketchURL")
                                    : "Images/default.jpg"
                            };
                            sites.Add(site);
                        }
                    }
                }
            }

            return sites;
        }

        // Universal method for safe data reading - handles any data type
        private string GetSafeValue(SqlDataReader reader, string columnName)
        {
            try
            {
                int colIndex = reader.GetOrdinal(columnName);
                if (reader.IsDBNull(colIndex))
                    return string.Empty;

                // Convert whatever the database returns to string
                return reader[colIndex].ToString();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error reading column '{columnName}': {ex.Message}");
                return string.Empty;
            }
        }

        private DateTime GetSafeDateTime(SqlDataReader reader, string columnName)
        {
            try
            {
                int colIndex = reader.GetOrdinal(columnName);
                if (reader.IsDBNull(colIndex))
                    return DateTime.MinValue;

                return Convert.ToDateTime(reader[colIndex]);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error reading datetime column '{columnName}': {ex.Message}");
                return DateTime.MinValue;
            }
        }

        private void HandleDatabaseError(SqlException ex)
        {
            System.Diagnostics.Debug.WriteLine($"Database Error: {ex.Message}");
            pnlNoSites.Visible = true;
            pnlNoSites.Controls.Clear();

            string errorMessage = ex.Message;
            if (ex.Number == -2) // Timeout error
            {
                errorMessage = "The database query is taking too long to execute. Please try again or contact your database administrator.";
            }

            pnlNoSites.Controls.Add(new LiteralControl(
                $@"<div class='alert alert-danger'>
                    <h4>Database Error</h4>
                    <p>{errorMessage}</p>
                    <small>This might be due to a slow database connection or complex queries.</small>
                   </div>"));
        }

        private void HandleGeneralError(Exception ex)
        {
            System.Diagnostics.Debug.WriteLine($"General Error: {ex.Message}");
            pnlNoSites.Visible = true;
            pnlNoSites.Controls.Clear();
            pnlNoSites.Controls.Add(new LiteralControl(
                $@"<div class='alert alert-danger'>
                    <h4>Application Error</h4>
                    <p>Error loading sites: {ex.Message}</p>
                    <small>Please try again later or contact support.</small>
                   </div>"));
        }

        [WebMethod]
        public static object GetSiteDetails(string siteId)
        {
            var result = new Dictionary<string, object>();
            string cs = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    // Get main site info with timeout
                    string query = @"
                        SELECT 
                            s.site_id, s.name, s.Site_Owner_Name, s.streetName, s.streetNumber, s.Suburb, 
                            s.city, s.province, s.postalCode, s.terrainType, s.infrastructureDetails, s.visualDescription,
                            sd.soilType, sd.zoningInfo, sd.dateUploaded, sd.siteSketchURL, sd.observedFeatures, 
                            sd.siteElevation, sd.status,
                            q.customer_id
                        FROM Site s
                        LEFT JOIN Survey_Data sd ON s.site_id = sd.site_id
                        LEFT JOIN Quotation q ON s.quotation_id = q.quotation_id
                        WHERE s.site_id = @id";

                    using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.CommandTimeout = 60; // 1 minute timeout for detail query
                        cmd.Parameters.AddWithValue("@id", siteId);
                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                result["SiteName"] = GetSafeValueStatic(reader, "name");
                                result["Owner"] = GetSafeValueStatic(reader, "Site_Owner_Name");
                                result["CustomerID"] = GetSafeValueStatic(reader, "customer_id");
                                result["TerrainType"] = GetSafeValueStatic(reader, "terrainType");
                                result["Infrastructure"] = GetSafeValueStatic(reader, "infrastructureDetails");
                                result["VisualDescription"] = GetSafeValueStatic(reader, "visualDescription");
                                result["SoilType"] = GetSafeValueStatic(reader, "soilType");
                                result["ZoningInfo"] = GetSafeValueStatic(reader, "zoningInfo");
                                result["SiteElevation"] = GetSafeValueStatic(reader, "siteElevation");
                                result["Status"] = GetSafeValueStatic(reader, "status");
                                result["DateUploaded"] = GetSafeDateTimeStatic(reader, "dateUploaded").ToString("yyyy-MM-dd");
                                result["ObservedFeatures"] = GetSafeValueStatic(reader, "observedFeatures");

                                // Build full address
                                string streetNumber = GetSafeValueStatic(reader, "streetNumber");
                                string streetName = GetSafeValueStatic(reader, "streetName");
                                string suburb = GetSafeValueStatic(reader, "Suburb");
                                string city = GetSafeValueStatic(reader, "city");
                                string province = GetSafeValueStatic(reader, "province");
                                string postalCode = GetSafeValueStatic(reader, "postalCode");

                                var addressParts = new List<string>();
                                if (!string.IsNullOrEmpty(streetNumber) || !string.IsNullOrEmpty(streetName))
                                    addressParts.Add($"{streetNumber} {streetName}".Trim());
                                if (!string.IsNullOrEmpty(suburb))
                                    addressParts.Add(suburb);
                                if (!string.IsNullOrEmpty(city))
                                    addressParts.Add(city);
                                if (!string.IsNullOrEmpty(province))
                                    addressParts.Add(province);
                                if (!string.IsNullOrEmpty(postalCode))
                                    addressParts.Add(postalCode);

                                result["Address"] = string.Join(", ", addressParts);
                                result["SiteSketchURL"] = GetSafeValueStatic(reader, "siteSketchURL");
                            }
                            else
                            {
                                throw new Exception("Site not found");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                result["Error"] = ex.Message;
            }

            return result;
        }

        // Static versions of helper methods for WebMethod
        private static string GetSafeValueStatic(SqlDataReader reader, string columnName)
        {
            try
            {
                int colIndex = reader.GetOrdinal(columnName);
                if (reader.IsDBNull(colIndex))
                    return string.Empty;

                return reader[colIndex].ToString();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error reading column '{columnName}': {ex.Message}");
                return string.Empty;
            }
        }

        private static DateTime GetSafeDateTimeStatic(SqlDataReader reader, string columnName)
        {
            try
            {
                int colIndex = reader.GetOrdinal(columnName);
                if (reader.IsDBNull(colIndex))
                    return DateTime.MinValue;

                return Convert.ToDateTime(reader[colIndex]);
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error reading datetime column '{columnName}': {ex.Message}");
                return DateTime.MinValue;
            }
        }

        [WebMethod]
        public static object GetSurveyMedia(string siteId)
        {
            var result = new Dictionary<string, object>();
            string cs = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

            try
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                    // Get survey types
                    string typeQuery = @"
                        SELECT DISTINCT st.typename 
                        FROM Site_Survey ss
                        INNER JOIN Survey_Type st ON ss.surveyType_id = st.surveyType_id
                        WHERE ss.site_id = @id";

                    using (SqlCommand typeCmd = new SqlCommand(typeQuery, con))
                    {
                        typeCmd.CommandTimeout = 30;
                        typeCmd.Parameters.AddWithValue("@id", siteId);
                        using (SqlDataReader typeReader = typeCmd.ExecuteReader())
                        {
                            var types = new List<string>();
                            while (typeReader.Read())
                            {
                                string typeName = GetSafeValueStatic(typeReader, "typename");
                                if (!string.IsNullOrEmpty(typeName))
                                    types.Add(typeName);
                            }
                            result["SurveyTypes"] = types;
                        }
                    }

                    // Get survey images
                    string imgQuery = @"
                        SELECT i.image, i.dateUploaded
                        FROM Survey_Images i 
                        INNER JOIN Survey_Data sd ON i.survey_id = sd.survey_id
                        WHERE sd.site_id = @id";

                    using (SqlCommand imgCmd = new SqlCommand(imgQuery, con))
                    {
                        imgCmd.CommandTimeout = 30;
                        imgCmd.Parameters.AddWithValue("@id", siteId);
                        using (SqlDataReader imgReader = imgCmd.ExecuteReader())
                        {
                            var images = new List<object>();
                            while (imgReader.Read())
                            {
                                string imagePath = GetSafeValueStatic(imgReader, "image");
                                DateTime dateUploaded = GetSafeDateTimeStatic(imgReader, "dateUploaded");

                                images.Add(new
                                {
                                    Image = imagePath,
                                    DateUploaded = dateUploaded.ToString("yyyy-MM-dd")
                                });
                            }
                            result["SurveyImages"] = images;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                result["Error"] = ex.Message;
                System.Diagnostics.Debug.WriteLine($"Error in GetSurveyMedia: {ex.Message}");
            }

            return result;
        }
    }
}
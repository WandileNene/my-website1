using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing.Printing;
using System.IO;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;
using DocumentFormat.OpenXml;
using DocumentFormat.OpenXml.Packaging;
using iTextSharp.text;
using iTextSharp.text.pdf;
using OfficeOpenXml;

namespace MES_M4
{
    public partial class Reports : System.Web.UI.Page
    {
        
        private string connectionString = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                txtStartDate.Text = DateTime.Now.AddMonths(-6).ToString("yyyy-MM-dd");
                txtEndDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
                LoadCities();
                LoadSurveyTypes();
                LoadKPIs();
                HideAllReports();
            }
        }

        private void HideAllReports()
        {
            divSurveyReport.Visible = false;
            divPaymentReport.Visible = false;
            divStaffReport.Visible = false;
            divStatusChart.Visible = false;
            divRevenueChart.Visible = false;
            divSurveyTypesChart.Visible = false;
            divStaffWorkloadChart.Visible = false;
            divCustomerReport.Visible = false;
            divQuotationReport.Visible = false;
            divSiteUtilizationReport.Visible = false;
            divFinancialSummaryReport.Visible = false;
        }

        private void LoadCities()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT DISTINCT city FROM dbo.Site WHERE city IS NOT NULL ORDER BY city";
                SqlCommand cmd = new SqlCommand(query, conn);

                try
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        ddlCity.Items.Add(reader["city"].ToString());
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading cities: " + ex.Message);
                }
            }
        }

        private void LoadSurveyTypes()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = "SELECT DISTINCT typeName FROM dbo.Survey_Type WHERE typeName IS NOT NULL ORDER BY typeName";
                SqlCommand cmd = new SqlCommand(query, conn);

                try
                {
                    conn.Open();
                    SqlDataReader reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        ddlSurveyType.Items.Add(reader["typeName"].ToString());
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading survey types: " + ex.Message);
                }
            }
        }

        private void LoadKPIs()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                conn.Open();
                SqlCommand cmdSites = new SqlCommand("SELECT COUNT(*) FROM dbo.Site", conn);
                lblTotalSites.Text = cmdSites.ExecuteScalar().ToString();
                SqlCommand cmdSurveys = new SqlCommand(
                    "SELECT COUNT(*) FROM dbo.Survey_Data WHERE status IN ('In Progress', 'Pending')", conn);
                lblActiveSurveys.Text = cmdSurveys.ExecuteScalar().ToString();
                SqlCommand cmdStaff = new SqlCommand("SELECT COUNT(*) FROM dbo.Staff", conn);
                lblTotalStaff.Text = cmdStaff.ExecuteScalar().ToString();
                SqlCommand cmdRevenue = new SqlCommand(
                    "SELECT ISNULL(SUM(amountPaid), 0) FROM dbo.Payment", conn);
                decimal totalRevenue = Convert.ToDecimal(cmdRevenue.ExecuteScalar());
                lblTotalRevenue.Text = "R " + totalRevenue.ToString("N2");
            }
        }

        protected void btnGenerateReport_Click(object sender, EventArgs e)
        {
            GenerateReports();
        }

        protected void btnClearFilters_Click(object sender, EventArgs e)
        {

            txtStartDate.Text = DateTime.Now.AddMonths(-6).ToString("yyyy-MM-dd");
            txtEndDate.Text = DateTime.Now.ToString("yyyy-MM-dd");
            ddlReportType.SelectedIndex = 0;
            ddlStatus.SelectedIndex = 0;
            ddlCity.SelectedIndex = 0;
            ddlSurveyType.SelectedIndex = 0;
            ddlStaffRole.SelectedIndex = 0;
            HideAllReports();
            LoadKPIs();
        }

        private void GenerateReports()
        {
            string reportType = ddlReportType.SelectedValue;
            HideAllReports();
            switch (reportType)
            {
                case "Survey":
                    LoadSurveyReport();
                    GenerateStatusChart();
                    divSurveyReport.Visible = true;
                    divStatusChart.Visible = true;
                    break;
                case "Payment":
                    LoadPaymentReport();
                    GenerateRevenueChart();
                    divPaymentReport.Visible = true;
                    divRevenueChart.Visible = true;
                    break;
                case "Staff":
                    LoadStaffReport();
                    GenerateStaffWorkloadChart();
                    divStaffReport.Visible = true;
                    divStaffWorkloadChart.Visible = true;
                    break;
                case "SurveyTypes":
                    GenerateSurveyTypesChart();
                    divSurveyTypesChart.Visible = true;
                    break;
                case "Customer":
                    LoadCustomerReport();
                    divCustomerReport.Visible = true;
                    break;
                case "Quotation":
                    LoadQuotationReport();
                    divQuotationReport.Visible = true;
                    break;
                case "SiteUtilization":
                    LoadSiteUtilizationReport();
                    divSiteUtilizationReport.Visible = true;
                    break;
                case "FinancialSummary":
                    LoadFinancialSummaryReport();
                    divFinancialSummaryReport.Visible = true;
                    break;
                case "All":
                default:
                    LoadSurveyReport();
                    LoadPaymentReport();
                    LoadStaffReport();
                    LoadCustomerReport();
                    LoadQuotationReport();
                    LoadSiteUtilizationReport();
                    LoadFinancialSummaryReport();
                    GenerateStatusChart();
                    GenerateRevenueChart();
                    GenerateSurveyTypesChart();
                    GenerateStaffWorkloadChart();
                    divSurveyReport.Visible = true;
                    divPaymentReport.Visible = true;
                    divStaffReport.Visible = true;
                    divCustomerReport.Visible = true;
                    divQuotationReport.Visible = true;
                    divSiteUtilizationReport.Visible = true;
                    divFinancialSummaryReport.Visible = true;
                    divStatusChart.Visible = true;
                    divRevenueChart.Visible = true;
                    divSurveyTypesChart.Visible = true;
                    divStaffWorkloadChart.Visible = true;
                    break;
            }
        }

        private void LoadSurveyReport()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                StringBuilder query = new StringBuilder();
                query.Append(@"
                    SELECT 
                        sd.survey_id,
                        s.name AS site_name,
                        s.city,
                        sd.status,
                        sd.soilType,
                        sd.dateUploaded,
                        st.name AS staff_name
                    FROM dbo.Survey_Data sd
                    LEFT JOIN dbo.Site s ON sd.site_id = s.site_id
                    LEFT JOIN dbo.Staff st ON sd.staff_id = st.staff_id
                    WHERE 1=1
                ");

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;
                if (!string.IsNullOrEmpty(txtStartDate.Text))
                {
                    query.Append(" AND sd.dateUploaded >= @StartDate");
                    cmd.Parameters.AddWithValue("@StartDate", txtStartDate.Text);
                }

                if (!string.IsNullOrEmpty(txtEndDate.Text))
                {
                    query.Append(" AND sd.dateUploaded <= @EndDate");
                    cmd.Parameters.AddWithValue("@EndDate", txtEndDate.Text);
                }

                if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
                {
                    query.Append(" AND sd.status = @Status");
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);
                }

                if (!string.IsNullOrEmpty(ddlCity.SelectedValue))
                {
                    query.Append(" AND s.city = @City");
                    cmd.Parameters.AddWithValue("@City", ddlCity.SelectedValue);
                }

                query.Append(" ORDER BY sd.dateUploaded DESC");
                cmd.CommandText = query.ToString();

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    conn.Open();
                    adapter.Fill(dt);
                    gvSurveyReport.DataSource = dt;
                    gvSurveyReport.DataBind();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading survey report: " + ex.Message);
                }
            }
        }

        private void LoadPaymentReport()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                StringBuilder query = new StringBuilder();
                query.Append(@"
                    SELECT 
                        p.payment_id,
                        p.quotation_id,
                        c.name + ' ' + c.surname AS customer_name,
                        p.amountPaid,
                        p.paymentDate,
                        p.paymentMethod,
                        s.name AS staff_name
                    FROM dbo.Payment p
                    LEFT JOIN dbo.Quotation q ON p.quotation_id = q.quotation_id
                    LEFT JOIN dbo.Customer c ON q.customer_id = c.customer_id
                    LEFT JOIN dbo.Staff s ON p.staff_id = s.staff_id
                    WHERE 1=1
                ");

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                if (!string.IsNullOrEmpty(txtStartDate.Text))
                {
                    query.Append(" AND p.paymentDate >= @StartDate");
                    cmd.Parameters.AddWithValue("@StartDate", txtStartDate.Text);
                }

                if (!string.IsNullOrEmpty(txtEndDate.Text))
                {
                    query.Append(" AND p.paymentDate <= @EndDate");
                    cmd.Parameters.AddWithValue("@EndDate", txtEndDate.Text);
                }

                query.Append(" ORDER BY p.paymentDate DESC");
                cmd.CommandText = query.ToString();

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    conn.Open();
                    adapter.Fill(dt);
                    gvPaymentReport.DataSource = dt;
                    gvPaymentReport.DataBind();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading payment report: " + ex.Message);
                }
            }
        }

        private void LoadStaffReport()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT 
                        s.name + ' ' + s.surname AS staff_name,
                        s.role,
                        COUNT(DISTINCT sd.survey_id) AS total_surveys,
                        ISNULL(SUM(asg.hours_worked), 0) AS total_hours,
                        s.hourlyRate
                    FROM dbo.Staff s
                    LEFT JOIN dbo.Survey_Data sd ON s.staff_id = sd.staff_id
                    LEFT JOIN dbo.Assigned_Surveyor asg ON s.staff_id = asg.staff_id
                    WHERE 1=1";

                if (!string.IsNullOrEmpty(ddlStaffRole.SelectedValue))
                {
                    query += " AND s.role = @Role";
                }

                query += " GROUP BY s.staff_id, s.name, s.surname, s.role, s.hourlyRate ORDER BY total_surveys DESC";

                SqlCommand cmd = new SqlCommand(query, conn);

                if (!string.IsNullOrEmpty(ddlStaffRole.SelectedValue))
                {
                    cmd.Parameters.AddWithValue("@Role", ddlStaffRole.SelectedValue);
                }

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    conn.Open();
                    adapter.Fill(dt);
                    gvStaffReport.DataSource = dt;
                    gvStaffReport.DataBind();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading staff report: " + ex.Message);
                }
            }
        }

        private void LoadCustomerReport()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT 
                        c.customer_id,
                        c.name + ' ' + c.surname AS customer_name,
                        c.city,
                        c.occupation,
                        COUNT(DISTINCT q.quotation_id) AS total_quotations,
                        COUNT(DISTINCT p.payment_id) AS total_payments,
                        ISNULL(SUM(p.amountPaid), 0) AS total_spent,
                        c.registrationDate
                    FROM dbo.Customer c
                    LEFT JOIN dbo.Quotation q ON c.customer_id = q.customer_id
                    LEFT JOIN dbo.Payment p ON q.quotation_id = p.quotation_id
                    WHERE 1=1";

                SqlCommand cmd = new SqlCommand(query, conn);

                if (!string.IsNullOrEmpty(ddlCity.SelectedValue))
                {
                    query += " AND c.city = @City";
                    cmd.Parameters.AddWithValue("@City", ddlCity.SelectedValue);
                }

                query += " GROUP BY c.customer_id, c.name, c.surname, c.city, c.occupation, c.registrationDate ORDER BY total_spent DESC";
                cmd.CommandText = query;

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    conn.Open();
                    adapter.Fill(dt);
                    gvCustomerReport.DataSource = dt;
                    gvCustomerReport.DataBind();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading customer report: " + ex.Message);
                }
            }
        }

        private void LoadQuotationReport()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                StringBuilder query = new StringBuilder();
                query.Append(@"
                    SELECT 
                        q.quotation_id,
                        c.name + ' ' + c.surname AS customer_name,
                        q.progress_status,
                        q.initiation_date,
                        q.estimated_completion,
                        q.average_cost,
                        q.total_amount,
                        CASE WHEN p.payment_id IS NOT NULL THEN 'Paid' ELSE 'Unpaid' END AS payment_status
                    FROM dbo.Quotation q
                    LEFT JOIN dbo.Customer c ON q.customer_id = c.customer_id
                    LEFT JOIN dbo.Payment p ON q.quotation_id = p.quotation_id
                    WHERE 1=1
                ");

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                if (!string.IsNullOrEmpty(txtStartDate.Text))
                {
                    query.Append(" AND q.initiation_date >= @StartDate");
                    cmd.Parameters.AddWithValue("@StartDate", txtStartDate.Text);
                }

                if (!string.IsNullOrEmpty(txtEndDate.Text))
                {
                    query.Append(" AND q.initiation_date <= @EndDate");
                    cmd.Parameters.AddWithValue("@EndDate", txtEndDate.Text);
                }

                query.Append(" ORDER BY q.initiation_date DESC");
                cmd.CommandText = query.ToString();

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    conn.Open();
                    adapter.Fill(dt);
                    gvQuotationReport.DataSource = dt;
                    gvQuotationReport.DataBind();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading quotation report: " + ex.Message);
                }
            }
        }
        private void LoadSiteUtilizationReport()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                StringBuilder query = new StringBuilder();
                query.Append(@"
                    SELECT 
                        s.site_id,
                        s.name AS site_name,
                        s.city,
                        s.terrainType,
                        COUNT(DISTINCT ss.site_survey_id) AS total_survey_types,
                        COUNT(DISTINCT sd.survey_id) AS total_surveys_conducted,
                        MAX(sd.dateUploaded) AS last_survey_date
                    FROM dbo.Site s
                    LEFT JOIN dbo.Site_Survey ss ON s.site_id = ss.site_id
                    LEFT JOIN dbo.Survey_Data sd ON s.site_id = sd.site_id
                    WHERE 1=1
                ");

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                if (!string.IsNullOrEmpty(ddlCity.SelectedValue))
                {
                    query.Append(" AND s.city = @City");
                    cmd.Parameters.AddWithValue("@City", ddlCity.SelectedValue);
                }

                query.Append(" GROUP BY s.site_id, s.name, s.city, s.terrainType ORDER BY total_surveys_conducted DESC");
                cmd.CommandText = query.ToString();

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    conn.Open();
                    adapter.Fill(dt);
                    gvSiteUtilizationReport.DataSource = dt;
                    gvSiteUtilizationReport.DataBind();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading site utilization report: " + ex.Message);
                }
            }
        }
        private void LoadFinancialSummaryReport()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                StringBuilder query = new StringBuilder();
                query.Append(@"
                    SELECT 
                        FORMAT(p.paymentDate, 'yyyy-MM') AS month_year,
                        COUNT(DISTINCT p.payment_id) AS total_transactions,
                        SUM(CASE WHEN p.paymentMethod = 'Cash' THEN p.amountPaid ELSE 0 END) AS cash_payments,
                        SUM(CASE WHEN p.paymentMethod = 'Card' THEN p.amountPaid ELSE 0 END) AS card_payments,
                        SUM(p.amountPaid) AS total_revenue,
                        AVG(p.amountPaid) AS average_transaction
                    FROM dbo.Payment p
                    WHERE 1=1
                ");

                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conn;

                if (!string.IsNullOrEmpty(txtStartDate.Text))
                {
                    query.Append(" AND p.paymentDate >= @StartDate");
                    cmd.Parameters.AddWithValue("@StartDate", txtStartDate.Text);
                }

                if (!string.IsNullOrEmpty(txtEndDate.Text))
                {
                    query.Append(" AND p.paymentDate <= @EndDate");
                    cmd.Parameters.AddWithValue("@EndDate", txtEndDate.Text);
                }

                query.Append(" GROUP BY FORMAT(p.paymentDate, 'yyyy-MM') ORDER BY month_year DESC");
                cmd.CommandText = query.ToString();

                SqlDataAdapter adapter = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    conn.Open();
                    adapter.Fill(dt);
                    gvFinancialSummaryReport.DataSource = dt;
                    gvFinancialSummaryReport.DataBind();
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error loading financial summary report: " + ex.Message);
                }
            }
        }

        private void GenerateStatusChart()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT status, COUNT(*) as count 
                    FROM dbo.Survey_Data 
                    WHERE status IS NOT NULL
                    GROUP BY status";

                SqlCommand cmd = new SqlCommand(query, conn);
                DataTable dt = new DataTable();
                SqlDataAdapter adapter = new SqlDataAdapter(cmd);

                try
                {
                    conn.Open();
                    adapter.Fill(dt);

                    var chartData = new
                    {
                        labels = new System.Collections.Generic.List<string>(),
                        values = new System.Collections.Generic.List<int>()
                    };

                    foreach (DataRow row in dt.Rows)
                    {
                        chartData.labels.Add(row["status"].ToString());
                        chartData.values.Add(Convert.ToInt32(row["count"]));
                    }

                    JavaScriptSerializer serializer = new JavaScriptSerializer();
                    hfStatusData.Value = serializer.Serialize(chartData);
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error generating status chart: " + ex.Message);
                }
            }
        }

        private void GenerateRevenueChart()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT 
                        FORMAT(paymentDate, 'MMM yyyy') as month,
                        SUM(amountPaid) as revenue
                    FROM dbo.Payment
                    WHERE paymentDate >= DATEADD(MONTH, -6, GETDATE())
                    GROUP BY FORMAT(paymentDate, 'MMM yyyy'), YEAR(paymentDate), MONTH(paymentDate)
                    ORDER BY YEAR(paymentDate), MONTH(paymentDate)";

                SqlCommand cmd = new SqlCommand(query, conn);
                DataTable dt = new DataTable();
                SqlDataAdapter adapter = new SqlDataAdapter(cmd);

                try
                {
                    conn.Open();
                    adapter.Fill(dt);

                    var chartData = new
                    {
                        labels = new System.Collections.Generic.List<string>(),
                        values = new System.Collections.Generic.List<decimal>()
                    };

                    foreach (DataRow row in dt.Rows)
                    {
                        chartData.labels.Add(row["month"].ToString());
                        chartData.values.Add(Convert.ToDecimal(row["revenue"]));
                    }

                    JavaScriptSerializer serializer = new JavaScriptSerializer();
                    hfRevenueData.Value = serializer.Serialize(chartData);
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error generating revenue chart: " + ex.Message);
                }
            }
        }

        private void GenerateSurveyTypesChart()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT 
                        st.typeName,
                        COUNT(ss.site_survey_id) as survey_count
                    FROM dbo.Survey_Type st
                    LEFT JOIN dbo.Site_Survey ss ON st.surveyType_id = ss.surveyType_id
                    GROUP BY st.typeName
                    ORDER BY survey_count DESC";

                SqlCommand cmd = new SqlCommand(query, conn);
                DataTable dt = new DataTable();
                SqlDataAdapter adapter = new SqlDataAdapter(cmd);

                try
                {
                    conn.Open();
                    adapter.Fill(dt);

                    var chartData = new
                    {
                        labels = new System.Collections.Generic.List<string>(),
                        values = new System.Collections.Generic.List<int>()
                    };

                    foreach (DataRow row in dt.Rows)
                    {
                        chartData.labels.Add(row["typeName"].ToString());
                        chartData.values.Add(Convert.ToInt32(row["survey_count"]));
                    }

                    JavaScriptSerializer serializer = new JavaScriptSerializer();
                    hfSurveyTypesData.Value = serializer.Serialize(chartData);
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error generating survey types chart: " + ex.Message);
                }
            }
        }

        private void GenerateStaffWorkloadChart()
        {
            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                string query = @"
                    SELECT 
                        s.name + ' ' + s.surname AS staff_name,
                        ISNULL(SUM(asg.hours_worked), 0) as total_hours
                    FROM dbo.Staff s
                    LEFT JOIN dbo.Assigned_Surveyor asg ON s.staff_id = asg.staff_id
                    WHERE s.role = 'Surveyor'
                    GROUP BY s.staff_id, s.name, s.surname
                    ORDER BY total_hours DESC";

                SqlCommand cmd = new SqlCommand(query, conn);
                DataTable dt = new DataTable();
                SqlDataAdapter adapter = new SqlDataAdapter(cmd);

                try
                {
                    conn.Open();
                    adapter.Fill(dt);

                    var chartData = new
                    {
                        labels = new System.Collections.Generic.List<string>(),
                        values = new System.Collections.Generic.List<decimal>()
                    };

                    foreach (DataRow row in dt.Rows)
                    {
                        chartData.labels.Add(row["staff_name"].ToString());
                        chartData.values.Add(Convert.ToDecimal(row["total_hours"]));
                    }

                    JavaScriptSerializer serializer = new JavaScriptSerializer();
                    hfStaffWorkloadData.Value = serializer.Serialize(chartData);
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine("Error generating staff workload chart: " + ex.Message);
                }
            }
        }

        protected void btnExportPDF_Click(object sender, EventArgs e)
        {
            try
            {
                Response.ContentType = "application/pdf";
                Response.AddHeader("content-disposition", "attachment;filename=Report_" + DateTime.Now.ToString("yyyyMMdd") + ".pdf");
                Response.Cache.SetCacheability(HttpCacheability.NoCache);

                iTextSharp.text.Document document = new iTextSharp.text.Document(PageSize.A4.Rotate(), 10, 10, 10, 10);
                PdfWriter writer = PdfWriter.GetInstance(document, Response.OutputStream);
                document.Open();

                iTextSharp.text.Font titleFont = FontFactory.GetFont("Arial", 18, iTextSharp.text.Font.BOLD);
                iTextSharp.text.Paragraph title = new iTextSharp.text.Paragraph("Business Intelligence Report\n\n", titleFont);
                title.Alignment = Element.ALIGN_CENTER;
                document.Add(title);

                iTextSharp.text.Font normalFont = FontFactory.GetFont("Arial", 10, iTextSharp.text.Font.NORMAL);
                document.Add(new iTextSharp.text.Paragraph("Report Period: " + txtStartDate.Text + " to " + txtEndDate.Text + "\n\n", normalFont));

                document.Add(new iTextSharp.text.Paragraph("Key Performance Indicators\n", FontFactory.GetFont("Arial", 12, iTextSharp.text.Font.BOLD)));
                document.Add(new iTextSharp.text.Paragraph("Total Sites: " + lblTotalSites.Text, normalFont));
                document.Add(new iTextSharp.text.Paragraph("Active Surveys: " + lblActiveSurveys.Text, normalFont));
                document.Add(new iTextSharp.text.Paragraph("Total Staff: " + lblTotalStaff.Text, normalFont));
                document.Add(new iTextSharp.text.Paragraph("Total Revenue: " + lblTotalRevenue.Text + "\n\n", normalFont));

                string reportType = ddlReportType.SelectedValue;

                if ((reportType == "Survey" || reportType == "All") && gvSurveyReport.Visible)
                {
                    ExportGridToPDF(document, gvSurveyReport, "Survey Data Report");
                }

                if ((reportType == "Payment" || reportType == "All") && gvPaymentReport.Visible)
                {
                    ExportGridToPDF(document, gvPaymentReport, "Payment Analysis Report");
                }

                if ((reportType == "Staff" || reportType == "All") && gvStaffReport.Visible)
                {
                    ExportGridToPDF(document, gvStaffReport, "Staff Performance Report");
                }

                if ((reportType == "Customer" || reportType == "All") && gvCustomerReport.Visible)
                {
                    ExportGridToPDF(document, gvCustomerReport, "Customer Analysis Report");
                }

                if ((reportType == "Quotation" || reportType == "All") && gvQuotationReport.Visible)
                {
                    ExportGridToPDF(document, gvQuotationReport, "Quotation Report");
                }

                if ((reportType == "SiteUtilization" || reportType == "All") && gvSiteUtilizationReport.Visible)
                {
                    ExportGridToPDF(document, gvSiteUtilizationReport, "Site Utilization Report");
                }

                if ((reportType == "FinancialSummary" || reportType == "All") && gvFinancialSummaryReport.Visible)
                {
                    ExportGridToPDF(document, gvFinancialSummaryReport, "Financial Summary Report");
                }

                document.Close();
                Response.End();
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error exporting to PDF: " + ex.Message);
            }
        }

        private void ExportGridToPDF(iTextSharp.text.Document document, GridView gv, string tableName)
        {
            if (gv.Rows.Count == 0) return;

            document.Add(new iTextSharp.text.Paragraph("\n" + tableName + "\n\n", FontFactory.GetFont("Arial", 12, iTextSharp.text.Font.BOLD)));

            PdfPTable table = new PdfPTable(gv.Columns.Count);
            table.WidthPercentage = 100;

            foreach (DataControlField column in gv.Columns)
            {
                PdfPCell cell = new PdfPCell(new Phrase(column.HeaderText, FontFactory.GetFont("Arial", 8, iTextSharp.text.Font.BOLD)));
                cell.BackgroundColor = new BaseColor(74, 144, 226);
                cell.HorizontalAlignment = Element.ALIGN_CENTER;
                table.AddCell(cell);
            }

            foreach (GridViewRow row in gv.Rows)
            {
                foreach (System.Web.UI.WebControls.TableCell cell in row.Cells)
                {
                    PdfPCell pdfCell = new PdfPCell(new Phrase(cell.Text, FontFactory.GetFont("Arial", 7)));
                    table.AddCell(pdfCell);
                }
            }

            document.Add(table);
        }

        protected void btnExportWord_Click(object sender, EventArgs e)
        {
            try
            {
                using (MemoryStream mem = new MemoryStream())
                {
                    using (WordprocessingDocument wordDoc = WordprocessingDocument.Create(mem, WordprocessingDocumentType.Document))
                    {
                        MainDocumentPart mainPart = wordDoc.AddMainDocumentPart();
                        mainPart.Document = new DocumentFormat.OpenXml.Wordprocessing.Document();
                        DocumentFormat.OpenXml.Wordprocessing.Body body = mainPart.Document.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Body());

                        DocumentFormat.OpenXml.Wordprocessing.Paragraph titlePara = body.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Paragraph());
                        DocumentFormat.OpenXml.Wordprocessing.Run titleRun = titlePara.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Run());
                        titleRun.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Text("Business Intelligence Report"));

                        DocumentFormat.OpenXml.Wordprocessing.Paragraph datePara = body.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Paragraph());
                        DocumentFormat.OpenXml.Wordprocessing.Run dateRun = datePara.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Run());
                        dateRun.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Text("Report Period: " + txtStartDate.Text + " to " + txtEndDate.Text));

                        AddParagraph(body, "Key Performance Indicators");
                        AddParagraph(body, "Total Sites: " + lblTotalSites.Text);
                        AddParagraph(body, "Active Surveys: " + lblActiveSurveys.Text);
                        AddParagraph(body, "Total Staff: " + lblTotalStaff.Text);
                        AddParagraph(body, "Total Revenue: " + lblTotalRevenue.Text);

                        string reportType = ddlReportType.SelectedValue;

                        if ((reportType == "Survey" || reportType == "All") && gvSurveyReport.Visible)
                        {
                            ExportGridToWord(body, gvSurveyReport, "Survey Data Report");
                        }

                        if ((reportType == "Payment" || reportType == "All") && gvPaymentReport.Visible)
                        {
                            ExportGridToWord(body, gvPaymentReport, "Payment Analysis Report");
                        }

                        if ((reportType == "Staff" || reportType == "All") && gvStaffReport.Visible)
                        {
                            ExportGridToWord(body, gvStaffReport, "Staff Performance Report");
                        }

                        if ((reportType == "Customer" || reportType == "All") && gvCustomerReport.Visible)
                        {
                            ExportGridToWord(body, gvCustomerReport, "Customer Analysis Report");
                        }

                        if ((reportType == "Quotation" || reportType == "All") && gvQuotationReport.Visible)
                        {
                            ExportGridToWord(body, gvQuotationReport, "Quotation Report");
                        }

                        if ((reportType == "SiteUtilization" || reportType == "All") && gvSiteUtilizationReport.Visible)
                        {
                            ExportGridToWord(body, gvSiteUtilizationReport, "Site Utilization Report");
                        }

                        if ((reportType == "FinancialSummary" || reportType == "All") && gvFinancialSummaryReport.Visible)
                        {
                            ExportGridToWord(body, gvFinancialSummaryReport, "Financial Summary Report");
                        }

                        mainPart.Document.Save();
                    }

                    Response.Clear();
                    Response.ContentType = "application/vnd.openxmlformats-officedocument.wordprocessingml.document";
                    Response.AddHeader("content-disposition", "attachment;filename=Report_" + DateTime.Now.ToString("yyyyMMdd") + ".docx");
                    Response.BinaryWrite(mem.ToArray());
                    Response.End();
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error exporting to Word: " + ex.Message);
            }
        }

        private void AddParagraph(DocumentFormat.OpenXml.Wordprocessing.Body body, string text)
        {
            DocumentFormat.OpenXml.Wordprocessing.Paragraph para = body.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Paragraph());
            DocumentFormat.OpenXml.Wordprocessing.Run run = para.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Run());
            run.AppendChild(new DocumentFormat.OpenXml.Wordprocessing.Text(text));
        }

        private void ExportGridToWord(DocumentFormat.OpenXml.Wordprocessing.Body body, GridView gv, string tableName)
        {
            if (gv.Rows.Count == 0) return;

            AddParagraph(body, "");
            AddParagraph(body, tableName);

            DocumentFormat.OpenXml.Wordprocessing.Table table = new DocumentFormat.OpenXml.Wordprocessing.Table();

            DocumentFormat.OpenXml.Wordprocessing.TableRow headerRow = new DocumentFormat.OpenXml.Wordprocessing.TableRow();
            foreach (DataControlField column in gv.Columns)
            {
                DocumentFormat.OpenXml.Wordprocessing.TableCell cell = new DocumentFormat.OpenXml.Wordprocessing.TableCell();
                cell.Append(new DocumentFormat.OpenXml.Wordprocessing.Paragraph(
                    new DocumentFormat.OpenXml.Wordprocessing.Run(
                        new DocumentFormat.OpenXml.Wordprocessing.Text(column.HeaderText))));
                headerRow.Append(cell);
            }
            table.Append(headerRow);

            foreach (GridViewRow row in gv.Rows)
            {
                DocumentFormat.OpenXml.Wordprocessing.TableRow dataRow = new DocumentFormat.OpenXml.Wordprocessing.TableRow();
                foreach (System.Web.UI.WebControls.TableCell cell in row.Cells)
                {
                    DocumentFormat.OpenXml.Wordprocessing.TableCell wordCell = new DocumentFormat.OpenXml.Wordprocessing.TableCell();
                    wordCell.Append(new DocumentFormat.OpenXml.Wordprocessing.Paragraph(
                        new DocumentFormat.OpenXml.Wordprocessing.Run(
                            new DocumentFormat.OpenXml.Wordprocessing.Text(cell.Text))));
                    dataRow.Append(wordCell);
                }
                table.Append(dataRow);
            }

            body.Append(table);
        }
    }
}
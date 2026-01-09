<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Reports.aspx.cs" Inherits="MES_M4.Reports" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Reports - Mndeni Engineering Surveys Inc.</title>
    <webopt:bundlereference runat="server" path="~/Content/css" />    
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.0/font/bootstrap-icons.css"/>
    <script src="https://cdn.jsdelivr.net/npm/chart.js@3.9.1/dist/chart.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    
    <style>
        .report-container {
            background-color: rgba(255,255,255,0);
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            margin: 60px 20px 30px 20px;
            padding: 30px;
        }
        .header-section {
            background: linear-gradient(135deg, #4A90E2 0%, #1E3A8A 100%);
            color: white;
            padding: 30px;
            border-radius: 10px;
            margin-bottom: 30px;
            text-align: center;
        }
        .filter-section {
            background: rgba(255,255,255,0.8);
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 30px;
            border: 2px solid #e9ecef;
        }
        .chart-container {
            background: rgba(255,255,255,0.8);
            padding: 25px;
            border-radius: 10px;
            margin-bottom: 30px;
            box-shadow: 0 4px 6px rgba(0,0,0,0.1);
            border: 1px solid #e9ecef;
        }
        .chart-wrapper {
            position: relative;
            height: 400px;
        }
        .stat-card {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 25px;
            border-radius: 10px;
            text-align: center;
            margin-bottom: 20px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
        }
        .stat-value {
            font-size: 2.5em;
            font-weight: bold;
            margin: 10px 0;
        }
        .stat-label {
            font-size: 1.1em;
            opacity: 0.9;
        }
        .btn-generate {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            padding: 12px 30px;
            font-size: 1.1em;
            font-weight: 600;
            border-radius: 8px;
            transition: transform 0.2s;
            color: white;
        }
        .btn-generate:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            color: white;
        }
        .btn-clear {
            background: #95a5a6;
            border: none;
            padding: 12px 30px;
            font-size: 1.1em;
            font-weight: 600;
            border-radius: 8px;
            transition: transform 0.2s;
            color: white;
        }
        .btn-clear:hover {
            background: #7f8c8d;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
            color: white;
        }
        .btn-export {
            padding: 10px 25px;
            font-weight: 600;
            border-radius: 8px;
            transition: all 0.3s;
            margin: 5px;
        }
        .btn-export-pdf {
            background: #e74c3c;
            color: white;
            border: none;
        }
        .btn-export-pdf:hover {
            background: #c0392b;
            transform: translateY(-2px);
            color: white;
        }
        .btn-export-excel {
            background: #27ae60;
            color: white;
            border: none;
        }
        .btn-export-excel:hover {
            background: #229954;
            transform: translateY(-2px);
            color: white;
        }
        .btn-export-word {
            background: #2980b9;
            color: white;
            border: none;
        }
        .btn-export-word:hover {
            background: #1f6391;
            transform: translateY(-2px);
            color: white;
        }
        .export-section {
            background: #f8f9fa;
            padding: 20px;
            border-radius: 10px;
            margin-bottom: 30px;
            text-align: center;
            border: 2px solid #e9ecef;
        }
        .gridview-container {
            overflow-x: auto;
            margin-top: 20px;
        }
        .table {
            background: white;
        }
        .table thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        .table-striped tbody tr:nth-of-type(odd) {
            background-color: rgba(102, 126, 234, 0.05);
        }
    </style>
    <script type="text/javascript">
        function parseChartData(clientId) {
            const element = document.getElementById(clientId);
            if (!element || !element.value) return null;
            try {
                return JSON.parse(element.value);
            } catch (e) {
                console.error('Error parsing chart data:', e);
                return null;
            }
        }

        window.onload = function () {
            
            const statusData = parseChartData('<%= hfStatusData.ClientID %>');
            if (statusData && statusData.labels && statusData.labels.length > 0) {
                const ctxPie = document.getElementById('statusPieChart');
                if (ctxPie) {
                    new Chart(ctxPie.getContext('2d'), {
                        type: 'pie',
                        data: {
                            labels: statusData.labels,
                            datasets: [{
                                data: statusData.values,
                                backgroundColor: [
                                    '#4CAF50',
                                    '#FF9800',
                                    '#F44336',
                                    '#2196F3',
                                    '#9C27B0'
                                ]
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            plugins: {
                                legend: {
                                    position: 'bottom'
                                }
                            }
                        }
                    });
                }
            }

            
            const revenueData = parseChartData('<%= hfRevenueData.ClientID %>');
            if (revenueData && revenueData.labels && revenueData.labels.length > 0) {
                const ctxBar = document.getElementById('revenueBarChart');
                if (ctxBar) {
                    new Chart(ctxBar.getContext('2d'), {
                        type: 'bar',
                        data: {
                            labels: revenueData.labels,
                            datasets: [{
                                label: 'Revenue (R)',
                                data: revenueData.values,
                                backgroundColor: 'rgba(102, 126, 234, 0.8)',
                                borderColor: 'rgba(102, 126, 234, 1)',
                                borderWidth: 2
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            scales: {
                                y: {
                                    beginAtZero: true
                                }
                            }
                        }
                    });
                }
            }

            
            const surveyTypesData = parseChartData('<%= hfSurveyTypesData.ClientID %>');
            if (surveyTypesData && surveyTypesData.labels && surveyTypesData.labels.length > 0) {
                const ctxSurvey = document.getElementById('surveyTypesBarChart');
                if (ctxSurvey) {
                    new Chart(ctxSurvey.getContext('2d'), {
                        type: 'bar',
                        data: {
                            labels: surveyTypesData.labels,
                            datasets: [{
                                label: 'Number of Surveys',
                                data: surveyTypesData.values,
                                backgroundColor: 'rgba(118, 75, 162, 0.8)',
                                borderColor: 'rgba(118, 75, 162, 1)',
                                borderWidth: 2
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            indexAxis: 'y',
                            scales: {
                                x: {
                                    beginAtZero: true
                                }
                            }
                        }
                    });
                }
            }

           
            const staffWorkloadData = parseChartData('<%= hfStaffWorkloadData.ClientID %>');
            if (staffWorkloadData && staffWorkloadData.labels && staffWorkloadData.labels.length > 0) {
                const ctxLine = document.getElementById('staffWorkloadLineChart');
                if (ctxLine) {
                    new Chart(ctxLine.getContext('2d'), {
                        type: 'line',
                        data: {
                            labels: staffWorkloadData.labels,
                            datasets: [{
                                label: 'Hours Worked',
                                data: staffWorkloadData.values,
                                borderColor: 'rgba(102, 126, 234, 1)',
                                backgroundColor: 'rgba(102, 126, 234, 0.1)',
                                tension: 0.4,
                                fill: true
                            }]
                        },
                        options: {
                            responsive: true,
                            maintainAspectRatio: false,
                            scales: {
                                y: {
                                    beginAtZero: true
                                }
                            }
                        }
                    });
                }
            }
        };
    </script>
</head>
<body>
    <!-- Navigation Bar -->
    <div class="navbar navbar-expand-lg navbar-dark fixed-top shadow-sm" style="background-color: #003366;">
        <div class="container-fluid d-flex justify-content-between align-items-center">
            <div class="d-flex align-items-center">
                <img runat="server" src="Images/MESLogo.jpeg" alt="MES Logo" />
                <span class="navbar-brand mb-0 h5 text-white" style="margin-left:40px">Survey Management System</span>
            </div>
            <div>
                <a href="LoggedInViewer.aspx" style="text-decoration: none; color: #007bff;">&larr; Back to Menu</a>
            </div>
            <div class="d-flex align-items-center text-black">
                <span class="me-3">Logged in as: <strong><%= Session["Email"] %></strong></span>
                <a href="Home.aspx" title="Logout" class="text-black ms-3" onclick="return confirm('Are you sure you want to log out?')">
                    <i class="bi bi-box-arrow-right" style="font-size: 1.5rem;"></i>
                </a>
            </div>
        </div>
    </div>

    <form id="form1" runat="server">

        <div class="report-container">
        
            <div class="header-section">
                <h1><i class="bi bi-graph-up"></i> Business Intelligence Dashboard</h1>
                <p class="mb-0">Survey Service Management System - Comprehensive Analytics & Reports</p>
            </div>

        
            <div class="row mb-4">
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-label">Total Sites</div>
                        <div class="stat-value">
                            <asp:Label ID="lblTotalSites" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-label">Active Surveys</div>
                        <div class="stat-value">
                            <asp:Label ID="lblActiveSurveys" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-label">Total Staff</div>
                        <div class="stat-value">
                            <asp:Label ID="lblTotalStaff" runat="server" Text="0"></asp:Label>
                        </div>
                    </div>
                </div>
                <div class="col-md-3">
                    <div class="stat-card">
                        <div class="stat-label">Total Revenue</div>
                        <div class="stat-value">
                            <asp:Label ID="lblTotalRevenue" runat="server" Text="R 0"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

       
            <div class="filter-section">
                <h3 class="mb-4"><i class="bi bi-funnel"></i>Report Filters</h3>
                <div class="row">
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Report Type</label>
                        <asp:DropDownList ID="ddlReportType" runat="server" CssClass="form-select">
                            <asp:ListItem Text="All Reports" Value="All" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Survey Report" Value="Survey"></asp:ListItem>
                            <asp:ListItem Text="Payment Report" Value="Payment"></asp:ListItem>
                            <asp:ListItem Text="Staff Report" Value="Staff"></asp:ListItem>
                            <asp:ListItem Text="Survey Types" Value="SurveyTypes"></asp:ListItem>
                            <asp:ListItem Text="Customer Analysis" Value="Customer"></asp:ListItem>
                            <asp:ListItem Text="Quotation Analysis" Value="Quotation"></asp:ListItem>
                            <asp:ListItem Text="Site Utilization" Value="SiteUtilization"></asp:ListItem>
                            <asp:ListItem Text="Financial Summary" Value="FinancialSummary"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">Start Date</label>
                        <asp:TextBox ID="txtStartDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                    <div class="col-md-4">
                        <label class="form-label fw-bold">End Date</label>
                        <asp:TextBox ID="txtEndDate" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                    </div>
                </div>
                <div class="row mt-3">
                    <div class="col-md-3">
                        <label class="form-label fw-bold">Survey Status</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select">
                            <asp:ListItem Text="All Status" Value=""></asp:ListItem>
                            <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                            <asp:ListItem Text="In Progress" Value="In Progress"></asp:ListItem>
                            <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold">City</label>
                        <asp:DropDownList ID="ddlCity" runat="server" CssClass="form-select">
                            <asp:ListItem Text="All Cities" Value=""></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold">Survey Type</label>
                        <asp:DropDownList ID="ddlSurveyType" runat="server" CssClass="form-select">
                            <asp:ListItem Text="All Types" Value=""></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-3">
                        <label class="form-label fw-bold">Staff Role</label>
                        <asp:DropDownList ID="ddlStaffRole" runat="server" CssClass="form-select">
                            <asp:ListItem Text="All Roles" Value=""></asp:ListItem>
                            <asp:ListItem Text="Manager" Value="Manager"></asp:ListItem>
                            <asp:ListItem Text="Admin" Value="Admin"></asp:ListItem>
                            <asp:ListItem Text="Surveyor" Value="Surveyor"></asp:ListItem>
                            <asp:ListItem Text="Receptionist" Value="Receptionist"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>
                <div class="row mt-3">
                    <div class="col-md-6">
                        <asp:Button ID="btnGenerateReport" runat="server" Text="Generate Reports" 
                            CssClass="btn btn-primary btn-generate w-100" OnClick="btnGenerateReport_Click" />
                    </div>
                    <div class="col-md-6">
                        <asp:Button ID="btnClearFilters" runat="server" Text="Clear Filters" 
                            CssClass="btn btn-secondary btn-clear w-100" OnClick="btnClearFilters_Click" />
                    </div>
                </div>
            </div>

            <!-- Export Section -->
            <div class="export-section">
                <h4 class="mb-3"><i class="bi bi-download"></i> Export Report</h4>
                <asp:Button ID="btnExportPDF" runat="server" Text="Export to PDF" 
                    CssClass="btn btn-export btn-export-pdf" OnClick="btnExportPDF_Click" />
                <asp:Button ID="btnExportWord" runat="server" Text="Export to Word" 
                    CssClass="btn btn-export btn-export-word" OnClick="btnExportWord_Click" />
            </div>

        
            <div class="row">
          
                <div class="col-md-6" id="divStatusChart" runat="server" visible="false">
                    <div class="chart-container">
                        <h4 class="mb-3">
                            <i class="bi bi-pie-chart-fill"></i> Survey Status Distribution
                        </h4>
                        <div class="chart-wrapper">
                            <canvas id="statusPieChart"></canvas>
                        </div>
                    </div>
                </div>

            
                <div class="col-md-6" id="divRevenueChart" runat="server" visible="false">
                    <div class="chart-container">
                        <h4 class="mb-3">
                            <i class="bi bi-bar-chart-fill"></i> Monthly Revenue Analysis
                        </h4>
                        <div class="chart-wrapper">
                            <canvas id="revenueBarChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

            <div class="row">
            
                <div class="col-md-6" id="divSurveyTypesChart" runat="server" visible="false">
                    <div class="chart-container">
                        <h4 class="mb-3">
                            <i class="bi bi-clipboard-data"></i> Survey Types Performance
                        </h4>
                        <div class="chart-wrapper">
                            <canvas id="surveyTypesBarChart"></canvas>
                        </div>
                    </div>
                </div>

            
                <div class="col-md-6" id="divStaffWorkloadChart" runat="server" visible="false">
                    <div class="chart-container">
                        <h4 class="mb-3">
                            <i class="bi bi-graph-up"></i> Staff Workload Trend
                        </h4>
                        <div class="chart-wrapper">
                            <canvas id="staffWorkloadLineChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>

        
            <div class="chart-container" id="divSurveyReport" runat="server" visible="false">
                <h4 class="mb-3">
                    <i class="bi bi-file-earmark-text"></i> Survey Data Report
                </h4>
                <div class="gridview-container">
                    <asp:GridView ID="gvSurveyReport" runat="server" CssClass="table table-striped table-hover" 
                        AutoGenerateColumns="False" EmptyDataText="No data available for the selected filters.">
                        <Columns>
                            <asp:BoundField DataField="survey_id" HeaderText="Survey ID" />
                            <asp:BoundField DataField="site_name" HeaderText="Site Name" />
                            <asp:BoundField DataField="city" HeaderText="City" />
                            <asp:BoundField DataField="status" HeaderText="Status" />
                            <asp:BoundField DataField="soilType" HeaderText="Soil Type" />
                            <asp:BoundField DataField="dateUploaded" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="staff_name" HeaderText="Surveyor" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

      
            <div class="chart-container" id="divPaymentReport" runat="server" visible="false">
                <h4 class="mb-3">
                    <i class="bi bi-cash-coin"></i> Payment Analysis Report
                </h4>
                <div class="gridview-container">
                    <asp:GridView ID="gvPaymentReport" runat="server" CssClass="table table-striped table-hover" 
                        AutoGenerateColumns="False" EmptyDataText="No payment data available.">
                        <Columns>
                            <asp:BoundField DataField="payment_id" HeaderText="Payment ID" />
                            <asp:BoundField DataField="quotation_id" HeaderText="Quotation ID" />
                            <asp:BoundField DataField="customer_name" HeaderText="Customer" />
                            <asp:BoundField DataField="amountPaid" HeaderText="Amount" DataFormatString="R {0:N2}" />
                            <asp:BoundField DataField="paymentDate" HeaderText="Date" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="paymentMethod" HeaderText="Method" />
                            <asp:BoundField DataField="staff_name" HeaderText="Processed By" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

       
            <div class="chart-container" id="divStaffReport" runat="server" visible="false">
                <h4 class="mb-3">
                    <i class="bi bi-people-fill"></i> Staff Performance Report
                </h4>
                <div class="gridview-container">
                    <asp:GridView ID="gvStaffReport" runat="server" CssClass="table table-striped table-hover" 
                        AutoGenerateColumns="False" EmptyDataText="No staff data available.">
                        <Columns>
                            <asp:BoundField DataField="staff_name" HeaderText="Staff Name" />
                            <asp:BoundField DataField="role" HeaderText="Role" />
                            <asp:BoundField DataField="total_surveys" HeaderText="Total Surveys" />
                            <asp:BoundField DataField="total_hours" HeaderText="Total Hours" DataFormatString="{0:N2}" />
                            <asp:BoundField DataField="hourlyRate" HeaderText="Hourly Rate" DataFormatString="R {0:N2}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

        
            <div class="chart-container" id="divCustomerReport" runat="server" visible="false">
                <h4 class="mb-3">
                    <i class="bi bi-person-badge"></i> Customer Analysis Report
                </h4>
                <div class="gridview-container">
                    <asp:GridView ID="gvCustomerReport" runat="server" CssClass="table table-striped table-hover" 
                        AutoGenerateColumns="False" EmptyDataText="No customer data available.">
                        <Columns>
                            <asp:BoundField DataField="customer_id" HeaderText="Customer ID" />
                            <asp:BoundField DataField="customer_name" HeaderText="Customer Name" />
                            <asp:BoundField DataField="city" HeaderText="City" />
                            <asp:BoundField DataField="occupation" HeaderText="Occupation" />
                            <asp:BoundField DataField="total_quotations" HeaderText="Total Quotations" />
                            <asp:BoundField DataField="total_payments" HeaderText="Total Payments" />
                            <asp:BoundField DataField="total_spent" HeaderText="Total Spent" DataFormatString="R {0:N2}" />
                            <asp:BoundField DataField="registrationDate" HeaderText="Registration Date" DataFormatString="{0:yyyy-MM-dd}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

       
            <div class="chart-container" id="divQuotationReport" runat="server" visible="false">
                <h4 class="mb-3">
                    <i class="bi bi-file-earmark-check"></i> Quotation Analysis Report
                </h4>
                <div class="gridview-container">
                    <asp:GridView ID="gvQuotationReport" runat="server" CssClass="table table-striped table-hover" 
                        AutoGenerateColumns="False" EmptyDataText="No quotation data available.">
                        <Columns>
                            <asp:BoundField DataField="quotation_id" HeaderText="Quotation ID" />
                            <asp:BoundField DataField="customer_name" HeaderText="Customer" />
                            <asp:BoundField DataField="progress_status" HeaderText="Status" />
                            <asp:BoundField DataField="initiation_date" HeaderText="Initiation Date" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="estimated_completion" HeaderText="Est. Completion" DataFormatString="{0:yyyy-MM-dd}" />
                            <asp:BoundField DataField="average_cost" HeaderText="Avg Cost" DataFormatString="R {0:N2}" />
                            <asp:BoundField DataField="total_amount" HeaderText="Total Amount" DataFormatString="R {0:N2}" />
                            <asp:BoundField DataField="payment_status" HeaderText="Payment Status" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

        
            <div class="chart-container" id="divSiteUtilizationReport" runat="server" visible="false">
                <h4 class="mb-3">
                    <i class="bi bi-geo-alt-fill"></i> Site Utilization Report
                </h4>
                <div class="gridview-container">
                    <asp:GridView ID="gvSiteUtilizationReport" runat="server" CssClass="table table-striped table-hover" 
                        AutoGenerateColumns="False" EmptyDataText="No site data available.">
                        <Columns>
                            <asp:BoundField DataField="site_id" HeaderText="Site ID" />
                            <asp:BoundField DataField="site_name" HeaderText="Site Name" />
                            <asp:BoundField DataField="city" HeaderText="City" />
                            <asp:BoundField DataField="terrainType" HeaderText="Terrain Type" />
                            <asp:BoundField DataField="total_survey_types" HeaderText="Survey Types" />
                            <asp:BoundField DataField="total_surveys_conducted" HeaderText="Surveys Conducted" />
                            <asp:BoundField DataField="last_survey_date" HeaderText="Last Survey" DataFormatString="{0:yyyy-MM-dd}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>

        
            <div class="chart-container" id="divFinancialSummaryReport" runat="server" visible="false">
                <h4 class="mb-3">
                    <i class="bi bi-currency-dollar"></i> Financial Summary Report
                </h4>
                <div class="gridview-container">
                    <asp:GridView ID="gvFinancialSummaryReport" runat="server" CssClass="table table-striped table-hover" 
                        AutoGenerateColumns="False" EmptyDataText="No financial data available.">
                        <Columns>
                            <asp:BoundField DataField="month_year" HeaderText="Month" />
                            <asp:BoundField DataField="total_transactions" HeaderText="Total Transactions" />
                            <asp:BoundField DataField="cash_payments" HeaderText="Cash Payments" DataFormatString="R {0:N2}" />
                            <asp:BoundField DataField="card_payments" HeaderText="Card Payments" DataFormatString="R {0:N2}" />
                            <asp:BoundField DataField="total_revenue" HeaderText="Total Revenue" DataFormatString="R {0:N2}" />
                            <asp:BoundField DataField="average_transaction" HeaderText="Avg Transaction" DataFormatString="R {0:N2}" />
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>

    
        <asp:HiddenField ID="hfStatusData" runat="server" />
        <asp:HiddenField ID="hfRevenueData" runat="server" />
        <asp:HiddenField ID="hfSurveyTypesData" runat="server" />
        <asp:HiddenField ID="hfStaffWorkloadData" runat="server" />

    </form>
</body>
</html>

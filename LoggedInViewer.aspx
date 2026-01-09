<%@ Page Title="Menu" Language="C#"  AutoEventWireup="true" CodeBehind="LoggedInViewer.aspx.cs" Inherits="MES_M4.LoggedInViewer" %>

<!DOCTYPE html>

<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><%: Page.Title %> - Mndeni Engineering Surveyors Inc.</title>

    <asp:PlaceHolder runat="server">
        <%: Scripts.Render("~/bundles/modernizr") %>
    </asp:PlaceHolder>
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

</head>
<body>
    <!-- Top Navigation Bar -->
    <div class="navbar navbar-expand-lg navbar-dark fixed-top shadow-sm" style="background-color: rgba(255,255,255,0.9);">
        <div class="container-fluid d-flex justify-content-between align-items-center">

            <!-- Left: Logo -->
            <div class="d-flex align-items-center">
                <img runat="server" src="Images/MESLogo.jpeg" alt="MES Logo" />
                <span class="navbar-brand mb-0 h5 text-white" style="margin-left:40px">Survey Management System</span>
            </div>

            <!-- Right: User Info and Logout -->
            <div class="d-flex align-items-center text-black">
                <span class="me-3">Logged in as: <strong><%= Session["Email"] %></strong></span>
                
                <a href="Home.aspx" title="Logout" class="text-black ms-3" onclick="return confirm('Are you sure you want to log out?')";>
                    <i class="bi bi-box-arrow-right" style="font-size: 1.5rem;"></i>
                </a>
            </div>
        </div>
    </div>

    <div class="card text-center mb-5" style="margin-top:80px">
        <h2 class="fw-bold text-primary">Welcome to the Survey Management System</h2>
        <p class="text-muted">
            Manage all your survey requests, quotations, payments, and personal profile in one place.
        </p>
    </div>

    <div class="row" style="margin-bottom:80px">
       <!-- Request a Survey -->
        <div id="requestSurveyCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-clipboard-plus text-primary" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">Request a Survey</h5>
                    <p class="text-muted">Submit a new survey request for approval and scheduling.</p>
                    <a href="RequestSurvey.aspx" class="btn btn-outline-primary btn-sm">Create Request</a>
                </div>
            </div>
        </div>

        <!-- All Surveys -->
        <div id="viewSurveyCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-clipboard-check text-success" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">All Surveys</h5>
                    <p class="text-muted">Track all the  surveys that you have.</p>
                    <a href="Surveys.aspx" class="btn btn-outline-success btn-sm">View Surveys</a>
                </div>
            </div>
        </div>

        <!-- My Quotations 
        <div id="custQuotationsCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-file-earmark-text text-warning" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">My Quotations</h5>
                    <p class="text-muted">Review quotations received for your requested surveys.</p>
                    <a href="MyQuotations.aspx" class="btn btn-outline-warning btn-sm">View Quotations</a>
                </div>
            </div>
        </div>
            -->

        <!-- My Payments -->
        <div id="paymentsCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-credit-card text-danger" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">My Payments</h5>
                    <p class="text-muted">View your payment history for all surveys.</p>
                    <a href="Payment.aspx" class="btn btn-outline-danger btn-sm">View Payments</a>
                </div>
            </div>
        </div>

        <!-- My Profile -->
        <div id="custProfileCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-person-circle text-info" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">My Profile</h5>
                    <p class="text-muted">Update your personal details and account settings.</p>
                    <a href="CustomerProfile.aspx" class="btn btn-outline-info btn-sm">Edit Profile</a>
                </div>
            </div>
        </div>
        
        <!-- Manage Surveys -->
        <div id="manageSurveysCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-clipboard-data text-success" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">Manage Surveys</h5>
                    <p class="text-muted">Approve, assign, and monitor ongoing surveys.</p>
                    <a href="ManageSurveys.aspx" class="btn btn-outline-success btn-sm">Manage</a>
                </div>
            </div>
        </div>

        <!-- Manage Quotations 
        <div id="quotationsCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-file-earmark-bar-graph text-warning" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">Manage Quotations</h5>
                    <p class="text-muted">View and approve customer quotations.</p>
                    <a href="ManageQuotations.aspx" class="btn btn-outline-warning btn-sm">View</a>
                </div>
            </div>
        </div>
            -->

        <!-- Manage Payments -->
        <div id="managePaymentsCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-gear text-orange" style="font-size: 2.5rem; color: #fd7e14;"></i>
                    <h5 class="mt-3">View Payments</h5>
                    <p class="text-muted">View all payment transactions.</p>
                    <a href="ManagePayments.aspx" class="btn btn-outline" style="color:#fd7e14; border-color:#fd7e14;">View</a>
                </div>
            </div>
        </div>

        <!-- Upload Survey Data -->
        <div id="surveyData" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-cloud-arrow-up" style="font-size: 2.5rem; color: #0dcaf0;"></i>
                    <h5 class="mt-3">Upload Survey Data</h5>
                    <p class="text-muted">Upload and manage collected survey data.</p>
                    <a href="UploadData.aspx" class="btn btn-outline-info btn-sm">Manage Data</a>
                </div>
            </div>
        </div>

        <!-- Surveys Progress -->
        <div id="surveyProgress" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-graph-up text-success" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">Surveys Progress</h5>
                    <p class="text-muted">Monitor survey performance and completion rate.</p>
                    <a href="SurveyProgress.aspx" class="btn btn-outline-success btn-sm">View Progress</a>
                </div>
            </div>
        </div>

        <!-- Customer Sites -->
        <div id="sitesCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-house-door text-purple" style="font-size: 2.5rem; color: #6f42c1;"></i>
                    <h5 class="mt-3">Customer Sites</h5>
                    <p class="text-muted">Explore registered sites and their survey data.</p>
                    <a href="Sites.aspx" class="btn btn-outline" style="color:#6f42c1; border-color:#6f42c1;">View Sites</a>
                </div>
            </div>
        </div>

        

        <!-- Staff -->
        <div id="staffCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-person-gear" style="font-size: 2.5rem; color: #495057;"></i>
                    <h5 class="mt-3">Manage Staff</h5>
                    <p class="text-muted">Manage staff roles and permissions.</p>
                    <a href="ManageSfuff.aspx" class="btn btn-outline" style="color:#495057; border-color:#495057;">View Staff</a>
                </div>
            </div>
        </div>

        <!-- Customers -->
        
        <div id="reportsCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <!-- Updated icon for reports -->
                    <i class="bi bi-file-earmark-text-fill" style="font-size: 2.5rem; color: #0d6efd;"></i>
                    <h5 class="mt-3">Reports</h5>
                    <p class="text-muted">View detailed reports and analyze data trends.</p>
                    <a href="Reports.aspx" class="btn btn-outline" style="color:#0d6efd; border-color:#0d6efd;">View Reports</a>
                </div>
            </div>
        </div>

        <!-- Survey Team -->
        <div id="teamCard" runat="server" class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                   <i class="bi bi-person-circle text-info" style="font-size: 2.5rem;"></i>
                    <h5 class="mt-3">My Profile</h5>
                    <p class="text-muted">Update your personal details and account settings.</p>
                    <a href="ManageProfile.aspx" class="btn btn-outline-secondary btn-sm">Edit Profile</a>
                </div>
            </div>
        </div>
        <!--div class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-heart-fill" style="font-size: 2.5rem; color: #d63384;"></i>
                    <h5 class="mt-3">Customer Care</h5>
                    <p class="text-muted">Engage with clients and ensure excellent service satisfaction.</p>
                    <a href="CustomerCare.aspx" class="btn btn-outline" style="color:#d63384; border-color:#d63384;">Contact Team</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-award-fill" style="font-size: 2.5rem; color: #e0a800;"></i>
                    <h5 class="mt-3">Achievements</h5>
                    <p class="text-muted">Celebrate milestones and recognize outstanding performance.</p>
                    <a href="Achievements.aspx" class="btn btn-outline" style="color:#e0a800; border-color:#e0a800;">View Awards</a>
                </div>
            </div>
        </div>

        <div class="col-md-4 mb-4">
            <div class="card border-0 shadow-sm h-100">
                <div class="card-body text-center">
                    <i class="bi bi-shield-lock-fill" style="font-size: 2.5rem; color: #6610f2;"></i>
                    <h5 class="mt-3">Admin Portal</h5>
                    <p class="text-muted">Access administrative controls and manage user permissions.</p>
                    <a href="AdminPortal.aspx" class="btn btn-outline" style="color:#6610f2; border-color:#6610f2;">Go to Admin</a>
                </div>
            </div>
        </div-->


    </div>
</body>
</html>

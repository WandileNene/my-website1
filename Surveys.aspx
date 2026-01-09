<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Surveys.aspx.cs" Inherits="MES_M4.Surveys" %>


<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Surveys - Mndeni Engineering Surveyors Inc.</title>
    <style>
        body {
            padding-top: 50px;
            padding-bottom: 20px;
        }
        .report-container {
            background-color: rgba(255,255,255,0.8);
            border-radius: 15px;
            box-shadow: 0 10px 40px rgba(0,0,0,0.2);
            margin: 90px 20px 30px 20px;
            padding: 30px;
        }
        /* Wrapping element */
        /* Set some basic padding to keep content from hitting the edges */
        .body-content {
            padding-left: 15px;
            padding-right: 15px;
        }

        /* Override the default bootstrap behavior where horizontal description lists 
            will truncate terms that are too long to fit in the left column 
        */
        .dl-horizontal dt {
            white-space: normal;
        }

        /* Set widths on the form inputs since otherwise they're 100% wide */
        input[type="text"],
        input[type="password"],
        input[type="email"],
        input[type="tel"],
        input[type="select"] {
            max-width: 280px;
        }

        /* Responsive: Portrait tablets and up */
        @media screen and (min-width: 768px) {
            .jumbotron {
                margin-top: 20px;
            }
            .body-content {
                padding: 0;
            }

        }
    </style>
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css"/>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="https://cdn.datatables.net/1.13.8/css/dataTables.bootstrap5.min.css" />
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;500&display=swap" rel="stylesheet"/>
    <link href="Content/custom.css" rel="stylesheet" />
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

        <h1 class="text-center mb-4 text-blue fw-bold text-primary">Surveys</h1>
        <hr />
       <!-- Replace the filter panel section with this: -->
        <div class="container mt-4">
            <asp:Panel ID="pnlFilters" runat="server" CssClass="filter-panel">
                <div class="row g-3 align-items-center">
                    <div class="col-md-auto">
                        <label for="txtQuotationID">ID:</label>
                        <asp:TextBox ID="txtQuotationID" runat="server" CssClass="form-control" Width="100px" 
                            AutoPostBack="true" OnTextChanged="FilterQuotations" placeholder="Search ID"></asp:TextBox>
                    </div>

                    <div class="col-md-auto">
                        <label for="ddlSite">Site:</label>
                        <asp:DropDownList ID="ddlSite" runat="server" CssClass="form-select" Width="150px"
                            AutoPostBack="true" OnSelectedIndexChanged="FilterQuotations">
                            <asp:ListItem Text="All" Value=""></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-auto">
                        <label for="txtLocation">Location:</label>
                        <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control" Width="150px" 
                            AutoPostBack="true" OnTextChanged="FilterQuotations" Placeholder="City/Suburb/etc."></asp:TextBox>
                    </div>

                    <div class="col-md-auto">
                        <label for="ddlSurveyType">Type:</label>
                        <asp:DropDownList ID="ddlSurveyType" runat="server" CssClass="form-select" Width="150px"
                            AutoPostBack="true" OnSelectedIndexChanged="FilterQuotations">
                            <asp:ListItem Text="All" Value=""></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-auto">
                        <label for="ddlStatus">Status:</label>
                        <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select" Width="120px"
                            AutoPostBack="true" OnSelectedIndexChanged="FilterQuotations">
                            <asp:ListItem Text="All" Value=""></asp:ListItem>
                            <asp:ListItem Text="Pending" Value="Pending"></asp:ListItem>
                            <asp:ListItem Text="Completed" Value="Completed"></asp:ListItem>
                            <asp:ListItem Text="In Progress" Value="In Progress"></asp:ListItem>
                            <asp:ListItem Text="Approved" Value="Approved"></asp:ListItem>
                            <asp:ListItem Text="Reviewed" Value="Reviewed"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-auto ms-auto d-flex gap-3 mt-3 mt-md-0">
                        <asp:Button ID="btnClearAll" runat="server" Text="Clear All" CssClass="btn btn-outline-secondary px-4" 
                            OnClick="ClearAllFilters" />
                    </div>
                </div>
            </asp:Panel>
        </div>

        <asp:Label ID="lblNoResults" runat="server" CssClass="text-center text-bold text-muted mt-3 d-block" Visible="false"></asp:Label>
        <asp:Panel runat="server">
            
            <div class="container mt-5">
                <div class="table-responsive">

                    <asp:GridView 
                        ID="ShowQuotations"
                        runat="server"
                        AutoGenerateColumns="False"
                        CssClass="table table-striped table-hover table-bordered align-middle"
                        GridLines="None"
                        ShowHeader="true"
                        EnableViewState="false"
                        ClientIDMode="Static"
                        UseAccessibleHeader="true">



                        <Columns>
                        
                            <asp:BoundField HeaderText="ID" DataField="quotation_id" ReadOnly="True" />
                        
                            <asp:BoundField HeaderText="Site" DataField="name" />
                        
                            <asp:TemplateField HeaderText="Location">
                                <ItemTemplate>
                                    <%# Eval("streetNumber") + " " + Eval("streetName") + "<br/> " +Eval("Suburb")+ "<br/>"+ Eval("city") + "<br/>"+Eval("province") + "<br/> " + Eval("postalCode") %>
                                </ItemTemplate>
                            </asp:TemplateField>
                        
                            <asp:BoundField HeaderText="Survey Type" DataField="typename" />
                        
                            <asp:TemplateField HeaderText="Estimated Start Date">
                                <ItemTemplate>
                                    <%# !string.IsNullOrEmpty(Eval("estimated_start_date").ToString()) ? Eval("estimated_start_date") : "Not Set" %>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Estimated End Date">
                                <ItemTemplate>
                                    <%# !string.IsNullOrEmpty(Eval("estimated_end_date").ToString()) ? Eval("estimated_end_date") : "Not Set" %>
                                </ItemTemplate>
                            </asp:TemplateField>

                        
                            <asp:BoundField HeaderText="Total Amount" DataField="total_amount"  />
                        
                            <asp:BoundField HeaderText="Status" DataField="progress_status" />
                        
                        
                        </Columns>
                    </asp:GridView>

                </div>
            </div>

        </asp:Panel>
            
        </div>
    </form>
    <script type="text/javascript">
        $(document).ready(function () {
            $('#ShowQuotations').DataTable({
                pageLength: 10,
                lengthMenu: [5, 10, 25, 50],
                ordering: true,
                searching: true,
                responsive: true,
                language: {
                    search: "Search quotations:",
                    lengthMenu: "Show _MENU_ entries per page"
                }
            });
        });

    </script>

</body>
</html>
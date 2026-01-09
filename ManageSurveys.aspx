<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageSurveys.aspx.cs" Inherits="MES_M4.ManageSurveys" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Manage Surveys - Survey Management System</title>
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
    
    <style>
        .card {
            background-color: rgba(255,255,255,0.8);
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,0.3);
            margin:120px 20px 50px 20px;

        }
        .btn {
            border-radius: 8px;
            font-weight: 600;
        }
        .datepicker {
            width: 150px;
        }
        .surveyor-actions {
            margin-top: 5px;
        }
        .table-responsive {
            overflow-x: auto;
            -webkit-overflow-scrolling: touch;
            width: 100%;  
        }
                /* Force Status column width */
        .grid-status-col {
            min-width: 180px;
            max-width: 180px;
            width: 180px;
        }

        /* Force Assigned Surveyors column width */
        .grid-surveyors-col {
            min-width: 300px;
            max-width: 300px;
            width: 300px;
        }

        /* Make dropdowns and buttons fill the column */
        .grid-status-col select,
        .grid-surveyors-col select {
            width: 100% !important;
        }

        .grid-surveyors-col .btn {
            margin-top: 3px;
        }

    </style>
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

    <form runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

        <div class="container">
            <div class="card p-4">
                <div class="text-center mb-4">
                    <h3 class="text-primary"><b>Manage Surveys</b></h3>
                </div>
                <div class="card-body">
                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>

                            <!-- Search -->
                            <div class="mb-3">
                                <label class="form-label fw-bold text-black">Search by Customer Name:</label>
                                <asp:TextBox ID="txtCustomerSearch" runat="server" CssClass="form-control w-50"
                                    AutoPostBack="true" OnTextChanged="txtCustomerSearch_TextChanged"
                                    placeholder="Type customer name..."></asp:TextBox>
                            </div>

                            <!-- GridView -->
                            <div class="table-responsive">
                                <asp:GridView ID="GridViewSurveys" runat="server" AutoGenerateColumns="False"
                                    CssClass="table table-striped" OnRowDataBound="GridViewSurveys_RowDataBound"
                                    OnRowEditing="GridViewSurveys_RowEditing" OnRowCancelingEdit="GridViewSurveys_RowCancelingEdit"
                                    OnRowUpdating="GridViewSurveys_RowUpdating" DataKeyNames="quotation_id">

                                    <Columns>
                                
                                        <asp:CommandField ShowEditButton="True" />
                                        <asp:BoundField DataField="quotation_id" HeaderText="Quotation ID" ReadOnly="True" />

                                        <asp:TemplateField HeaderText="Customer Name" ItemStyle-Width="180px">
                                        
                                            <HeaderStyle CssClass="grid-status-col" />
                                            <ItemStyle CssClass="grid-status-col" />
                                            <ItemTemplate>
                                                <%# Eval("CustomerName") %>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:BoundField DataField="initiation_date" HeaderText="Initiation Date" ReadOnly="True"
                                            DataFormatString="{0:yyyy-MM-dd}" />

                                        <asp:TemplateField HeaderText="Estimated Start Date" >
                                            <HeaderStyle CssClass="grid-status-col" />
                                            <ItemStyle CssClass="grid-status-col" />
                                            <ItemTemplate>
                                                <asp:Label ID="lblStart" runat="server" Text='<%# Bind("estimated_start_date","{0:yyyy-MM-dd}") %>' 
                                                    Visible='<%# Container.DataItemIndex != GridViewSurveys.EditIndex %>'></asp:Label>
                                                <asp:TextBox ID="txtStart" runat="server" CssClass="form-control datepicker" 
                                                    Text='<%# Bind("estimated_start_date","{0:yyyy-MM-dd}") %>'
                                                    Visible='<%# Container.DataItemIndex == GridViewSurveys.EditIndex %>'></asp:TextBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:TemplateField HeaderText="Estimated End Date" >
                                            <HeaderStyle CssClass="grid-status-col" />
                                            <ItemStyle CssClass="grid-status-col" />
                                            <ItemTemplate>
                                                <asp:Label ID="lblEnd" runat="server" Text='<%# Bind("estimated_end_date","{0:yyyy-MM-dd}") %>' 
                                                    Visible='<%# Container.DataItemIndex != GridViewSurveys.EditIndex %>'></asp:Label>
                                                <asp:TextBox ID="txtEnd" runat="server" CssClass="form-control datepicker"
                                                    Text='<%# Bind("estimated_end_date","{0:yyyy-MM-dd}") %>'
                                                    Visible='<%# Container.DataItemIndex == GridViewSurveys.EditIndex %>'></asp:TextBox>
                                            </ItemTemplate>
                                        </asp:TemplateField>

                                        <asp:BoundField DataField="total_amount" HeaderText="Total Amount" DataFormatString="R {0:N2}" HtmlEncode="false" />

                                        <asp:TemplateField HeaderText="Progress Status">
                                            <HeaderStyle CssClass="grid-status-col" />
                                            <ItemStyle CssClass="grid-status-col" />
                                            <ItemTemplate>
                                                <asp:Label ID="lblStatus" runat="server" Text='<%# Eval("progress_status") %>'
                                                    Visible='<%# Container.DataItemIndex != GridViewSurveys.EditIndex %>'></asp:Label>

                                                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-select w-75"
                                                    SelectedValue='<%# Bind("progress_status") %>'
                                                    Visible='<%# Container.DataItemIndex == GridViewSurveys.EditIndex %>'>
                                                    <asp:ListItem Text="Pending" Value="Pending" />
                                                    <asp:ListItem Text="Reviewed" Value="Reviewed" />
                                                    <asp:ListItem Text="Approved" Value="Approved" />
                                                    <asp:ListItem Text="In Progress" Value="In Progress" />
                                                    <asp:ListItem Text="Completed" Value="Completed" />
                                                </asp:DropDownList>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                        <asp:TemplateField HeaderText="Assigned Surveyors">
                                            <HeaderStyle CssClass="grid-surveyors-col" />
                                            <ItemStyle CssClass="grid-surveyors-col" />

                                            <ItemTemplate>
                                                <div class="d-flex flex-column gap-1">
                                                    <!-- Repeater for assigned surveyors -->
                                                    <asp:Repeater ID="rptAssignedSurveyors" runat="server">
                                                        <ItemTemplate>
                                                            <div class="d-flex justify-content-between align-items-center">
                                                                <span><%# Eval("StaffName") %></span>
                                                                <asp:Button ID="btnRemoveExisting" runat="server" Text="Remove"
                                                                    CssClass="btn btn-sm btn-danger"
                                                                    CommandArgument='<%# Eval("assigned_surveyor_id") %>'
                                                                    OnClick="btnRemoveExisting_Click"
                                                                    Visible="false" /> <!-- visibility controlled in RowDataBound -->
                                                            </div>
                                                        </ItemTemplate>
                                                    </asp:Repeater>

                                                    <!-- Add surveyor controls -->
                                                    <div class="d-flex gap-2 mt-2" Visible="false" runat="server" ID="addSurveyorPanel">
                                                        <asp:DropDownList ID="ddlSurveyors" runat="server" CssClass="form-select w-50"></asp:DropDownList>
                                                        <asp:Button ID="btnAddSurveyor" runat="server" Text="Add" CssClass="btn btn-sm btn-primary"
                                                            CommandArgument='<%# Eval("quotation_id") %>' OnClick="btnAddSurveyor_Click" />
                                                    </div>
                                                </div>
                                            </ItemTemplate>
                                        </asp:TemplateField>


                                    </Columns>
                                </asp:GridView>
                            </div>
                            <div class="mt-4 text-center">
                                <asp:Button ID="btnBack" runat="server" Text="Back to Menu" CssClass="btn btn-secondary" OnClick="btnBack_Click" />
                            </div>
                        </ContentTemplate>
                    </asp:UpdatePanel>
                </div>
            </div>
        </div>
    </form>
</body>
</html>

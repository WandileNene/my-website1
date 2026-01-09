<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SurveyProgress.aspx.cs" Inherits="MES_M4.SurveyProgress" %>
<!DOCTYPE html>

<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Survey Progress - Survey Management System</title>

    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

    <style>
        .status-line {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin: 40px auto;
            width: 100%;
            max-width: 700px;
            position: relative;
        }

        .status-line::before {
            content: '';
            position: absolute;
            top: 50%;
            left: 10%;
            right: 10%;
            height: 5px;
            background-color: #ccc;
            z-index: 0;
        }

        .status-step {
            position: relative;
            z-index: 1;
            text-align: center;
        }

        .status-circle {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            display: inline-block;
            background-color: #ccc;
            line-height: 30px;
            color: white;
            font-weight: bold;
        }

        .status-active {
            background-color: #003366;
        }

        .status-label {
            margin-top: 5px;
            font-size: 13px;
            font-weight: bold;
            color: #003366;
        }
        
        /* Make GridView solid white */
        .solid-table {
            background-color: white !important;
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
        <div class="row">
            <section class="col-md-1"></section>
            <section class="col-md-10 mission-section" style="padding:10px 30px 10px 30px">
                <div class="container mt-5">
                    <div class="card-header text-black text-center" style="margin-top:100px;">
                        <h4><b>Survey Progress</b></h4>
                    </div>

                    <div class="card-body" style="background-image: url('Images/survey_bg.jpg'); background-size: cover; background-position: center;">
                        <div class="mb-3">
                            <label class="form-label fw-bold text-black">Search By Quotation:</label>
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control w-50"
                                AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"
                                placeholder="Enter quotation ID"></asp:TextBox>
                            <hr />
                            <div style="width: 900px; overflow-x: auto;">
                                <asp:GridView ID="GridView1" runat="server"
                                    AutoGenerateColumns="False"
                                    DataKeyNames="quotation_id"
                                    DataSourceID="SqlDataSource1"
                                    OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
                                    CssClass="table text-center table-bordered table-hover solid-table"
                                    AutoPostBack="True">
                                    <Columns>
                                        <asp:CommandField ShowSelectButton="True" SelectText="View Progress" />
                                        <asp:BoundField DataField="quotation_id" HeaderText="Quotation ID" ReadOnly="True" />
                                        <asp:BoundField DataField="progress_status" HeaderText="Progress Status" />
                                        <asp:BoundField DataField="initiation_date" HeaderText="Initiation Date" />
                                    </Columns>
                                </asp:GridView>
                            </div>
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                                ConnectionString="<%$ ConnectionStrings:connString %>"
                                SelectCommand="SELECT quotation_id, progress_status, initiation_date FROM Quotation WHERE 1=0">
                            </asp:SqlDataSource>
                        </div>

                        <!-- Status line -->
                        <div id="statusSection" runat="server" visible="false" class="text-center">
                            <h5 class="text-blue mb-4">Current Status</h5>
                            <div class="status-line">
                                <div class="status-step">
                                    <div id="stepPending" runat="server" class="status-circle">1</div>
                                    <div class="status-label">Pending</div>
                                </div>
                                <div class="status-step">
                                    <div id="stepReviewed" runat="server" class="status-circle">2</div>
                                    <div class="status-label">Reviewed</div>
                                </div>
                                <div class="status-step">
                                    <div id="stepApproved" runat="server" class="status-circle">3</div>
                                    <div class="status-label">Approved</div>
                                </div>
                                <div class="status-step">
                                    <div id="stepInProgress" runat="server" class="status-circle">4</div>
                                    <div class="status-label">In Progress</div>
                                </div>
                                <div class="status-step">
                                    <div id="stepCompleted" runat="server" class="status-circle">5</div>
                                    <div class="status-label">Completed</div>
                                </div>
                            </div>
                            
                            <br />
                            <br />
                            <!-- Buttons -->
                            <div class="mt-4 text-center">
                                <asp:Button ID="backBtn" runat="server" class="btn btn-danger px-4" Text="Close status" OnClick="backBtn_Click" Width="146px" />
                            </div>
                        </div>
                        
                    </div>
                </div>
            </section>
            <section class="col-md-1"></section>
        </div>
    </form>
</body>
</html>
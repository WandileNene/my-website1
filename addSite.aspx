<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="addSite.aspx.cs" Inherits="MES_M4.addSite" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <title>Add Site - Mndeni Engineering Surveyors Inc.</title>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />

    <!-- Bootstrap CSS (Optional if you use it) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <!-- SweetAlert2 -->
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

    <style>
        body { 
            margin:0;
            padding:0; 
            font-family: Arial,sans-serif;
        }
        .form-wrapper {

            max-width:1000px;
            width:95%; 
            margin:30px auto;
            padding:25px;
            background:rgba(255,255,255,0.6); 
            border-radius:10px;
            border:1px solid #ddd;
            box-sizing:border-box;
        }
        .two-col-container {
            
            display:flex; 
            gap:20px; 
            flex-wrap:nowrap;
        }
        .left-col, .right-col { 
            flex:1 1 0;
            min-width:250px;
            box-sizing:border-box;
        }
        .form-section { 
            padding:12px;
            margin-bottom:12px; 
            background:rgba(255,255,255,0.5); 
            border-radius:8px; 
            border:1px solid #ccc;
        }
        .form-row { 
            display:flex;
            align-items:center;
            margin-bottom:10px;
        }
        .form-row label { 
            flex:0 0 140px;
            margin-right:10px; 
            text-align:left;
            color:#000; 
            font-weight:bold;
        }
        .form-row .form-control, .form-row select, .form-row textarea { 
            flex:1;
            padding:6px 8px; 
            border-radius:5px; 
            border:1px solid #ccc; 
            font-size:14px;
            height:35px; 
            box-sizing:border-box;
        }
        .form-row textarea { 
            height:70px;
        }
        h2 { 
            color:#000; 
            font-weight:bold;
            font-size:22px; 
            margin-bottom:12px;
            text-align:center; 
        }
        h3 {
            color:#000;
            font-weight:bold;
            font-size:18px; 
            margin-bottom:10px; 
            text-align:center;
        }
        .buttons-container, .form-section.text-center { 
            text-align:center;
            margin-top:20px;
        }
        .chk-survey-types { 
            display:flex; 
            flex-direction:column;
            margin-left:140px;
        }
        .chk-survey-types label { 
            margin-bottom:4px; 
            color:#000;
            font-weight:bold; 
        }
        .btn { 
            padding:8px 16px; 
            font-size:14px; 
        }
        .input-error { 
            border:2px solid red !important; 
            background-color:#ffe6e6; 
        }
        .errorMsg, .error-label { 
            color:red;
            font-size:12px;
            font-weight:bold; 
            margin-left:140px;
            margin-bottom:5px;
            display:block; 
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

    <form id="form1" runat="server">
        <div class="card p-4">
            <div class="text-center mb-4">
                <h3 class="text-primary"><b>Add Site Details</b></h3>
            </div>
            <div class="two-col-container">

                <!-- LEFT COLUMN -->
                <div class="left-col">
                    <div class="form-section">
                        <h3>Site Details</h3>

                        <div class="form-row">
                            <label for="txtSiteOwner">Site Owner *</label>
                            <asp:TextBox ID="txtSiteOwner" runat="server" CssClass="form-control" />
                            <asp:Label ID="errSiteOwner" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="txtSiteName">Site Name *</label>
                            <asp:TextBox ID="txtSiteName" runat="server" CssClass="form-control" />
                            <asp:Label ID="errSiteName" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="txtVisualDescription">Visual Description</label>
                            <asp:TextBox ID="txtVisualDescription" runat="server" TextMode="MultiLine" CssClass="form-control" />
                            <asp:Label ID="errVisualDescription" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="txtDistanceToSite">Distance to Site (km)</label>
                            <asp:TextBox ID="txtDistanceToSite" runat="server" CssClass="form-control" />
                        </div>

                        <div class="form-row">
                            <label for="txtInfrastructureDetails">Infrastructure Details</label>
                            <asp:TextBox ID="txtInfrastructureDetails" runat="server" TextMode="MultiLine" CssClass="form-control" />
                            <asp:Label ID="errInfrastructureDetails" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="ddlTerrainType">Terrain Type</label>
                            <asp:DropDownList ID="ddlTerrainType" runat="server" CssClass="form-control">
                                <asp:ListItem Text="--Select Terrain--" Value="" />
                                <asp:ListItem Text="Flat Land" Value="Flat" />
                                <asp:ListItem Text="Mountainous" Value="Mountainous" />
                                <asp:ListItem Text="Forest Area" Value="Forest" />
                                <asp:ListItem Text="Urban/Residential" Value="Urban" />
                                <asp:ListItem Text="River/Marsh" Value="Water" />
                                <asp:ListItem Text="Farmland" Value="Farmland" />
                                <asp:ListItem Text="Bridge/Dam" Value="Bridge" />
                                <asp:ListItem Text="Road and Paths" Value="Road and Path" />
                                <asp:ListItem Text="Rocky" Value="Rockey" />
                                <asp:ListItem Text="Steep land" Value="Steep" />
                            </asp:DropDownList>
                        </div>

                        <h3>Select Survey Types *</h3>
                        <asp:CheckBoxList ID="chkSurveyTypes" runat="server" CssClass="chk-survey-types">
                            <asp:ListItem Text="Topographical Survey" Value="1" />
                            <asp:ListItem Text="Land and Construction Survey" Value="2" />
                            <asp:ListItem Text="Mine Survey" Value="3" />
                            <asp:ListItem Text="GIS Survey" Value="4" />
                            <asp:ListItem Text="Power Line Survey" Value="5" />
                        </asp:CheckBoxList>
                        <asp:Label ID="errSurveyTypes" runat="server" CssClass="error-label"></asp:Label>
                    </div>
                </div>

                <!-- RIGHT COLUMN -->
                <div class="right-col">
                    <div class="form-section">
                        <h3>Physical Address</h3>

                        <div class="form-row">
                            <label for="txtStreetNumber">Street Number *</label>
                            <asp:TextBox ID="txtStreetNumber" runat="server" CssClass="form-control" />
                            <asp:Label ID="errStreetNumber" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="txtStreetName">Street Name *</label>
                            <asp:TextBox ID="txtStreetName" runat="server" CssClass="form-control" />
                            <asp:Label ID="errStreetName" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="txtSuburb">Suburb *</label>
                            <asp:TextBox ID="txtSuburb" runat="server" CssClass="form-control" />
                            <asp:Label ID="errSuburb" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="txtCity">City *</label>
                            <asp:TextBox ID="txtCity" runat="server" CssClass="form-control" />
                            <asp:Label ID="errCity" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="ddlProvince">Province *</label>
                            <asp:DropDownList ID="ddlProvince" runat="server" CssClass="form-control">
                                <asp:ListItem Text="-- Select Province --" Value="" />
                                <asp:ListItem Text="Eastern Cape" Value="Eastern Cape" />
                                <asp:ListItem Text="Free State" Value="Free State" />
                                <asp:ListItem Text="Gauteng" Value="Gauteng" />
                                <asp:ListItem Text="KwaZulu-Natal" Value="KwaZulu-Natal" />
                                <asp:ListItem Text="Limpopo" Value="Limpopo" />
                                <asp:ListItem Text="Mpumalanga" Value="Mpumalanga" />
                                <asp:ListItem Text="Northern Cape" Value="Northern Cape" />
                                <asp:ListItem Text="North West" Value="North West" />
                                <asp:ListItem Text="Western Cape" Value="Western Cape" />
                            </asp:DropDownList>
                            <asp:Label ID="errProvince" runat="server" CssClass="error-label"></asp:Label>
                        </div>

                        <div class="form-row">
                            <label for="txtPostalCode">Postal Code *</label>
                            <asp:TextBox ID="txtPostalCode" runat="server" CssClass="form-control" />
                            <asp:Label ID="errPostalCode" runat="server" CssClass="error-label"></asp:Label>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Buttons -->
            <div class="buttons-container">
                <asp:Label ID="lblMessage" runat="server" CssClass="d-block mb-3" ForeColor="Red"></asp:Label>
                <asp:Button ID="btnSubmit" runat="server" Text="Submit Request" CssClass="btn btn-primary" OnClick="btnSubmit_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-primary" OnClick="btnCancel_Click"  />
            </div>
        </div>
    </form>
</body>
</html>

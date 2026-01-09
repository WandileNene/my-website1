<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="RequestSurvey.aspx.cs" Inherits="MES_M4.RequestSurvey" %>

<!DOCTYPE html>
<html  lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <title>Request a Survey</title>
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <style>
        
        .card {

            background-color: rgba(255,255,255,0.8);
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,0.3);
            margin:120px 50px 0px 50px;
        }
        .section {
            background:rgba(255,255,255,0.8);
            padding: 20px;
            border-radius: 15px;
            margin-bottom: 20px;
            width: 95%;
            margin-left: auto;
            margin-right: auto;
        }
        .grid-container {
            overflow-x: auto; /* Enable horizontal scrolling only for grid containers */
            width: 100%;
        }
        .grid {
            width: 100%;
            border-collapse: collapse;
            min-width: 1000px; /* This ensures the grid has a minimum width */
        }
        .grid th, .grid td {
            padding: 8px;
            border: 1px solid #ccc;
            color: #000;
            background: #fff;
            white-space: nowrap;
        }
        .btn {
            padding: 8px 16px;
            border: none;
            border-radius: 8px;
            background-color: blue;
            color: white;
            cursor: pointer;
        }
        .btn:hover {
            background-color: darkblue;
        }
        .title {
            font-size: 20px;
            font-weight: bold;
            margin-bottom: 10px;
        }
        /* Ensure other form elements don't cause horizontal scrolling */
        input[type="text"] {
            max-width: 100%;
            box-sizing: border-box;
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
            <h3 class="text-primary"><b>Requesting a survey</b></h3>
        </div>
        <div class="section">
            <div class="title">New Quotation</div>

            <asp:Label Text="Expected Minimum Amount based on Equipment:" runat="server" />
            <asp:TextBox ID="txtExpectedMinimumAmount" runat="server" /><br /><br />

             <asp:Label Text="EstimatedStartDate:" runat="server" />
             <asp:TextBox ID="txtEstimatedStartDate" runat="server" /><br /><br />

            <asp:Label Text="EstimatedEndDate:" runat="server" />
            <asp:TextBox ID="txtEstimatedEndDate" runat="server" /><br /><br />

           <div class="grid-container"> <!-- Added container for horizontal scrolling -->
           <asp:GridView ID="gvCurrentQuotation" runat="server" AutoGenerateColumns="False" 
        CssClass="grid" DataKeyNames="site_id"
        AutoGenerateSelectButton="True" 
        OnSelectedIndexChanged="gvCurrentQuotation_SelectedIndexChanged"
        OnRowDataBound="gvCurrentQuotation_RowDataBound">
                <Columns>
                    <asp:BoundField DataField="site_id" HeaderText="Site ID" />
                     <asp:BoundField DataField="name" HeaderText="Site Name" />
                     <asp:BoundField DataField="VisualDescription" HeaderText="Description" />
                     <asp:BoundField DataField="DistanceToSite" HeaderText="Distance" />
                     <asp:BoundField DataField="infrastructureDetails" HeaderText ="infrastuctureDetails" />
                     <asp:BoundField DataField="terrainType" HeaderText="terrainType" />
                     <asp:BoundField DataField="streetNumber" HeaderText="streetNumber" />
                     <asp:BoundField DataField="streetName" HeaderText="streetName" />
                     <asp:BoundField DataField="Suburb" HeaderText="Suburb" />
                     <asp:BoundField DataField="city" HeaderText="city" />
                     <asp:BoundField DataField="province" HeaderText="province" />
                     <asp:BoundField DataField="postalCode" HeaderText="postalCode" />
                     <asp:BoundField DataField="quotation_id" HeaderText="quotation_id" />
                     <asp:BoundField DataField="Site_Owner_Name" HeaderText="Site_Owner_Name" />
                </Columns>
                <SelectedRowStyle BackColor="LightCyan" />
            </asp:GridView>
            </div>
            <br />
            <asp:Button ID="btnEditSite" runat="server" Text="Edit Site" CssClass="btn" OnClick="btnEditSite_Click" />
            <asp:Button ID="BtnClear" runat="server" Text="Clear Selected Sites" CssClass="btn" OnClick="btnClearSelection_Click" />
             <asp:Button ID="saveButton" runat="server" Text="Save quotation" CssClass="btn" OnClick="saveButton_Click" />
           <asp:Label ID="lblMessage" runat="server" ForeColor="Red" CssClass="mb-3 d-block"></asp:Label><br />
          
           </div>

        <div class="section">
            <div class="title">Summary</div>

            <asp:Label Text="Search Site by Name:" runat="server" />
            <asp:TextBox ID="txtSearchSite" runat="server" />
            <asp:Button ID="btnSearch" runat="server" Text="Search" CssClass="btn" OnClick="btnSearch_Click" /><br /><br />

            <asp:Label Text="Customer:" runat="server" />
            <asp:TextBox ID="txtCustomer" runat="server" ReadOnly="true" /><br /><br />

            <div class="grid-container"> <!-- Added container for horizontal scrolling -->
            <asp:GridView ID="gvSites" runat="server" AutoGenerateColumns="False" CssClass="grid"
                          OnSelectedIndexChanged="gvSites_SelectedIndexChanged">
                <Columns>
                    <asp:CommandField ShowSelectButton="True" SelectText="Select" />
                    <asp:BoundField DataField="site_id" HeaderText="Site ID" />
                    <asp:BoundField DataField="name" HeaderText="Site Name" />
                    <asp:BoundField DataField="VisualDescription" HeaderText="Description" />
                    <asp:BoundField DataField="DistanceToSite" HeaderText="Distance" />
                    <asp:BoundField DataField="infrastructureDetails" HeaderText ="infrastuctureDetails" />
                    <asp:BoundField DataField="terrainType" HeaderText="terrainType" />
                    <asp:BoundField DataField="streetNumber" HeaderText="streetNumber" />
                    <asp:BoundField DataField="streetName" HeaderText="streetName" />
                    <asp:BoundField DataField="Suburb" HeaderText="Suburb" />
                    <asp:BoundField DataField="city" HeaderText="city" />
                    <asp:BoundField DataField="province" HeaderText="province" />
                    <asp:BoundField DataField="postalCode" HeaderText="postalCode" />
                    <asp:BoundField DataField="quotation_id" HeaderText="quotation_id" />
                    <asp:BoundField DataField="Site_Owner_Name" HeaderText="Site_Owner_Name" />
                </Columns>
            </asp:GridView>
            </div>
              <asp:Label ID="lblNoSites" runat="server" ForeColor="Red" CssClass="mb-3 d-block"></asp:Label><br />
            <br />
           <asp:Button ID="btnAddNewSite" runat="server" Text="Add New Site" CssClass="btn text-center" OnClick="btnAddNewSite_Click" />
           
        </div></div>
    </form>
</body>
</html>
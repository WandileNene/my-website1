<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManagePayments.aspx.cs" Inherits="MES_M4.ManagePayments" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <title>Manage Payments - Mndeni Engineering Surveyors Inc.</title>

    <!-- Bootstrap (optional for styling) -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />

    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        .card {
            background-color: rgba(255,255,255,0.8);
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,0.3);
            margin:120px 50px 0px 50px;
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
                    <h3 class="text-primary"><b>View Customer Payments</b></h3>
                </div>

        <div class="mb-3">
            <label class="form-label fw-bold text-black d-block"> Search by Payment ID:</label>

            <div class="d-flex justify-content-start mt-2 gap-5">
                <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control w-50" placeholder="Search by Payment ID..."></asp:TextBox>
                <asp:Button ID="btnSearch" runat="server" CssClass="btn btn-primary" Text="Search" OnClick="btnSearch_Click" />
            </div>


            <hr />
        </div>

        <div style="overflow-x: auto;">
            <asp:GridView ID="gvPayments" runat="server" AutoGenerateColumns="False" CssClass="table table-striped table-bordered">
                <Columns>
                    <asp:BoundField DataField="payment_id" HeaderText="Payment ID" />
                    <asp:BoundField DataField="amountPaid" HeaderText="Amount" DataFormatString="{0:C}" />
                    <asp:BoundField DataField="paymentDate" HeaderText="Date Paid" DataFormatString="{0:yyyy-MM-dd}" />
                    <asp:BoundField DataField="paymentMethod" HeaderText="Payment Method" />
                    <asp:BoundField DataField="quotation_id" HeaderText="Quotation ID" />
                </Columns>
            </asp:GridView>
        </div>
        
    </div>
    </form>

</body>
</html>


<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddPayment.aspx.cs" Inherits="MES_M4.AddPayment" %>

<!DOCTYPE html>

<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Payment - Mnendi Engineering Surveyors Inc.</title>

    <asp:PlaceHolder runat="server">
        <%: Scripts.Render("~/bundles/modernizr") %>
    </asp:PlaceHolder>
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

<script src="https://js.yoco.com/sdk/v1/yoco-sdk-web.js"></script>
<script>
    const yoco = new YocoSDK({
        publicKey: 'pk_live_73fba6faAlPr3AL4aa34' // replace with your Yoco public key
    });

    function payWithYoco() {
        var amount = document.getElementById('<%= txtAmount.ClientID %>').value;
        if (!amount || amount <= 0) {
            alert('Enter a valid amount');
            return;
        }

        yoco.showPopup({
            amountInCents: parseInt(amount * 100),
            currency: 'ZAR'
        }, function (result) {
            if (result.error) {
                alert(result.error.message);
            } else {
                // Send token + amount to server
                __doPostBack('yocoPayment', result.id + '|' + amount);
            }
        });
    }
    function confirmPaymentClick() {
        const method = document.getElementById('paymentMethod').value;

        if (method === "Card") {
            payWithYoco(); // Trigger Yoco popup
            return false;  // Stop form submission
        }
        return true; // Allow server postback for EFT/Deposit
    }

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
        <div class="container">
    <div class="card p-4">
        <div class="container mt-5">

            <div class="text-center mb-4">
                <h3 class="text-primary"><b>Add Payment</b></h3>
            </div>

            <!-- Payment Method -->
            <div class="mb-3">
                <label class="form-label">Payment Method</label>
                <select id="paymentMethod" runat="server" class="form-select">
                    <option selected disabled>Select method</option>
                    <option value="Deposit">Deposit</option>
                    <option value="Cash">Cash</option>
                    <option value="Card">Credit/Debit Card</option>
                    <option value="EFT">EFT/Bank Transfer</option>
                </select>

            </div>

            <!-- Amount -->
            <div class="mb-3">
                <label class="form-label">Amount</label>
                <input type="number" id="txtAmount" runat="server" class="form-control" placeholder="Enter amount to pay" />
            </div>

            <div class="text-end">
                <asp:Button ID="btnConfirmPayment" runat="server" CssClass="btn btn-primary px-4"
               Text="Confirm Payment" OnClientClick="return confirmPaymentClick();" OnClick="btnConfirmPayment_Click" />
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" />
            </div>

        </div>
    </div>
</div>
    </form>
</body>
</html>


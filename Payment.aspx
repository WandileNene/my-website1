<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Payment.aspx.cs" Inherits="MES_M4.Payment" %>
<!DOCTYPE html>

<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Payment - Mndeni Engineering Surveyors Inc.</title>

    <asp:PlaceHolder runat="server">
        <%: Scripts.Render("~/bundles/modernizr") %>
    </asp:PlaceHolder>

    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.css">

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
        <div class="container">
            <div class="card p-4">
                <div class="container mt-5">

                    <div class="text-center mb-4">
                        <h3 class="text-primary"><b>My Payments</b></h3>
                    </div>

                    
                        <!-- Search box -->
                        <div class="mb-3">
                            <label class="form-label fw-bold text-white">Search By Quotation:</label>
                            <br />
                            <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control w-50"
                                AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"
                                placeholder="Enter quotation ID"></asp:TextBox>

                            <hr />
                            <div style="width: 900px; overflow-x: auto;">

                                <!-- THE MAIN GRID WITH PAYMENTS OF LOGGED-IN CUSTOMER -->
                                <asp:GridView ID="GridView1" runat="server" 
                                    AutoGenerateColumns="False" 
                                    DataKeyNames="quotation_id" 
                                    DataSourceID="SqlDataSourcePayments"
                                    OnSelectedIndexChanged="GridView1_SelectedIndexChanged"
                                    CssClass="table"
                                    HeaderStyle-CssClass="thead-dark">

                                    <Columns>
                                        <asp:CommandField ShowSelectButton="True" SelectText="View Details" />
                                        <asp:BoundField DataField="quotation_id" HeaderText="Quotation ID" ReadOnly="True" />
                                        <asp:BoundField DataField="progress_status" HeaderText="Progress Status" />
                                        <asp:BoundField DataField="initiation_date" HeaderText="Initiation Date" />
                                        <asp:BoundField DataField="estimated_start_date" HeaderText="Estimated Start Date" />
                                        <asp:BoundField DataField="estimated_end_date" HeaderText="Estimated End Date" />
                                        <asp:BoundField DataField="customer_id" HeaderText="Customer ID" />
                                        <asp:BoundField DataField="paymentDate" HeaderText="Last Payment Date" />
                                        <asp:BoundField DataField="totalPaid" HeaderText="Total Amount Paid" />
                                        <asp:BoundField DataField="total_amount" HeaderText="Total Amount" />
                                    </Columns>
                                </asp:GridView>
                            </div>

                            <!-- SQL: LOAD PAYMENTS FOR LOGGED-IN USER -->
                            <asp:SqlDataSource ID="SqlDataSourcePayments" runat="server"
                                ConnectionString="<%$ ConnectionStrings:connString %>"
                                SelectCommand="
                                    SELECT 
                                        q.quotation_id, 
                                        q.progress_status, 
                                        q.initiation_date,
                                        q.estimated_start_date, 
                                        q.estimated_end_date, 
                                        q.customer_id, 
                                        q.total_amount,

                                        -- TOTAL PAID (ALL PAYMENTS FOR THIS QUOTATION)
                                        (SELECT ISNULL(SUM(amountPaid), 0) 
                                         FROM Payment 
                                         WHERE quotation_id = q.quotation_id) AS totalPaid,

                                        -- LAST PAYMENT DATE (OPTIONAL)
                                        (SELECT TOP 1 paymentDate FROM Payment 
                                         WHERE quotation_id = q.quotation_id 
                                         ORDER BY payment_id DESC) AS paymentDate

                                    FROM Quotation q
                                    WHERE q.customer_id = @customerId
                                      AND (q.quotation_id LIKE '%' + @search + '%')

                                ">

                                <SelectParameters>
                                    <asp:SessionParameter Name="customerId" SessionField="CustomerID" />
                                    <asp:ControlParameter Name="search" ControlID="txtSearch" PropertyName="Text" />
                                </SelectParameters>

                            </asp:SqlDataSource>

                            <hr />
                            <br />
                        </div>

                        <!-- Payment details section - Initially hidden -->
                        <div id="paymentDetailsSection" runat="server" visible="false" class="mission-section p-4 rounded text-center mt-4" style="width: 320px; margin: 0 auto; background-color: #f8f9fa; border: 1px solid #dee2e6;">
                            <h5 class="text-primary mb-3">Payment Details</h5>
                            
                            <label class="form-label fw-bold">Amount Due:</label>
                            <asp:TextBox ID="txtAmountDue" runat="server" CssClass="form-control" ReadOnly="True" />

                            <label class="form-label fw-bold mt-2">Amount Paid:</label>
                            <asp:TextBox ID="txtAmountPaid" runat="server" CssClass="form-control" ReadOnly="True" />

                            <label class="form-label fw-bold mt-2">Payment Date:</label>
                            <asp:TextBox ID="txtPaymentDate" runat="server" CssClass="form-control" ReadOnly="True" />

                            <label class="form-label fw-bold mt-2">Total Amount:</label>
                            <asp:TextBox ID="txtTotalAmount" runat="server" CssClass="form-control" ReadOnly="True" />

                            <!-- Buttons -->
                            <div class="mt-4">
                                <asp:Button ID="btnAddPayment" runat="server" Text="Add Payment" CssClass="btn btn-primary px-4 me-3"
                                    OnClick="btnAddPayment_Click" />

                                <asp:Button ID="btnBack" runat="server" Text="BACK" CssClass="btn btn-danger px-4" 
                                    OnClick="btnBack_Click" />
                            </div>
                        </div>

                        <!-- Original buttons - Only visible when no quotation is selected -->
                        <div id="originalButtons" runat="server" class="mt-4 text-center">
                            <a href="LoggedInViewer.aspx" class="btn btn-danger px-4">CANCEL</a>
                        </div>

                    </div>

            </div>
        </div>
    </form>
</body>
</html>
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerProfile.aspx.cs" Inherits="MES_M4.CustomerProfile" %>

<!DOCTYPE html>

<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title><%: Page.Title %> - My ASP.NET Application</title>

    <asp:PlaceHolder runat="server">
        <%: Scripts.Render("~/bundles/modernizr") %>
    </asp:PlaceHolder>
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="../Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>
    <style>
        

        form {
            
            padding: 20px;
            margin: 40px auto;
            width: 900px;
            border-radius: 10px;
            box-shadow: 0px 0px 10px #ccc;
        }
        
        table {
            width: 100%;
        }

        td {
            padding: 6px;
        }

        .label {
            font-weight: bold;
        }

        .error {
            color: red;
            font-size: 12px;
        }

        .btn {
            padding: 10px 25px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .save-btn {
            background-color: blue;
            color: white;
        }

        .cancel-btn {
            background-color: #cccccc;
        }

        .verify-btn {
            background-color: orange;
            color: white;
        }

        .confirm-btn {
            background-color: lightgreen;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server" class="mission-section">
        <h2 style="text-align:center;font-family: 'Poppins', sans-serif;color: #001f3f;">MNDENI ENGINEERING SURVEYORS INC.</h2>
        <p id="noteRequired" runat="server" style="color: red"><strong>NOTE: * means required</strong></p>
        <div class="row">
            <section class="col-md-6">
                <table>
                    <tr>
                        <td class="label">Title*</td>
                            <td>
                                <asp:DropDownList ID="ddlTitle" runat="server">
                                    <asp:ListItem Text="Select Title" Value="" />
                                    <asp:ListItem Text="Mr" Value="Mr" />
                                    <asp:ListItem Text="Ms" Value="Ms" />
                                    <asp:ListItem Text="Mrs" Value="Mrs" />
                                    <asp:ListItem Text="Dr" Value="Dr" />
                                    <asp:ListItem Text="Prof" Value="Prof" />
                                </asp:DropDownList>
                            </td>
                    </tr>

                    <tr>
                        <td class="label">First Name(s)*</td>
                        <td><asp:TextBox ID="txtFirstName"  runat="server" /></td>
                    </tr>

                    <tr>
                        <td class="label">Last Name*</td>
                        <td><asp:TextBox ID="txtLastName" runat="server" /></td>
                        
                    </tr>


                    <tr>
                        <td class="label">ID Number*</td>
                        <td><asp:TextBox ID="txtIDNumber" runat="server" /></td>

                    </tr>

                    <tr>
                        <td class="label">Citizenship*</td>
                        <td><asp:TextBox ID="txtCitizenship" runat="server" /></td>
                    </tr>

                    <tr>
                        <td class="label">Occupation*</td>
                        <td><asp:TextBox ID="txtOccupation" runat="server" /></td>
                        
                    </tr>

                    <tr>
                        <td class="label">Tel/Work Number*</td>
                        <td><asp:TextBox ID="txtTel" runat="server" /></td>
                        
                    </tr>
                    <tr>
                        <td class="label">Cell Number*</td>
                        <td><asp:TextBox ID="txtCell" runat="server" /></td>
                    </tr>
                    <tr rowspan="1">
                        <td class="label">Email Address*</td>
                        <td>
                            <asp:TextBox ID="txtEmail" runat="server" />
                        </td>
                    </tr>
                    
                    <tr id="rowVerifyCode" runat="server" visible="false">
                        <td class="label">Enter Code*</td>
                        <td>
                            <asp:TextBox ID="txtCode" runat="server" />
                            <asp:Button ID="btnConfirm" runat="server" Text="Confirm" CssClass="confirm-btn" OnClick="btnConfirm_Click" />
                        </td>
                    </tr>
                    <tr>
                        <td class="label">Create New Password*</td>
                        <td><asp:TextBox ID="txtPassword" TextMode="Password" runat="server" placeholder="Leave blank to keep current password" /></td>
                    </tr>

                    <tr>
                        <td class="label">Confirm Password*</td>
                        <td><asp:TextBox ID="txtConfirmPassword" TextMode="Password" runat="server" /></td>
                    </tr>

                    <tr>
                        <td colspan="4">
                            <div class="error">
                                <asp:Label ID="lblValidation" runat="server" />
                            </div>
                        </td>
                    </tr>

                    
                </table>
            </section>
            <section class="col-md-6">
                <div class="mission-section" style="padding:10px 30px 10px 30px">
                    <p class="label">SA Physical Address</p>
                    <hr />
                    <table>
                        <tr>
                            <td class="label">Street Number*</td>
                            <td><asp:TextBox ID="txtStreetNumber" runat="server" /></td>
                        </tr>
                        <tr>
                            <td class="label">Street Name*</td>
                            <td><asp:TextBox ID="txtStreetName" runat="server" /></td>
                        </tr>
                        <tr>
                            <td class="label">City*</td>
                            <td><asp:TextBox ID="txtCity" runat="server" /></td>
                        </tr>
                        <tr>
                            <td class="label">Suburb*</td>
                            <td><asp:TextBox ID="txtSuburb" runat="server" /></td>
                        </tr>
                        <tr>
                            <td class="label">Postal Code*</td>
                            <td><asp:TextBox ID="txtPostalCode" runat="server" /></td>
                        </tr>
                        <tr>
                            <td class="label">Province*</td>
                            <td>
                                <asp:DropDownList ID="ddlProvince" runat="server">
                                    <asp:ListItem Text="Select Province" Value="" />
                                    <asp:ListItem Text="KwaZulu-Natal" />
                                    <asp:ListItem Text="Gauteng" />
                                    <asp:ListItem Text="Western Cape" />
                                    <asp:ListItem Text="Eastern Cape" />
                                    <asp:ListItem Text="Free State" />
                                    <asp:ListItem Text="Limpopo" />
                                    <asp:ListItem Text="Mpumalanga" />
                                    <asp:ListItem Text="North West" />
                                    <asp:ListItem Text="Northern Cape" />
                                </asp:DropDownList>
                            </td>
                        </tr>
                    </table>
                </div>
                
                <div style="margin: 15px 0px 0px 0px;">
                    <asp:Button ID="btnVerifyEmail" runat="server" Text="Verify Email" CssClass="verify-btn" OnClick="btnVerifyEmail_Click" />
                </div>             
            </section>
        </div>

        <div style="text-align:center; margin-bottom: 15px;">
            <asp:Button ID="btnEdit" runat="server" Text="EDIT" CssClass="btn verify-btn" OnClick="btnEdit_Click" Height="60px" Width="145px" />
            <asp:Button ID="btnSave" runat="server" Text="SAVE" CssClass="btn save-btn" OnClick="btnSave_Click" Height="60px" Width="145px" />
            <asp:Button ID="btnCancel" runat="server" Text="CANCEL" CssClass="btn cancel-btn" OnClick="btnCancel_Click" Height="60px" Width="145px" />
        </div>
        
    </form>
</body>
</html>

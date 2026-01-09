<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="surveyManagement.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
    /* Page background color */
    body {
        background-color: #1E90FF; /* Blue */
        font-family: Arial, sans-serif;
    }

    /* Form section styling */
    .form-section {
        background-color: #ffffff; /* White for readability */
        padding: 15px;
        border-radius: 8px;
        margin-bottom: 15px;
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }

    h2, h3 {
        text-align: center;
        color: #1a1a1a; /* Dark headings */
    }

    /* Container to center the form */
    .container {
        max-width: 700px;
        margin: 0 auto;
        padding-top: 50px;
    }
</style>
    <h2 class="text-center mb-4" style="color:#2a5d84;">Log In</h2>

    <div class="form-group mb-3">
        <label for="txtEmail">Email *</label>
        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
    </div>

    <div class="form-group mb-3 position-relative">
        <label for="txtPassword">Password *</label>
        <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
        <span toggle="#txtPassword" class="fa fa-fw fa-eye field-icon toggle-password" style="position: absolute; right: 10px; top: 38px; cursor: pointer;"></span>
    </div>
    <script>
        document.addEventListener("DOMContentLoaded", function () {
            const togglePassword = document.querySelector(".toggle-password");
            const passwordField = document.getElementById("<%= txtPassword.ClientID %>");

        togglePassword.addEventListener("click", function () {
            const type = passwordField.getAttribute("type") === "password" ? "text" : "password";
            passwordField.setAttribute("type", type);

            // Toggle icon style
            this.classList.toggle("fa-eye-slash");
            this.classList.toggle("fa-eye");
        });
    });
    </script>


    <!-- Message Label -->
    <asp:Label ID="lblMessage" runat="server" ForeColor="Red" CssClass="mb-3 d-block"></asp:Label>

    <div class="text-center mb-4">
        <asp:Button ID="btnLogin" runat="server" Text="Log In" CssClass="btn btn-primary" OnClick="btnLogin_Click" />
        <asp:Button ID="btnForgotPassword" runat="server" AccessKey="F" Text="Forgot Password?" CssClass="btn btn-link" OnClick="btnForgotPassword_Click" />    
    </div>

</asp:Content>

<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="UploadData.aspx.cs" Inherits="MES_M4.UploadData" %>

<!DOCTYPE html>
<html lang="en">
<head runat="server">
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Upload Data - Mndeni Engineering Surveyors Inc.</title>
    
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

        .btn {
            border-radius: 8px;
            font-weight: 600;
        }

        #previewContainer img {
            width: 140px;
            height: 140px;
            object-fit: cover;
            border-radius: 10px;
            border: 2px solid #ddd;
            margin: 5px;
            transition: transform 0.2s;
        }

        #previewContainer img:hover {
            transform: scale(1.05);
        }
    </style>

    <script>
        function previewImages(input) {
            const container = document.getElementById('previewContainer');
            container.innerHTML = '';

            if (input.files) {
                [...input.files].forEach(file => {
                    const reader = new FileReader();
                    reader.onload = e => {
                        const img = document.createElement('img');
                        img.src = e.target.result;
                        container.appendChild(img);
                    };
                    reader.readAsDataURL(file);
                });
            }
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

    <form runat="server">
        <div class="container">
            <div class="card p-4">
                <div class="text-center mb-4">
                    <h3 class="text-primary"><b>Upload Survey Data</b></h3>
                </div>

                <!-- Search by Site -->
                <div class="mb-3">
                    <label class="form-label fw-bold text-black">Search by Site Name:</label>
                    <asp:TextBox ID="txtSearch" runat="server" CssClass="form-control w-50"
                        AutoPostBack="true" OnTextChanged="txtSearch_TextChanged"
                        placeholder="Enter site name..." ></asp:TextBox>
                    
                    <hr />
                    <!-- Panel for sites list -->
                    <asp:Panel ID="pnlSites" runat="server" Visible="false">
                        <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False"
                            CssClass="table table-striped"
                            OnRowCommand="GridView1_RowCommand">
                            <Columns>
                                <asp:BoundField DataField="site_id" HeaderText="Site ID" />
                                <asp:BoundField DataField="name" HeaderText="Site Name" />
                                <asp:BoundField DataField="quotation_id" HeaderText="Quotation ID" />
                                <asp:BoundField DataField="Site_Owner_Name" HeaderText=" Site Owner" />
                               <asp:TemplateField HeaderText="Action">
                                    <ItemTemplate>
                                        <asp:LinkButton ID="lnkUpload" runat="server" Text="Upload Data"
                                            CommandName="UploadData" CommandArgument='<%# Eval("site_id") %>'
                                            CssClass="btn btn-sm btn-outline-primary" />
                                    </ItemTemplate>
                                </asp:TemplateField>
                            </Columns>
                        </asp:GridView>
                    </asp:Panel>

                    <!-- Panel for upload data -->
                    <asp:Panel ID="pnlUploadData" runat="server" Visible="false">
                        <hr />
                        <h5 class="text-center text-success mb-3"><b>Enter Survey Details</b></h5>

                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label">Soil Types:</label>
                                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="-- Select Soil Type --" Value="" />
                                    <asp:ListItem Text="Clay" Value="Clay" />
                                    <asp:ListItem Text="Sandy" Value="Sandy" />
                                    <asp:ListItem Text="Loamy" Value="Loamy" />
                                    <asp:ListItem Text="Rocky" Value="Rocky" />
                                </asp:DropDownList>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Observed Features:</label>
                                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Zoning Info:</label>
                                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Status:</label>
                                <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="-- Select Status --" Value="" />
                                    <asp:ListItem Text="In Progress" Value="In Progress" />
                                    <asp:ListItem Text="Completed" Value="Completed" />
                                </asp:DropDownList>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Site Sketch URL:</label>
                                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label">Site Elevation:</label>
                                <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-12 mt-3">
                                <label class="form-label">Add Survey Images:</label>
                                <asp:FileUpload ID="FileUpload1" runat="server" AllowMultiple="true" CssClass="form-control" onchange="previewImages(this)" />
                                <div id="previewContainer" class="mt-3 d-flex flex-wrap"></div>
                            </div>

                            <div class="col-12 text-center mt-4">
                                <asp:Button ID="Button1" runat="server" Text="Save" CssClass="btn btn-primary me-2" OnClick="btnSave_Click" />
                                <asp:Button ID="Button2" runat="server" Text="Cancel" CssClass="btn btn-secondary" OnClick="btnCancel_Click" CausesValidation="false" />
                            </div>

                            <div class="col-12 text-center mt-3">
                                <asp:Label ID="Label1" runat="server" CssClass="text-success fw-bold"></asp:Label>
                            </div>
                        </div>
                    </asp:Panel>
                    <!-- GridView -->
                   
                </div>

                
            </div>
        </div>
    </form>
</body>
</html>

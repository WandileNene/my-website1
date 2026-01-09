<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageSfuff.aspx.cs" Inherits="MES_M4.ManageSfuff" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Staff Management</title>
    <webopt:bundlereference runat="server" path="~/Content/css" />
    <link runat="server" href="Images/MESMainLogoInvi.png" rel="shortcut icon" type="image/x-icon" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .header-section {
            background-color: rgba(255,255,255,0.8);
            padding: 30px 0;
            margin-bottom: 30px;
        }
        .filters-section {
            background-color: rgba(255,255,255,0.8);
            padding: 20px;
            border-radius: 10px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.1);
            margin-bottom: 30px;
        }
        .filter-row {
            display: flex;
            align-items: center;
            gap: 15px;
            flex-wrap: wrap;
        }
        .filter-group {
            display: flex;
            flex-direction: column;
            gap: 5px;
            flex: 1;
        }
        .filter-label {
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 0;
            white-space: nowrap;
            font-size: 0.9rem;
        }
        .filter-input {
            border: 2px solid #e9ecef;
            border-radius: 8px;
            padding: 10px 12px;
            font-size: 0.9rem;
            width: 100%;
            transition: all 0.3s ease;
        }
        .filter-input:focus {
            border-color: #3498db;
            outline: none;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }
        .staff-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(350px, 1fr));
            gap: 25px;
            margin-bottom: 40px;
        }
        .staff-card {
            background-color: rgba(255,255,255,0.8);;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 25px;
            transition: all 0.3s ease;
            border: 1px solid #e9ecef;
            position: relative;
        }
        .staff-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .staff-actions {
            position: absolute;
            top: 15px;
            right: 15px;
            display: flex;
            gap: 10px;
        }
        .btn-edit, .btn-delete {
            width: 35px;
            height: 35px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            border: none;
            transition: all 0.3s ease;
        }
        .btn-edit {
            background: #3498db;
            color: white;
        }
        .btn-delete {
            background: #e74c3c;
            color: white;
        }
        .btn-edit:hover, .btn-delete:hover {
            transform: scale(1.1);
        }
        .staff-title {
            font-size: 1.4rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 15px;
            border-bottom: 3px solid #3498db;
            padding-bottom: 10px;
        }
        .staff-info {
            margin-bottom: 20px;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            padding: 5px 0;
        }
        .info-label {
            font-weight: 600;
            color: #34495e;
            min-width: 120px;
        }
        .info-value {
            color: #2c3e50;
            text-align: right;
            flex: 1;
        }
        .form-group .password-section + .password-section {
            margin-top: 10px;
        }
        .availability-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 0.85rem;
            font-weight: 600;
        }
        .available {
            background: #d4edda;
            color: #155724;
        }
        .not-available {
            background: #f8d7da;
            color: #721c24;
        }
        .add-staff-btn {
            background-color: #3498db;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 14px 30px;
            font-size: 1.1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: inline-block;
            width: auto;
            min-width: 200px;
            box-shadow: 0 4px 6px rgba(50, 150, 230, 0.2);
        }

        .add-staff-btn:hover {
            background-color: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 6px 8px rgba(50, 150, 230, 0.3);
        }

        .add-staff-btn:active {
            transform: translateY(0);
        }

      /* Card Action Buttons - Subtle Version */
        .card-actions {
            display: flex;
            gap: 10px;
            margin-top: 20px;
            padding-top: 15px;
            border-top: 1px solid #e9ecef;
        }
        .btn-card-edit {
            background: #f8f9fa;
            color: #495057;
            border: 1px solid #dee2e6;
            border-radius: 6px;
            padding: 8px 16px;
            font-size: 0.9rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
        }
        .btn-card-edit:hover {
            background: #e9ecef;
            color: #212529;
            border-color: #adb5bd;
            transform: translateY(-1px);
        }
        .btn-card-delete {
            background: #f8f9fa;
            color: #dc3545;
            border: 1px solid #dee2e6;
            border-radius: 6px;
            padding: 8px 16px;
            font-size: 0.9rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.3s ease;
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 5px;
        }
        .btn-card-delete:hover {
            background: #f8d7da;
            color: #721c24;
            border-color: #f1aeb5;
            transform: translateY(-1px);
        }
        
        /* Modal Styles */
        .modal-header {
            background: linear-gradient(135deg, #2c3e50 0%, #3498db 100%);
            color: white;
            border-bottom: none;
            padding: 20px 25px;
        }
        .modal-title {
            font-weight: 700;
            font-size: 1.5rem;
        }
        .form-group {
            margin-bottom: 20px;
            transition: all 0.3s ease;
        }
        .form-label {
            font-weight: 600;
            color: #2c3e50;
            margin-bottom: 8px;
        }
        .form-control {
            border: 2px solid #e9ecef;
            border-radius: 8px;
            padding: 10px 12px;
            font-size: 1rem;
            transition: all 0.3s ease;
        }
        .form-control:focus {
            border-color: #3498db;
            box-shadow: 0 0 0 3px rgba(52, 152, 219, 0.1);
        }
        .btn-primary {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            border: none;
            padding: 12px 30px;
            font-weight: 600;
            border-radius: 8px;
        }
        .btn-secondary {
            background: linear-gradient(135deg, #95a5a6 0%, #7f8c8d 100%);
            border: none;
            padding: 12px 30px;
            font-weight: 600;
            border-radius: 8px;
        }
        .no-staff {
            text-align: center;
            color: #6c757d;
            font-style: italic;
            padding: 60px 20px;
            background: #f8f9fa;
            border-radius: 12px;
            border: 2px dashed #dee2e6;
            grid-column: 1 / -1;
        }
        .no-staff i {
            font-size: 3rem;
            margin-bottom: 20px;
            color: #bdc3c7;
        }
        .alert-message {
            position: fixed;
            top: 20px;
            right: 20px;
            z-index: 1050;
            min-width: 300px;
        }

        /* View Only Section Styles */
        .view-only-section {
            background: #f8f9fa;
            border: 2px dashed #dee2e6;
            border-radius: 8px;
        }
        .view-only-section h6 {
            color: #6c757d;
            font-weight: 600;
        }
        .card {

            background-color: rgba(255,255,255,0.8);
            border-radius: 12px;
            box-shadow: 0 0 10px rgba(0,0,0,0.3);
            margin:120px 50px 0px 50px;
        }
        /* Mobile Responsive */
        @media (max-width: 768px) {
            .filter-row {
                flex-direction: column;
                gap: 10px;
            }
            .filter-group {
                width: 100%;
            }
            .staff-grid {
                grid-template-columns: 1fr;
            }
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
        <!-- Alert Message -->
        <asp:Panel ID="pnlAlert" runat="server" CssClass="alert alert-success alert-message" Visible="false" role="alert">
            <asp:Literal ID="litAlertMessage" runat="server"></asp:Literal>
        </asp:Panel>
        
        <div class="container">
            <div class="card p-4">
                <div class="text-center mb-4">
                    <h3 class="text-primary"><b>Staff Management</b></h3>
                    <button type="button" id="btnAddStaff" class="add-staff-btn" onclick="openAddModal()">
                        ➕ Add New Staff
                    </button>
                </div>
        <!-- Header Section -->

                   
            

        
            <!-- Filters Section -->
            <div class="filters-section">
                <div class="filter-row">
                    <div class="filter-group">
                        <label class="filter-label">Search</label>
                        <asp:TextBox ID="txtSearch" runat="server" CssClass="filter-input" 
                            placeholder="Search by name, email, or role..." onkeyup="filterStaff()"></asp:TextBox>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Role</label>
                        <asp:DropDownList ID="ddlRole" runat="server" CssClass="filter-input" onchange="filterStaff()">
                            <asp:ListItem Value="">All Roles</asp:ListItem>
                            <asp:ListItem Value="Manager">Manager</asp:ListItem>
                            <asp:ListItem Value="Receptionist">Receptionist</asp:ListItem>
                            <asp:ListItem Value="Technician">Technician</asp:ListItem>
                            <asp:ListItem Value="Admin">Admin</asp:ListItem>
                            <asp:ListItem Value="Support">Support</asp:ListItem>
                            <asp:ListItem Value="Surveyor">Surveyor</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group">
                        <label class="filter-label">Availability</label>
                        <asp:DropDownList ID="ddlAvailability" runat="server" CssClass="filter-input" onchange="filterStaff()">
                            <asp:ListItem Value="">All</asp:ListItem>
                            <asp:ListItem Value="true">Available</asp:ListItem>
                            <asp:ListItem Value="false">Not Available</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="filter-group" style="align-self: flex-end;">
                        <button type="button" class="btn btn-secondary" onclick="resetFilters()">Reset</button>
                    </div>
                </div>
            </div>

            <!-- Staff Grid -->
            <asp:Panel ID="pnlStaffGrid" runat="server" CssClass="staff-grid">
                <asp:Repeater ID="rptStaff" runat="server" ClientIDMode="Static">
                    <ItemTemplate>
                        <div class="staff-card">
                            <div class="staff-title">
                                <%# Eval("name") %> <%# Eval("surname") %>
                            </div>
                
                            <div class="staff-info">
                                <div class="info-row">
                                    <span class="info-label"><i class="fas fa-envelope"></i> Email:</span>
                                    <span class="info-value"><%# Eval("email") %></span>
                                </div>
                                <div class="info-row">
                                    <span class="info-label"><i class="fas fa-phone"></i> Phone:</span>
                                    <span class="info-value"><%# Eval("contactNumber") %></span>
                                </div>
                                <div class="info-row">
                                    <span class="info-label"><i class="fas fa-briefcase"></i> Role:</span>
                                    <span class="info-value"><%# Eval("role") %></span>
                                </div>
                                <div class="info-row">
                                    <span class="info-label"><i class="fas fa-money-bill-wave"></i> Rate:</span>
                                    <span class="info-value">$<%# Eval("hourlyRate", "{0:F2}") %>/hour</span>
                                </div>
                                <div class="info-row">
                                    <span class="info-label"><i class="fas fa-circle"></i> Status:</span>
                                    <span class="info-value">
                                        <span class='availability-badge <%# (bool)Eval("isAvailable") ? "available" : "not-available" %>'>
                                            <%# (bool)Eval("isAvailable") ? "Available" : "Not Available" %>
                                        </span>
                                    </span>
                                </div>
                            </div>

                            <!-- Card Action Buttons at Bottom -->
                            <div class="card-actions"> <!-- ADDED THIS DIV -->
                                <asp:Button ID="btnCardEdit" runat="server" Text="✏️ Edit" 
                                    CssClass="btn-card-edit" 
                                    OnClick="btnEdit_Click" 
                                    CommandArgument='<%# Eval("staff_id") %>'
                                    OnClientClick="return true;"
                                    ToolTip="Edit this staff member" />
                                <asp:Button ID="btnCardDelete" runat="server" Text="🗑️ Delete" 
                                    CssClass="btn-card-delete" 
                                    OnClick="btnDelete_Click" 
                                    CommandArgument='<%# Eval("staff_id") %>'
                                    OnClientClick="return confirm('Are you sure you want to delete this staff member?');"
                                    ToolTip="Delete this staff member" />
                            </div> <!-- ADDED THIS CLOSING DIV -->
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
    
                <asp:Panel ID="pnlNoStaff" runat="server" CssClass="no-staff" Visible="false">
                    <i class="fas fa-users"></i>
                    <h3>No Staff Members Found</h3>
                    <p>Get started by adding your first staff member.</p>
                    <asp:Button ID="btnAddFirstStaff" runat="server" Text="Add First Staff" 
                        CssClass="btn btn-primary mt-3" OnClick="btnAddStaff_Click" />
                </asp:Panel>
            </asp:Panel>
       
        </div>
        </div>
        <!-- ========== ADD STAFF MODAL START ========== -->
        <div class="modal fade" id="addStaffModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="fas fa-user-plus me-2"></i>
                            Add New Staff
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="container-fluid">
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">First Name *</label>
                                        <asp:TextBox ID="txtFirstName" runat="server" CssClass="form-control" 
                                            placeholder="Enter first name" MaxLength="50"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvFirstName" runat="server" 
                                            ControlToValidate="txtFirstName" ErrorMessage="First name is required" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Last Name *</label>
                                        <asp:TextBox ID="txtLastName" runat="server" CssClass="form-control" 
                                            placeholder="Enter last name" MaxLength="50"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvLastName" runat="server" 
                                            ControlToValidate="txtLastName" ErrorMessage="Last name is required" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Email *</label>
                                        <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                                            TextMode="Email" placeholder="Enter email" MaxLength="100"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                                            ControlToValidate="txtEmail" ErrorMessage="Email is required" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"></asp:RequiredFieldValidator>
                                        <asp:RegularExpressionValidator ID="revEmail" runat="server" 
                                            ControlToValidate="txtEmail" ErrorMessage="Invalid email format"
                                            ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$"
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"></asp:RegularExpressionValidator>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Phone *</label>
                                        <asp:TextBox ID="txtPhone" runat="server" CssClass="form-control" 
                                            placeholder="Enter phone number" MaxLength="20"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvPhone" runat="server" 
                                            ControlToValidate="txtPhone" ErrorMessage="Phone number is required" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                            </div>
                            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Role *</label>
                                        <asp:DropDownList ID="ddlRoleModal" runat="server" CssClass="form-control">
                                            <asp:ListItem Value="">Select Role</asp:ListItem>
                                            <asp:ListItem Value="Manager">Manager</asp:ListItem>
                                            <asp:ListItem Value="Receptionist">Receptionist</asp:ListItem>
                                            <asp:ListItem Value="Technician">Technician</asp:ListItem>
                                            <asp:ListItem Value="Admin">Admin</asp:ListItem>
                                            <asp:ListItem Value="Support">Support</asp:ListItem>
                                            <asp:ListItem Value="Surveyor">Surveyor</asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvRole" runat="server" 
                                            ControlToValidate="ddlRoleModal" ErrorMessage="Role is required" 
                                            CssClass="text-danger small" Display="Dynamic" InitialValue="" ValidationGroup="AddStaff"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Hourly Rate (R) *</label>
                                        <asp:TextBox ID="txtHourlyRate" runat="server" CssClass="form-control" 
                                            TextMode="Number" step="0.01" placeholder="0.00" Min="0" Max="1000"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvHourlyRate" runat="server" 
                                            ControlToValidate="txtHourlyRate" ErrorMessage="Hourly rate is required" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"></asp:RequiredFieldValidator>
                                        <asp:RangeValidator ID="rvHourlyRate" runat="server" 
                                            ControlToValidate="txtHourlyRate" Type="Double" MinimumValue="0" MaximumValue="1000"
                                            ErrorMessage="Hourly rate must be between R0 and R1000" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"></asp:RangeValidator>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Availability</label>
                                        <div class="form-check mt-2">
                                            <asp:CheckBox ID="cbIsAvailable" runat="server" CssClass="form-check-input" Checked="true" />
                                            <label class="form-check-label" for="cbIsAvailable">
                                                Currently Available
                                            </label>
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Password *</label>
                                        <div class="input-group">
                                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" 
                                                TextMode="Password" placeholder="Enter password for new staff member" 
                                                MaxLength="50"></asp:TextBox>
                                            <button type="button" class="btn btn-outline-secondary" onclick="generatePassword()">
                                                <i class="fas fa-key"></i> Generate
                                            </button>
                                        </div>
                                        <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                                            ControlToValidate="txtPassword" ErrorMessage="Password is required for new staff" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"></asp:RequiredFieldValidator>
                                        <asp:CustomValidator ID="cvPassword" runat="server" 
                                            ControlToValidate="txtPassword" ErrorMessage="Password must be at least 6 characters" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="AddStaff"
                                            OnServerValidate="cvPassword_ServerValidate"></asp:CustomValidator>
                                        <small class="form-text text-muted">
                                            Password must be at least 6 characters long.
                                        </small>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnSaveStaff" runat="server" Text="Save Staff" 
                            CssClass="btn btn-primary" OnClick="btnSaveStaff_Click" ValidationGroup="AddStaff" />
                    </div>
                </div>
            </div>
        </div>
        <!-- ========== ADD STAFF MODAL END ========== -->

        <!-- ========== EDIT STAFF MODAL START ========== -->
        <div class="modal fade" id="editStaffModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="fas fa-edit me-2"></i>
                            Edit Staff Member
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                    <div class="container-fluid">
                        <asp:HiddenField ID="hfEditStaffId" runat="server" />
        
                        <!-- Personal Information (View Only) -->
                        <div class="view-only-section mb-4 p-3">
                            <h6 class="text-muted mb-3"><i class="fas fa-user me-2"></i>Personal Information - Managed by Employee</h6>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label text-muted">First Name</label>
                                        <div class="form-control bg-white">
                                            <asp:Literal ID="litViewFirstName" runat="server" />
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label text-muted">Last Name</label>
                                        <div class="form-control bg-white">
                                            <asp:Literal ID="litViewLastName" runat="server" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label text-muted">Email</label>
                                        <div class="form-control bg-white">
                                            <asp:Literal ID="litViewEmail" runat="server" />
                                        </div>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label text-muted">Phone</label>
                                        <div class="form-control bg-white">
                                            <asp:Literal ID="litViewPhone" runat="server" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Work Information (Editable by Manager) -->
                        <div class="editable-section">
                            <h6 class="text-primary mb-3"><i class="fas fa-briefcase me-2"></i>Work Information - Manager Editable</h6>
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Role *</label>
                                        <asp:DropDownList ID="ddlEditRole" runat="server" CssClass="form-control">
                                            <asp:ListItem Value="">Select Role</asp:ListItem>
                                            <asp:ListItem Value="Manager">Manager</asp:ListItem>
                                            <asp:ListItem Value="Receptionist">Receptionist</asp:ListItem>
                                            <asp:ListItem Value="Technician">Technician</asp:ListItem>
                                            <asp:ListItem Value="Admin">Admin</asp:ListItem>
                                            <asp:ListItem Value="Support">Support</asp:ListItem>
                                            <asp:ListItem Value="Surveyor">Surveyor</asp:ListItem>
                                        </asp:DropDownList>
                                        <asp:RequiredFieldValidator ID="rfvEditRole" runat="server" 
                                            ControlToValidate="ddlEditRole" ErrorMessage="Role is required" 
                                            CssClass="text-danger small" Display="Dynamic" InitialValue="" ValidationGroup="EditStaff"></asp:RequiredFieldValidator>
                                    </div>
                                </div>
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Hourly Rate (R) *</label>
                                        <asp:TextBox ID="txtEditHourlyRate" runat="server" CssClass="form-control" 
                                            TextMode="Number" step="0.01" placeholder="0.00" Min="0" Max="1000"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="rfvEditHourlyRate" runat="server" 
                                            ControlToValidate="txtEditHourlyRate" ErrorMessage="Hourly rate is required" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="EditStaff"></asp:RequiredFieldValidator>
                                        <asp:RangeValidator ID="rvEditHourlyRate" runat="server" 
                                            ControlToValidate="txtEditHourlyRate" Type="Double" MinimumValue="0" MaximumValue="1000"
                                            ErrorMessage="Hourly rate must be between R0 and R1000" 
                                            CssClass="text-danger small" Display="Dynamic" ValidationGroup="EditStaff"></asp:RangeValidator>
                                    </div>
                                </div>
                            </div>
            
                            <div class="row">
                                <div class="col-md-6">
                                    <div class="form-group">
                                        <label class="form-label">Availability</label>
                                        <div class="form-check mt-2">
                                            <asp:CheckBox ID="cbEditIsAvailable" runat="server" CssClass="form-check-input" />
                                            <label class="form-check-label" for="cbEditIsAvailable">
                                                Currently Available for Shifts
                                            </label>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                    <div class="modal-footer">
                        <!-- SERVER-SIDE CANCEL BUTTON -->
                        <asp:Button ID="btnCancelEdit" runat="server" Text="Cancel" 
                            CssClass="btn btn-secondary" OnClick="btnCancelEdit_Click" 
                            CausesValidation="false" ValidationGroup="EditStaff" />
                        <asp:Button ID="btnSaveEditStaff" runat="server" Text="Update Staff" 
                            CssClass="btn btn-primary" OnClick="btnSaveEditStaff_Click" 
                            ValidationGroup="EditStaff" />
                    </div>
                </div>
            </div>
        </div>
        <!-- ========== EDIT STAFF MODAL END ========== -->

        <!-- Bootstrap & jQuery -->
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        
        <!-- JavaScript Functions -->
        <script type="text/javascript">
            // Real-time filtering function
            function filterStaff() {
                const searchText = document.getElementById('<%= txtSearch.ClientID %>').value.toLowerCase();
                const roleFilter = document.getElementById('<%= ddlRole.ClientID %>').value;
                const availabilityFilter = document.getElementById('<%= ddlAvailability.ClientID %>').value;
                
                const staffCards = document.querySelectorAll('.staff-card');
                let visibleCount = 0;

                staffCards.forEach(card => {
                    const name = card.querySelector('.staff-title').textContent.toLowerCase();
                    const email = card.querySelector('.info-row:nth-child(1) .info-value').textContent.toLowerCase();
                    const role = card.querySelector('.info-row:nth-child(3) .info-value').textContent.toLowerCase();
                    const availability = card.querySelector('.availability-badge').textContent.toLowerCase();
                    
                    const matchesSearch = name.includes(searchText) || email.includes(searchText) || role.includes(searchText);
                    const matchesRole = !roleFilter || role === roleFilter.toLowerCase();
                    const matchesAvailability = !availabilityFilter || 
                        (availabilityFilter === 'true' && availability === 'available') ||
                        (availabilityFilter === 'false' && availability === 'not available');

                    if (matchesSearch && matchesRole && matchesAvailability) {
                        card.style.display = 'block';
                        visibleCount++;
                    } else {
                        card.style.display = 'none';
                    }
                });

                // Show/hide no staff message
                const noStaffPanel = document.getElementById('<%= pnlNoStaff.ClientID %>');
                if (noStaffPanel) {
                    noStaffPanel.style.display = visibleCount === 0 ? 'block' : 'none';
                }
            }

            // Reset filters function
            function resetFilters() {
                document.getElementById('<%= txtSearch.ClientID %>').value = '';
                document.getElementById('<%= ddlRole.ClientID %>').selectedIndex = 0;
                document.getElementById('<%= ddlAvailability.ClientID %>').selectedIndex = 0;
                filterStaff();
            }

            // JavaScript Functions
            function openEditModal() {
                console.log('Edit modal function called');
                showEditModal();
            }

            function showAddModal() {
                console.log('Showing add modal');
                var modalElement = document.getElementById('addStaffModal');
                if (modalElement) {
                    var modal = new bootstrap.Modal(modalElement);
                    modal.show();
                } else {
                    console.error('Add modal element not found!');
                }
            }

            function showEditModal() {
                console.log('Showing edit modal');
                var modalElement = document.getElementById('editStaffModal');
                if (modalElement) {
                    var modal = new bootstrap.Modal(modalElement);
                    modal.show();
                } else {
                    console.error('Edit modal element not found!');
                }
            }

            function hideAddModal() {
                console.log('Hiding add modal');
                var modalElement = document.getElementById('addStaffModal');
                if (modalElement) {
                    var modal = bootstrap.Modal.getInstance(modalElement);
                    if (modal) {
                        modal.hide();
                    } else {
                        // If no instance exists, create one and hide it
                        var newModal = new bootstrap.Modal(modalElement);
                        newModal.hide();
                    }
                }
            }

            function hideEditModal() {
                console.log('Hiding edit modal');
                var modalElement = document.getElementById('editStaffModal');
                if (modalElement) {
                    var modal = bootstrap.Modal.getInstance(modalElement);
                    if (modal) {
                        modal.hide();
                    } else {
                        // If no instance exists, create one and hide it
                        var newModal = new bootstrap.Modal(modalElement);
                        newModal.hide();
                    }
                }
            }

            function openAddModal() {
                console.log('Add Staff button clicked');
                showAddModal();
            }

            function generatePassword() {
                const chars = 'ABCDEFGHJKLMNPQRSTUVWXYZabcdefghjkmnpqrstuvwxyz23456789!@#$';
                let password = '';

                for (let i = 0; i < 8; i++) {
                    password += chars.charAt(Math.floor(Math.random() * chars.length));
                }

                document.getElementById('<%= txtPassword.ClientID %>').value = password;

                // Show the generated password temporarily
                const passwordField = document.getElementById('<%= txtPassword.ClientID %>');
                passwordField.focus();
                passwordField.select();
            }

            function openPasswordReset() {
                var staffId = document.getElementById('<%= hfEditStaffId.ClientID %>').value;
                if (staffId) {
                    console.log('Opening password reset for staff ID:', staffId);
                    // Close the modal first
                    hideEditModal();

                    // Redirect to Forgot Password page with the staff ID
                    window.location.href = 'ForgotPassword.aspx?staffId=' + staffId;
                } else {
                    alert('No staff member selected!');
                }
            }

            // Handle page load to show modals if needed after postback
            document.addEventListener('DOMContentLoaded', function () {
                console.log('Page loaded completely');
                // Check if we need to show any modals (they would be shown via server-side script registration)
            });

            function clearEditModal() {
                console.log('Clearing edit modal');
                // Reset any modal state if needed
                var modalElement = document.getElementById('editStaffModal');
                if (modalElement) {
                    var modal = bootstrap.Modal.getInstance(modalElement);
                    if (modal) {
                        modal.hide();
                    }
                }
            }

            // Also update the hideEditModal function to be more robust
            function hideEditModal() {
                console.log('Hiding edit modal');
                var modalElement = document.getElementById('editStaffModal');
                if (modalElement) {
                    var modal = bootstrap.Modal.getInstance(modalElement);
                    if (modal) {
                        modal.hide();
                    } else {
                        var newModal = new bootstrap.Modal(modalElement);
                        newModal.hide();
                    }

                    // Remove the modal backdrop if it exists
                    var backdrop = document.querySelector('.modal-backdrop');
                    if (backdrop) {
                        backdrop.remove();
                    }

                    // Remove any modal-open classes from body
                    document.body.classList.remove('modal-open');
                    document.body.style.overflow = '';
                    document.body.style.paddingRight = '';
                }
            }

            // Auto-hide alerts after 5 seconds
            function autoHideAlerts() {
                const alerts = document.querySelectorAll('.alert-message');
                alerts.forEach(alert => {
                    setTimeout(() => {
                        if (alert) {
                            const bsAlert = new bootstrap.Alert(alert);
                            bsAlert.close();
                        }
                    }, 5000);
                });
            }

            // Call this after page load and after postbacks
            document.addEventListener('DOMContentLoaded', function () {
                autoHideAlerts();
            });

            // If using UpdatePanels, you might need this for partial postbacks
            if (typeof Sys !== 'undefined') {
                Sys.WebForms.PageRequestManager.getInstance().add_endRequest(function () {
                    autoHideAlerts();
                });
            }
        </script>
    </form>
</body>
</html>
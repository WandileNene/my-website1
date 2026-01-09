<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageProfile.aspx.cs" Inherits="MES_M4.ManageProfile" %>


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Profile</title>
    
    <webopt:bundlereference runat="server" path="~/Content/css" /> 
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet" />
    <style>
        body {
            font-family: 'Segoe UI', Arial, sans-serif;
        }
        .header-section {
            background: linear-gradient(135deg, #2c3e50 0%, #3498db 100%);
            color: white;
            padding: 30px 0;
            margin-bottom: 30px;
        }
        .profile-container {
            max-width: 800px;
            margin: 0 auto;
        }
        .profile-card {
            margin: 110px auto 30px auto;
            background-color: rgba(255,255,255,0.8);
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
            padding: 30px;
            transition: all 0.3s ease;
            border: 1px solid #e9ecef;
        }
        .profile-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        }
        .profile-title {
            font-size: 1.8rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 20px;
            border-bottom: 3px solid #3498db;
            padding-bottom: 15px;
            text-align: center;
        }
        .profile-info {
            margin-bottom: 25px;
        }
        .info-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            padding: 8px 0;
            border-bottom: 1px solid #f8f9fa;
        }
        .info-label {
            font-weight: 600;
            color: #34495e;
            min-width: 150px;
        }
        .info-value {
            color: #2c3e50;
            text-align: right;
            flex: 1;
        }
        .availability-badge {
            display: inline-block;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 0.9rem;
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
        .card-actions {
            display: flex;
            gap: 15px;
            margin-top: 30px;
            padding-top: 20px;
            border-top: 1px solid #e9ecef;
            justify-content: center;
        }
        .btn-profile-edit {
            background: #3498db;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 12px 30px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-profile-edit:hover {
            background: #2980b9;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(52, 152, 219, 0.3);
        }
        .btn-profile-change-password {
            background: #28a745;
            color: white;
            border: none;
            border-radius: 8px;
            padding: 12px 30px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }
        .btn-profile-change-password:hover {
            background: #218838;
            transform: translateY(-2px);
            box-shadow: 0 4px 8px rgba(40, 167, 69, 0.3);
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
        .no-profile {
            text-align: center;
            color: #6c757d;
            font-style: italic;
            padding: 60px 20px;
            background: #f8f9fa;
            border-radius: 12px;
            border: 2px dashed #dee2e6;
        }
        .no-profile i {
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

        /* Mobile Responsive */
        @media (max-width: 768px) {
            .profile-container {
                padding: 0 15px;
            }
            .info-row {
                flex-direction: column;
                gap: 5px;
            }
            .info-label, .info-value {
                text-align: left;
                min-width: auto;
            }
            .card-actions {
                flex-direction: column;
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
            
        
            <div class="profile-container">
                <!-- Profile Card -->
                <asp:Panel ID="pnlProfile" runat="server" CssClass="profile-card">
                    <div class="profile-title">
                        <asp:Literal ID="litProfileName" runat="server" Text="My Profile" />
                    </div>
            
                    <div class="profile-info">
                        <div class="info-row">
                            <span class="info-label"><i class="fas fa-user"></i> Full Name:</span>
                            <span class="info-value">
                                <asp:Literal ID="litName" runat="server" />
                                <asp:Literal ID="litSurname" runat="server" />
                            </span>
                        </div>
                        <div class="info-row">
                            <span class="info-label"><i class="fas fa-envelope"></i> Email:</span>
                            <span class="info-value"><asp:Literal ID="litEmail" runat="server" /></span>
                        </div>
                        <div class="info-row">
                            <span class="info-label"><i class="fas fa-phone"></i> Phone:</span>
                            <span class="info-value"><asp:Literal ID="litPhone" runat="server" /></span>
                        </div>
                        <div class="info-row">
                            <span class="info-label"><i class="fas fa-briefcase"></i> Role:</span>
                            <span class="info-value"><asp:Literal ID="litRole" runat="server" /></span>
                        </div>
                        <div class="info-row">
                            <span class="info-label"><i class="fas fa-money-bill-wave"></i> Hourly Rate:</span>
                            <span class="info-value">$<asp:Literal ID="litHourlyRate" runat="server" />/hour</span>
                        </div>
                        <div class="info-row">
                            <span class="info-label"><i class="fas fa-circle"></i> Availability Status:</span>
                            <span class="info-value">
                                <asp:Literal ID="litAvailability" runat="server" />
                            </span>
                        </div>
                    </div>

                    <!-- Profile Action Buttons -->
                    <div class="card-actions">
                        <asp:Button ID="btnEditProfile" runat="server" Text="✏️ Edit Profile" 
                            CssClass="btn-profile-edit" 
                            OnClick="btnEditProfile_Click" 
                            ToolTip="Edit your profile information" />
                        
                    </div>
                </asp:Panel>

                <asp:Panel ID="pnlNoProfile" runat="server" CssClass="no-profile" Visible="false">
                    <i class="fas fa-user-slash"></i>
                    <h3>Profile Not Found</h3>
                    <p>Unable to load your profile information.</p>
                    <asp:Button ID="btnReloadProfile" runat="server" Text="Reload Profile" 
                        CssClass="btn btn-primary mt-3" OnClick="btnReloadProfile_Click" />
                </asp:Panel>
            </div>
        </div>

        <!-- ========== EDIT PROFILE MODAL START ========== -->
        <div class="modal fade" id="editProfileModal" tabindex="-1" aria-hidden="true" data-bs-backdrop="static">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">
                            <i class="fas fa-edit me-2"></i>
                            Edit My Profile
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="container-fluid">
                            <asp:HiddenField ID="hfEditStaffId" runat="server" />
            
                            <!-- Personal Information -->
                            <div class="personal-section mb-4">
                                <h6 class="text-primary mb-3"><i class="fas fa-user me-2"></i>Personal Information</h6>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label">First Name *</label>
                                            <asp:TextBox ID="txtEditFirstName" runat="server" CssClass="form-control" 
                                                placeholder="Enter first name" MaxLength="50"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvEditFirstName" runat="server" 
                                                ControlToValidate="txtEditFirstName" ErrorMessage="First name is required" 
                                                CssClass="text-danger small" Display="Dynamic" ValidationGroup="EditProfile"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label">Last Name *</label>
                                            <asp:TextBox ID="txtEditLastName" runat="server" CssClass="form-control" 
                                                placeholder="Enter last name" MaxLength="50"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvEditLastName" runat="server" 
                                                ControlToValidate="txtEditLastName" ErrorMessage="Last name is required" 
                                                CssClass="text-danger small" Display="Dynamic" ValidationGroup="EditProfile"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>
                                <div class="row">
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label">Email *</label>
                                            <asp:TextBox ID="txtEditEmail" runat="server" CssClass="form-control" 
                                                TextMode="Email" placeholder="Enter email" MaxLength="100"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvEditEmail" runat="server" 
                                                ControlToValidate="txtEditEmail" ErrorMessage="Email is required" 
                                                CssClass="text-danger small" Display="Dynamic" ValidationGroup="EditProfile"></asp:RequiredFieldValidator>
                                            <asp:RegularExpressionValidator ID="revEditEmail" runat="server" 
                                                ControlToValidate="txtEditEmail" ErrorMessage="Invalid email format"
                                                ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$"
                                                CssClass="text-danger small" Display="Dynamic" ValidationGroup="EditProfile"></asp:RegularExpressionValidator>
                                        </div>
                                    </div>
                                    <div class="col-md-6">
                                        <div class="form-group">
                                            <label class="form-label">Phone *</label>
                                            <asp:TextBox ID="txtEditPhone" runat="server" CssClass="form-control" 
                                                placeholder="Enter phone number" MaxLength="20"></asp:TextBox>
                                            <asp:RequiredFieldValidator ID="rfvEditPhone" runat="server" 
                                                ControlToValidate="txtEditPhone" ErrorMessage="Phone number is required" 
                                                CssClass="text-danger small" Display="Dynamic" ValidationGroup="EditProfile"></asp:RequiredFieldValidator>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                        <asp:Button ID="btnSaveProfile" runat="server" Text="Update Profile" 
                            CssClass="btn btn-primary" OnClick="btnSaveProfile_Click" 
                            ValidationGroup="EditProfile" />
                    </div>
                </div>
            </div>
        </div>
        <!-- ========== EDIT PROFILE MODAL END ========== -->

        <!-- Bootstrap & jQuery -->
        <script src="https://code.jquery.com/jquery-3.6.0.min.js"></script>
        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
        
        <!-- JavaScript Functions -->
        <script type="text/javascript">
            function showEditProfileModal() {
                console.log('Showing edit profile modal');
                var modalElement = document.getElementById('editProfileModal');
                if (modalElement) {
                    var modal = new bootstrap.Modal(modalElement);
                    modal.show();
                } else {
                    console.error('Edit profile modal element not found!');
                }
            }

            function hideEditProfileModal() {
                console.log('Hiding edit profile modal');
                var modalElement = document.getElementById('editProfileModal');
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

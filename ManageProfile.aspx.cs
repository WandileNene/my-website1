using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class ManageProfile : System.Web.UI.Page
    {
            private string connectionString = WebConfigurationManager.ConnectionStrings["connString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            System.Diagnostics.Debug.WriteLine($"=== PROFILE PAGE LOAD ===");

            // Check if user is logged in
            

            if (!IsPostBack)
            {
                System.Diagnostics.Debug.WriteLine("Initial load - loading profile data");
                LoadProfileData();
            }
        }

        private void LoadProfileData()
        {
            try
            {
                // Get logged-in staff ID from session
                int loggedInStaffId = Convert.ToInt32(Session["StaffID"]?.ToString());

                string query = @"SELECT staff_id, name, surname, contactNumber, email, 
                            role, hourlyRate, isAvailable 
                            FROM Staff 
                            WHERE staff_id = @StaffId";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StaffId", loggedInStaffId);

                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        if (dt.Rows.Count > 0)
                        {
                            DataRow row = dt.Rows[0];

                            // Display profile information
                            litProfileName.Text = "My Profile - " + row["name"] + " " + row["surname"];
                            litName.Text = row["name"]?.ToString() ?? "";
                            litSurname.Text = row["surname"]?.ToString() ?? "";
                            litEmail.Text = row["email"]?.ToString() ?? "";
                            litPhone.Text = row["contactNumber"]?.ToString() ?? "";
                            litRole.Text = row["role"]?.ToString() ?? "";
                            litHourlyRate.Text = Convert.ToDecimal(row["hourlyRate"]).ToString("F2");

                            bool isAvailable = Convert.ToBoolean(row["isAvailable"]);
                            litAvailability.Text = isAvailable ?
                                "<span class='availability-badge available'>Available</span>" :
                                "<span class='availability-badge not-available'>Not Available</span>";

                            pnlProfile.Visible = true;
                            pnlNoProfile.Visible = false;
                        }
                        else
                        {
                            pnlProfile.Visible = false;
                            pnlNoProfile.Visible = true;
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading profile data: {ex.Message}", "danger");
                pnlProfile.Visible = false;
                pnlNoProfile.Visible = true;
            }
        }

        protected void btnEditProfile_Click(object sender, EventArgs e)
        {
            try
            {
                LoadProfileForEdit();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditProfileModal", "showEditProfileModal();", true);
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading profile for editing: {ex.Message}", "danger");
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            Response.Redirect("Account/Forgot.aspx");
        }

        protected void btnReloadProfile_Click(object sender, EventArgs e)
        {
            LoadProfileData();
        }

        private void LoadProfileForEdit()
        {
            try
            {
                int loggedInStaffId = Convert.ToInt32(Session["LoggedInStaffId"]);

                string query = "SELECT * FROM Staff WHERE staff_id = @StaffId";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StaffId", loggedInStaffId);
                        conn.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Store staff ID
                                hfEditStaffId.Value = loggedInStaffId.ToString();

                                // Load current values into edit form
                                txtEditFirstName.Text = reader["name"]?.ToString() ?? "";
                                txtEditLastName.Text = reader["surname"]?.ToString() ?? "";
                                txtEditEmail.Text = reader["email"]?.ToString() ?? "";
                                txtEditPhone.Text = reader["contactNumber"]?.ToString() ?? "";
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading profile for editing: {ex.Message}", "danger");
            }
        }

        protected void btnSaveProfile_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    if (!string.IsNullOrEmpty(hfEditStaffId.Value))
                    {
                        int staffId = Convert.ToInt32(hfEditStaffId.Value);
                        string enteredEmail = txtEditEmail.Text.Trim();

                        // Step 1: Validate email format first
                        if (!IsValidEmailFormat(enteredEmail))
                        {
                            ShowAlert("Please enter a valid email address format (e.g., user@example.com).", "warning");
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditProfileModal",
                                "setTimeout(function() { showEditProfileModal(); }, 100);", true);
                            return;
                        }

                        // Step 2: Check if email is being used by another user
                        if (IsEmailUsedByOtherUser(enteredEmail, staffId))
                        {
                            ShowAlert("This email address is already registered by another staff member. Please use a different email address.", "warning");
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditProfileModal",
                                "setTimeout(function() { showEditProfileModal(); }, 100);", true);
                            return;
                        }

                        // Step 3: All validations passed, update the profile
                        UpdateProfile(staffId);
                    }
                    else
                    {
                        ShowAlert("Staff ID not found. Please try again.", "danger");
                    }
                }
                catch (Exception ex)
                {
                    ShowAlert($"Error updating profile: {ex.Message}", "danger");
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditProfileModal",
                        "setTimeout(function() { showEditProfileModal(); }, 100);", true);
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditProfileModal",
                    "setTimeout(function() { showEditProfileModal(); }, 100);", true);
            }
        }

        private bool IsEmailUsedByOtherUser(string email, int currentStaffId)
        {
            try
            {
                string query = "SELECT COUNT(*) FROM Staff WHERE email = @Email AND staff_id != @CurrentStaffId";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@Email", email);
                        cmd.Parameters.AddWithValue("@CurrentStaffId", currentStaffId);
                        conn.Open();
                        int count = (int)cmd.ExecuteScalar();
                        return count > 0;
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"Error checking email usage by other users: {ex.Message}");
                return true; // Assume email is used by others if there's an error (to be safe)
            }
        }

        private bool IsValidEmailFormat(string email)
        {
            try
            {
                if (string.IsNullOrWhiteSpace(email))
                    return false;

                // Enhanced email format validation
                var emailRegex = new System.Text.RegularExpressions.Regex(
                    @"^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$",
                    System.Text.RegularExpressions.RegexOptions.IgnoreCase);

                return emailRegex.IsMatch(email);
            }
            catch
            {
                return false;
            }
        }

        private void UpdateProfile(int staffId)
        {
            try
            {
                string query = @"UPDATE Staff SET 
                            name = @Name,
                            surname = @Surname,
                            contactNumber = @ContactNumber,
                            email = @Email
                            WHERE staff_id = @StaffId";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StaffId", staffId);
                        cmd.Parameters.AddWithValue("@Name", txtEditFirstName.Text.Trim());
                        cmd.Parameters.AddWithValue("@Surname", txtEditLastName.Text.Trim());
                        cmd.Parameters.AddWithValue("@ContactNumber", txtEditPhone.Text.Trim());
                        cmd.Parameters.AddWithValue("@Email", txtEditEmail.Text.Trim());

                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowAlert("Profile updated successfully!", "success");
                            LoadProfileData(); // Reload the profile data
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "HideEditProfileModal",
                                "hideEditProfileModal();", true);
                        }
                        else
                        {
                            ShowAlert("No changes were made to your profile.", "warning");
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditProfileModal",
                                "showEditProfileModal();", true);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error updating profile: {ex.Message}", "danger");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditProfileModal",
                    "showEditProfileModal();", true);
            }
        }

        private void ShowAlert(string message, string type)
        {
            pnlAlert.CssClass = $"alert alert-{type} alert-message";
            litAlertMessage.Text = message;
            pnlAlert.Visible = true;

            ScriptManager.RegisterStartupScript(this, this.GetType(), "HideAlert",
                $"setTimeout(function() {{ document.getElementById('{pnlAlert.ClientID}').style.display = 'none'; }}, 5000);", true);
        }
    }
}
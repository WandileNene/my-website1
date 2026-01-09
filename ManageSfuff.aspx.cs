using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class ManageSfuff : System.Web.UI.Page
    {
        public class Staff
        {
            public int StaffId { get; set; }
            public string Name { get; set; }
            public string Surname { get; set; }
            public string ContactNumber { get; set; }
            public string Email { get; set; }
            public string Role { get; set; }
            public decimal HourlyRate { get; set; }
            public bool IsAvailable { get; set; }
            public string Password { get; set; }

            public string FullName => $"{Name} {Surname}";
            public string AvailabilityStatus => IsAvailable ? "Available" : "Not Available";
        }

        private string connectionString = WebConfigurationManager.ConnectionStrings["connString"].ConnectionString;
        public List<Staff> StaffList { get; set; } = new List<Staff>();

        protected void Page_Load(object sender, EventArgs e)
        {
            System.Diagnostics.Debug.WriteLine($"=== PAGE LOAD ===");
            System.Diagnostics.Debug.WriteLine($"IsPostBack: {IsPostBack}");
            if (!IsPostBack)
            {
                System.Diagnostics.Debug.WriteLine("Initial load - binding data");
                BindStaffData();
            }
            else
            {
                System.Diagnostics.Debug.WriteLine("Postback occurred");
            }

            RegisterStaffListToJavaScript();
        }

        private void BindStaffData()
        {
            try
            {
                string query = @"SELECT staff_id, name, surname, contactNumber, email, 
                                role, hourlyRate, isAvailable 
                                FROM Staff";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        conn.Open();
                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        StaffData = dt;

                        StaffList.Clear();
                        foreach (DataRow row in dt.Rows)
                        {
                            StaffList.Add(new Staff
                            {
                                StaffId = Convert.ToInt32(row["staff_id"]),
                                Name = row["name"]?.ToString() ?? "",
                                Surname = row["surname"]?.ToString() ?? "",
                                ContactNumber = row["contactNumber"]?.ToString() ?? "",
                                Email = row["email"]?.ToString() ?? "",
                                Role = row["role"]?.ToString() ?? "",
                                HourlyRate = Convert.ToDecimal(row["hourlyRate"]),
                                IsAvailable = Convert.ToBoolean(row["isAvailable"])
                            });
                        }

                        rptStaff.DataSource = dt;
                        rptStaff.DataBind();
                        pnlNoStaff.Visible = dt.Rows.Count == 0;
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading staff data: {ex.Message}", "danger");
            }
        }

        // ========== ADD STAFF METHODS ==========
        protected void btnAddStaff_Click(object sender, EventArgs e)
        {
            try
            {
                ClearAddModal();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowAddModal", "showAddModal();", true);
            }
            catch (Exception ex)
            {
                ShowAlert($"Error opening add form: {ex.Message}", "danger");
            }
        }

        protected void btnSaveStaff_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    AddNewStaff();
                }
                catch (Exception ex)
                {
                    ShowAlert($"Error saving staff: {ex.Message}", "danger");
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowAddModal", "showAddModal();", true);
                }
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowAddModal", "showAddModal();", true);
            }


        }

        private void AddNewStaff()
        {
            // Check if email already exists
            if (IsEmailExists(txtEmail.Text.Trim(), 0))
            {
                ShowAlert("A staff member with this email already exists.", "warning");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowAddModal", "showAddModal();", true);
                return;
            }

            string query = @"INSERT INTO Staff (name, surname, contactNumber, email, role, hourlyRate, isAvailable, password)
                            VALUES (@Name, @Surname, @ContactNumber, @Email, @Role, @HourlyRate, @IsAvailable, @Password)";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    // Add parameters
                    cmd.Parameters.AddWithValue("@Name", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Surname", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("@ContactNumber", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Role", ddlRoleModal.SelectedValue);
                    cmd.Parameters.AddWithValue("@HourlyRate", decimal.Parse(txtHourlyRate.Text));
                    cmd.Parameters.AddWithValue("@IsAvailable", cbIsAvailable.Checked);
                    cmd.Parameters.AddWithValue("@Password", txtPassword.Text);

                    conn.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        ShowAlert("Staff member added successfully!", "success");
                        BindStaffData();
                        ClearAddModal();
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "HideAddModal", "hideAddModal();", true);
                    }
                    else
                    {
                        ShowAlert("Failed to add staff member.", "warning");
                        ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowAddModal", "showAddModal();", true);
                    }
                }
            }
        }

        private void ClearAddModal()
        {
            txtFirstName.Text = "";
            txtLastName.Text = "";
            txtEmail.Text = "";
            txtPhone.Text = "";
            ddlRoleModal.SelectedIndex = 0;
            txtHourlyRate.Text = "";
            cbIsAvailable.Checked = true;
            txtPassword.Text = "";

            foreach (IValidator validator in Page.Validators)
            {
                validator.IsValid = true;
            }
        }

        // ========== EDIT STAFF METHODS ==========
        // ADD THIS METHOD - Server-side cancel for edit modal
        protected void btnCancelEdit_Click(object sender, EventArgs e)
        {
            ClearEditModal();
            ScriptManager.RegisterStartupScript(this, this.GetType(), "HideEditModal", "hideEditModal();", true);
        }
        protected void btnSaveEditStaff_Click(object sender, EventArgs e)
        {


            // DEBUG: Check which validators are failing
            if (!Page.IsValid)
            {
                System.Diagnostics.Debug.WriteLine("=== VALIDATION ERRORS ===");
                foreach (IValidator validator in Page.Validators)
                {
                    System.Diagnostics.Debug.WriteLine($"Validator: {validator.GetType().Name}, IsValid: {validator.IsValid}");
                    if (validator is BaseValidator baseVal)
                    {
                        System.Diagnostics.Debug.WriteLine($"  Control: {baseVal.ControlToValidate}, Error: {baseVal.ErrorMessage}");
                    }
                }
                System.Diagnostics.Debug.WriteLine("=== END VALIDATION ERRORS ===");
            }


            if (Page.IsValid)
            {
                try
                {
                    if (!string.IsNullOrEmpty(hfEditStaffId.Value))
                    {
                        int staffId = Convert.ToInt32(hfEditStaffId.Value);
                        System.Diagnostics.Debug.WriteLine($"Calling UpdateStaff with ID: {staffId}");
                        UpdateStaff(staffId);
                    }
                    else
                    {
                        System.Diagnostics.Debug.WriteLine("ERROR: hfEditStaffId is empty!");
                        ShowAlert("Staff ID not found. Please try again.", "danger");
                    }
                }
                catch (Exception ex)
                {
                    System.Diagnostics.Debug.WriteLine($"ERROR in btnSaveEditStaff_Click: {ex.Message}");
                    ShowAlert($"Error updating staff: {ex.Message}", "danger");
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditModal",
                        "setTimeout(function() { showEditModal(); }, 100);", true);
                }
            }
            else
            {
                System.Diagnostics.Debug.WriteLine("Page validation failed");
                // If validation failed, keep modal open
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditModal",
                    "setTimeout(function() { showEditModal(); }, 100);", true);
            }
        }

        private void UpdateStaff(int staffId)
        {
            try
            {
                // DEBUG: Check what values we're actually receiving
                System.Diagnostics.Debug.WriteLine("=== SERVER-SIDE VALUES RECEIVED ===");
                System.Diagnostics.Debug.WriteLine($"Staff ID from hidden field: {hfEditStaffId.Value}");
                System.Diagnostics.Debug.WriteLine($"Role selected: {ddlEditRole.SelectedValue}");
                System.Diagnostics.Debug.WriteLine($"Hourly Rate text: {txtEditHourlyRate.Text}");
                System.Diagnostics.Debug.WriteLine($"Is Available checked: {cbEditIsAvailable.Checked}");

                // Validate we have proper values
                if (string.IsNullOrEmpty(ddlEditRole.SelectedValue))
                {
                    System.Diagnostics.Debug.WriteLine("❌ ROLE IS EMPTY!");
                    ShowAlert("Please select a role.", "warning");
                    return;
                }

                if (string.IsNullOrEmpty(txtEditHourlyRate.Text))
                {
                    System.Diagnostics.Debug.WriteLine("❌ HOURLY RATE IS EMPTY!");
                    ShowAlert("Please enter an hourly rate.", "warning");
                    return;
                }

                string query = @"UPDATE Staff SET 
                role = @Role,
                hourlyRate = @HourlyRate,
                isAvailable = @IsAvailable
                WHERE staff_id = @StaffId";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StaffId", staffId);
                        cmd.Parameters.AddWithValue("@Role", ddlEditRole.SelectedValue);
                        cmd.Parameters.AddWithValue("@HourlyRate", decimal.Parse(txtEditHourlyRate.Text));
                        cmd.Parameters.AddWithValue("@IsAvailable", cbEditIsAvailable.Checked);

                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        System.Diagnostics.Debug.WriteLine($"✅ Rows affected: {rowsAffected}");

                        if (rowsAffected > 0)
                        {
                            ShowAlert("Staff work information updated successfully!", "success");
                            BindStaffData();
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "HideEditModal",
                                "hideEditModal();", true);
                        }
                        else
                        {
                            ShowAlert("Staff member not found or no changes made.", "warning");
                            ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditModal",
                                "showEditModal();", true);
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"❌ UPDATE ERROR: {ex.Message}");
                ShowAlert($"Error updating staff: {ex.Message}", "danger");
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditModal",
                    "showEditModal();", true);
            }
        }

        // ========== DIRECT BUTTON CLICK HANDLERS ==========
        protected void btnEdit_Click(object sender, EventArgs e)
        {
            try
            {
                Button btn = (Button)sender;
                int staffId = Convert.ToInt32(btn.CommandArgument);

                System.Diagnostics.Debug.WriteLine($"Edit button clicked - Staff ID: {staffId}");
                System.Diagnostics.Debug.WriteLine($"Page.IsValid: {Page.IsValid}");
                System.Diagnostics.Debug.WriteLine($"Page.IsPostBack: {IsPostBack}");

                //ShowAlert($"Edit button clicked! Staff ID: {staffId}", "info");

                LoadStaffForEdit(staffId);

                // Force the script to execute
                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditModalDebug",
                    "console.log('Script registered for edit modal'); showEditModal();", true);
            }
            catch (Exception ex)
            {

                ShowAlert($"Error loading staff: {ex.Message}", "danger");
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;
            int staffId = Convert.ToInt32(btn.CommandArgument);

            System.Diagnostics.Debug.WriteLine($"Delete button clicked - Staff ID: {staffId}");
            DeleteStaff(staffId);
        }
        private void LoadStaffForEdit(int staffId)
        {
            try
            {
                string query = "SELECT * FROM Staff WHERE staff_id = @StaffId";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StaffId", staffId);
                        conn.Open();

                        using (SqlDataReader reader = cmd.ExecuteReader())
                        {
                            if (reader.Read())
                            {
                                // Store staff ID
                                hfEditStaffId.Value = staffId.ToString();

                                // Personal Information (View Only)
                                litViewFirstName.Text = reader["name"]?.ToString() ?? "";
                                litViewLastName.Text = reader["surname"]?.ToString() ?? "";
                                litViewEmail.Text = reader["email"]?.ToString() ?? "";
                                litViewPhone.Text = reader["contactNumber"]?.ToString() ?? "";

                                // Work Information (Editable)
                                string role = reader["role"]?.ToString() ?? "";
                                if (ddlEditRole.Items.FindByValue(role) != null)
                                {
                                    ddlEditRole.SelectedValue = role;
                                }

                                if (reader["hourlyRate"] != DBNull.Value)
                                {
                                    txtEditHourlyRate.Text = Convert.ToDecimal(reader["hourlyRate"]).ToString("F2");
                                }

                                if (reader["isAvailable"] != DBNull.Value)
                                {
                                    cbEditIsAvailable.Checked = Convert.ToBoolean(reader["isAvailable"]);
                                }

                                // Show modal
                                ScriptManager.RegisterStartupScript(this, this.GetType(), "ShowEditModal",
                                    "showEditModal();", true);
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error loading staff: {ex.Message}", "danger");
            }
        }
        private void ClearEditModal()
        {
            hfEditStaffId.Value = "";

            // Clear view-only personal info
            litViewFirstName.Text = "";
            litViewLastName.Text = "";
            litViewEmail.Text = "";
            litViewPhone.Text = "";

            // Clear editable work info
            ddlEditRole.SelectedIndex = 0;
            txtEditHourlyRate.Text = "";
            cbEditIsAvailable.Checked = true;

            // Clear validation errors
            foreach (IValidator validator in Page.Validators)
            {
                if (validator is BaseValidator baseValidator)
                {
                    if (baseValidator.ControlToValidate.Contains("Edit"))
                    {
                        baseValidator.IsValid = true;
                    }
                }
            }
        }

        // ========== SHARED METHODS ==========
        private bool IsEmailExists(string email, int excludeStaffId)
        {
            string query = "SELECT COUNT(*) FROM Staff WHERE email = @Email AND staff_id != @ExcludeStaffId";

            using (SqlConnection conn = new SqlConnection(connectionString))
            {
                using (SqlCommand cmd = new SqlCommand(query, conn))
                {
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@ExcludeStaffId", excludeStaffId);

                    conn.Open();
                    int count = (int)cmd.ExecuteScalar();
                    return count > 0;
                }
            }
        }

        protected void cvPassword_ServerValidate(object source, ServerValidateEventArgs args)
        {
            args.IsValid = !string.IsNullOrEmpty(args.Value) && args.Value.Length >= 6;
        }

        private void ShowAlert(string message, string type)
        {
            pnlAlert.CssClass = $"alert alert-{type} alert-message";
            litAlertMessage.Text = message;
            pnlAlert.Visible = true;

            ScriptManager.RegisterStartupScript(this, this.GetType(), "HideAlert",
                $"setTimeout(function() {{ document.getElementById('{pnlAlert.ClientID}').style.display = 'none'; }}, 5000);", true);
        }

        protected void btnApplyFilters_Click(object sender, EventArgs e)
        {
            try
            {
                System.Diagnostics.Debug.WriteLine("🎯 APPLY FILTERS CLICKED!");

                string query = @"SELECT staff_id, name, surname, contactNumber, email, 
                        role, hourlyRate, isAvailable 
                        FROM Staff WHERE 1=1";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand())
                    {
                        cmd.Connection = conn;

                        if (!string.IsNullOrEmpty(txtSearch.Text.Trim()))
                        {
                            query += " AND (name LIKE @Search OR surname LIKE @Search OR email LIKE @Search OR role LIKE @Search)";
                            cmd.Parameters.AddWithValue("@Search", $"%{txtSearch.Text.Trim()}%");
                        }

                        if (!string.IsNullOrEmpty(ddlRole.SelectedValue))
                        {
                            query += " AND role = @Role";
                            cmd.Parameters.AddWithValue("@Role", ddlRole.SelectedValue);
                        }

                        if (!string.IsNullOrEmpty(ddlAvailability.SelectedValue))
                        {
                            query += " AND isAvailable = @Available";
                            cmd.Parameters.AddWithValue("@Available", ddlAvailability.SelectedValue == "true");
                        }

                        query += " ORDER BY name, surname";

                        cmd.CommandText = query;
                        conn.Open();

                        SqlDataAdapter da = new SqlDataAdapter(cmd);
                        DataTable dt = new DataTable();
                        da.Fill(dt);

                        System.Diagnostics.Debug.WriteLine($"📊 Filtered results: {dt.Rows.Count} rows");

                        rptStaff.DataSource = dt;
                        rptStaff.DataBind();
                        pnlNoStaff.Visible = dt.Rows.Count == 0;
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine($"❌ FILTER ERROR: {ex.Message}");
                ShowAlert($"Error applying filters: {ex.Message}", "danger");
            }
        }

        protected void btnResetFilters_Click(object sender, EventArgs e)
        {
            System.Diagnostics.Debug.WriteLine("🔄 RESET FILTERS CLICKED!");
            txtSearch.Text = "";
            ddlRole.SelectedIndex = 0;
            ddlAvailability.SelectedIndex = 0;
            BindStaffData();
        }

        private void DeleteStaff(int staffId)
        {
            try
            {
                string query = "DELETE FROM Staff WHERE staff_id = @StaffId";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    using (SqlCommand cmd = new SqlCommand(query, conn))
                    {
                        cmd.Parameters.AddWithValue("@StaffId", staffId);
                        conn.Open();
                        int rowsAffected = cmd.ExecuteNonQuery();

                        if (rowsAffected > 0)
                        {
                            ShowAlert("Staff member deleted successfully!", "success");
                            BindStaffData();
                        }
                        else
                        {
                            ShowAlert("Staff member not found or already deleted.", "warning");
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                ShowAlert($"Error deleting staff: {ex.Message}", "danger");
            }
        }

        private DataTable StaffData
        {
            get { return ViewState["StaffData"] as DataTable; }
            set { ViewState["StaffData"] = value; }
        }

        protected void RegisterStaffListToJavaScript()
        {
            var serializer = new System.Web.Script.Serialization.JavaScriptSerializer();
            string staffListJson = serializer.Serialize(StaffList);
            string script = $"window.staffList = {staffListJson};";
            ScriptManager.RegisterStartupScript(this, this.GetType(), "StaffListData", script, true);
        }



    }
}
using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Text.RegularExpressions;
using System.Web.UI;

namespace MES_M4
{
    public partial class CustomerProfile : System.Web.UI.Page
    {
        private static string verificationCode;
        private string existingPasswordFromDB;

        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!IsPostBack)
            {
                noteRequired.Visible = false;
                // Check if user is logged in
                if (Session["Email"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                // Load customer data
                LoadCustomerData(Session["Email"].ToString());

                // Lock all input fields initially
                SetFieldsEditable(false);

                // Hide Save, Verify buttons
                btnSave.Visible = false;
                btnVerifyEmail.Visible = false;
                rowVerifyCode.Visible = false;
            }
        }
        // 🔸 1. SEND VERIFICATION EMAIL
        protected void btnVerifyEmail_Click(object sender, EventArgs e)
        {
            string emailAddress = txtEmail.Text.Trim();

            if (string.IsNullOrWhiteSpace(emailAddress))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert1",
                    "Swal.fire('Warning!', 'Please enter your email.', 'warning');", true);
                return;
            }

            verificationCode = new Random().Next(100000, 999999).ToString();

            try
            {
                SendVerificationEmail(emailAddress, verificationCode);
                ScriptManager.RegisterStartupScript(this, GetType(), "alert2",
                    $"Swal.fire('Success!', 'Verification code sent to {emailAddress}', 'success');", true);
                rowVerifyCode.Visible = true;
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert3",
                    $"Swal.fire('Error!', 'Error sending email: {ex.Message.Replace("'", "\\'")}', 'error');", true);
            }
        }

        private void SendVerificationEmail(string toEmail, string code)
        {
            string fromEmail = "innovatexmes@gmail.com";
            string password = "fgwipuxzzuktlscv";
            using (MailMessage mail = new MailMessage())
            {
                mail.From = new MailAddress(fromEmail, "InnovateX");
                mail.To.Add(toEmail);
                mail.Subject = "Email Verification - InnovateX";
                mail.Body = $"Your verification code is: {code}";
                mail.IsBodyHtml = false;

                using (SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587))
                {
                    smtp.EnableSsl = true;
                    smtp.DeliveryMethod = SmtpDeliveryMethod.Network;
                    smtp.UseDefaultCredentials = false;
                    smtp.Credentials = new NetworkCredential(fromEmail, password);
                    smtp.Send(mail);
                }
            }
        }

        protected void btnConfirm_Click(object sender, EventArgs e)
        {
            if (txtCode.Text.Trim() == verificationCode)
            {
                ViewState["EmailVerified"] = true;
                ScriptManager.RegisterStartupScript(this, GetType(), "alert4",
                    "Swal.fire('Verified!', '✅ Email verified successfully.', 'success');", true);
            }
            else
            {
                ViewState["EmailVerified"] = false;
                ScriptManager.RegisterStartupScript(this, GetType(), "alert5",
                    "Swal.fire('Error!', '❌ Incorrect code.', 'error');", true);
            }
        }

        // 🔸 3. SAVE USER TO DATABASE
        protected void btnSave_Click(object sender, EventArgs e)
        {
            if (!(ViewState["EmailVerified"] is bool verified) || !verified)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert6",
                    "Swal.fire('Warning!', 'Please verify your email first.', 'warning');", true);
                return;
            }

            string password = txtPassword.Text.Trim();
            string confirmPassword = txtConfirmPassword.Text.Trim();
            string validation = ValidatePassword(password, confirmPassword);
            if (!string.IsNullOrEmpty(validation))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert7",
                    $"Swal.fire('Warning!', '{validation.Replace("'", "\\'")}', 'warning');", true);
                return;
            }

            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["connString"].ConnectionString;
            try
            {
                using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["connString"].ConnectionString))
                using (SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO Customer 
                    (Title, name, surname, idNumber, Citizenship, occupation, telephoneNumber, phoneNumber, emailAddress, streetNumber, streetName, suburb, city, postalCode, province, password, registrationDate) 
                    VALUES 
                    (@Title, @name, @surname, @idNumber, @Citizenship, @occupation, @telephoneNumber, @phoneNumber, @emailAddress, @streetNumber, @streetName, @suburb, @city, @postalCode, @province, @password, @registrationDate)", con))
                {
                    cmd.Parameters.AddWithValue("@Title", ddlTitle.SelectedValue);
                    cmd.Parameters.AddWithValue("@name", txtFirstName.Text.Trim());
                    cmd.Parameters.AddWithValue("@surname", txtLastName.Text.Trim());
                    cmd.Parameters.AddWithValue("@idNumber", txtIDNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@Citizenship", txtCitizenship.Text.Trim());
                    cmd.Parameters.AddWithValue("@occupation", txtOccupation.Text.Trim());
                    cmd.Parameters.AddWithValue("@telephoneNumber", txtTel.Text.Trim());
                    cmd.Parameters.AddWithValue("@phoneNumber", txtCell.Text.Trim());
                    cmd.Parameters.AddWithValue("@emailAddress", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@streetNumber", txtStreetNumber.Text.Trim());
                    cmd.Parameters.AddWithValue("@streetName", txtStreetName.Text.Trim());
                    cmd.Parameters.AddWithValue("@suburb", txtSuburb.Text.Trim());
                    cmd.Parameters.AddWithValue("@city", txtCity.Text.Trim());
                    cmd.Parameters.AddWithValue("@postalCode", txtPostalCode.Text.Trim());
                    cmd.Parameters.AddWithValue("@province", ddlProvince.SelectedValue);
                    if (!string.IsNullOrEmpty(txtPassword.Text.Trim()))
                    {
                        // hash and update password only if user typed one
                        cmd.Parameters.AddWithValue("@password", HashPassword(txtPassword.Text.Trim()));
                    }
                    else
                    {
                        // keep old password
                        cmd.Parameters.AddWithValue("@password", existingPasswordFromDB);
                    }
                    cmd.Parameters.AddWithValue("@registrationDate", DateTime.Now);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                ScriptManager.RegisterStartupScript(this, GetType(), "popup",
                    "Swal.fire('Success!', '✅ Account created successfully!', 'success');", true);

                ClearForm();
                Response.Redirect("Login.aspx");
            }
            catch (Exception ex)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "errorPopup",
                    "Swal.fire('Error!', '❌ Error saving data: " + ex.Message.Replace("'", "\\'") + "', 'error');", true);
            }
        }

        // 🔸 4. PASSWORD VALIDATION
        private string ValidatePassword(string password, string confirmPassword)
        {
            StringBuilder sb = new StringBuilder();

            if (password.Length < 8) sb.AppendLine("• At least 8 characters required.");
            if (!Regex.IsMatch(password, @"[a-z]")) sb.AppendLine("• Must contain lowercase letter.");
            if (!Regex.IsMatch(password, @"[A-Z]")) sb.AppendLine("• Must contain uppercase letter.");
            if (!Regex.IsMatch(password, @"[0-9]")) sb.AppendLine("• Must contain digit.");
            if (!Regex.IsMatch(password, @"[@$!%*?&#^()]")) sb.AppendLine("• Must contain special character.");
            if (password != confirmPassword) sb.AppendLine("• Passwords do not match.");

            return sb.ToString();
        }

        // 🔸 5. HASH PASSWORD
        private string HashPassword(string password)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] hash = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                return BitConverter.ToString(hash).Replace("-", "").ToLower();
            }
        }

        // 🔸 7. CLEAR FORM
        private void ClearForm()
        {
            ddlTitle.SelectedIndex = 0;
            txtFirstName.Text = txtLastName.Text = txtIDNumber.Text = txtCitizenship.Text =
            txtOccupation.Text = txtTel.Text = txtCell.Text = txtEmail.Text =
            txtStreetNumber.Text = txtStreetName.Text = txtSuburb.Text = txtCity.Text =
            txtPostalCode.Text = txtPassword.Text = txtConfirmPassword.Text = "";
            ddlProvince.SelectedIndex = 0;
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            Response.Redirect("LoggedInViewer.aspx");
        }
    

        private void LoadCustomerData(string email)
        {
            string connString = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;
            using (SqlConnection con = new SqlConnection(connString))
            using (SqlCommand cmd = new SqlCommand("SELECT * FROM Customer WHERE emailAddress = @Email", con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    ddlTitle.SelectedValue = reader["Title"].ToString();
                    txtFirstName.Text = reader["name"].ToString();
                    txtLastName.Text = reader["surname"].ToString();
                    txtIDNumber.Text = reader["idNumber"].ToString();
                    txtCitizenship.Text = reader["Citizenship"].ToString();
                    txtOccupation.Text = reader["occupation"].ToString();
                    txtTel.Text = reader["telephoneNumber"].ToString();
                    txtCell.Text = reader["phoneNumber"].ToString();
                    txtEmail.Text = reader["emailAddress"].ToString();
                    txtStreetNumber.Text = reader["streetNumber"].ToString();
                    txtStreetName.Text = reader["streetName"].ToString();
                    txtSuburb.Text = reader["suburb"].ToString();
                    txtCity.Text = reader["city"].ToString();
                    txtPostalCode.Text = reader["postalCode"].ToString();
                    ddlProvince.SelectedValue = reader["province"].ToString();
                    existingPasswordFromDB = reader["password"].ToString();
                }
            }
        }

        private void SetFieldsEditable(bool isEditable)
        {
            ddlTitle.Enabled = isEditable;
            txtFirstName.ReadOnly = !isEditable;
            txtLastName.ReadOnly = !isEditable;
            txtIDNumber.ReadOnly = !isEditable;
            txtCitizenship.ReadOnly = !isEditable;
            txtOccupation.ReadOnly = !isEditable;
            txtTel.ReadOnly = !isEditable;
            txtCell.ReadOnly = !isEditable;
            txtEmail.ReadOnly = !isEditable;
            txtStreetNumber.ReadOnly = !isEditable;
            txtStreetName.ReadOnly = !isEditable;
            txtSuburb.ReadOnly = !isEditable;
            txtCity.ReadOnly = !isEditable;
            txtPostalCode.ReadOnly = !isEditable;
            ddlProvince.Enabled = isEditable;
            txtPassword.ReadOnly = !isEditable;
            txtConfirmPassword.ReadOnly = !isEditable;
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            // Enable editing
            SetFieldsEditable(true);

            // Show Save & Verify buttons
            btnSave.Visible = true;
            btnVerifyEmail.Visible = true;
            noteRequired.Visible = true;
            // Hide Edit button
            btnEdit.Visible = false;
        }
    }
}

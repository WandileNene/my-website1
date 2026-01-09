using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class AddPayment : System.Web.UI.Page
    {
            protected void Page_Load(object sender, EventArgs e)
            {
                if (!IsPostBack)
                {
                    string quotationId = Request.QueryString["quotation_id"];
                    if (string.IsNullOrEmpty(quotationId))
                    {
                        Response.Write("<script>alert('No quotation selected. Please go back and select a quotation.'); window.location='Payment.aspx';</script>");
                        return;
                    }

                    ViewState["QuotationID"] = quotationId;
                }

                string eventTarget = Request["__EVENTTARGET"];
                string eventArgument = Request["__EVENTARGUMENT"];

                if (eventTarget == "yocoPayment")
                {
                    string[] parts = eventArgument.Split('|');
                    string token = parts[0];
                    decimal amount = Convert.ToDecimal(parts[1]);
                    HandleYocoPayment(token, amount);
                }
            }

            private void HandleYocoPayment(string token, decimal amount)
            {
                string message;
                bool success = ProcessYocoPayment(token, amount, out message);

                if (success)
                {
                    // Insert payment record to DB
                    using (var conn = new System.Data.SqlClient.SqlConnection(
                        System.Configuration.ConfigurationManager.ConnectionStrings["connString"].ConnectionString))
                    {
                        var cmd = new System.Data.SqlClient.SqlCommand(
                            "INSERT INTO Payment (amountPaid, paymentDate, paymentMethod, quotation_id) VALUES (@staff_id, @amount, @date, @method, @quotation_id)", conn);
                        cmd.Parameters.AddWithValue("@method", "Card");
                        cmd.Parameters.AddWithValue("@amount", amount);
                        cmd.Parameters.AddWithValue("@date", DateTime.Now);
                        cmd.Parameters.AddWithValue("@quotation_id", int.Parse(ViewState["QuotationID"].ToString()));

                        conn.Open();
                        cmd.ExecuteNonQuery();
                    }

                    Response.Write("<script>alert('Payment successful!'); window.location='AddPayment.aspx?quotation_id=" + ViewState["QuotationID"] + "';</script>");

                }
                else
                {
                    Response.Write("<script>alert('Payment failed: " + message + "');</script>");
                }
            }

            private void HandlePayment()
            {
                try
                {
                    string json = new StreamReader(Request.InputStream).ReadToEnd();
                    dynamic data = JsonConvert.DeserializeObject(json);

                    string paymentMethod = data.paymentMethod;
                    decimal amount = data.amount;
                    int quotationId = data.quotationId;
                    string yocoToken = paymentMethod == "Card" ? data.yocoToken : null;

                    bool paymentSuccess = false;
                    string message = "";

                    // --- 1️⃣ Process Card Payment via Yoco ---
                    if (paymentMethod == "Card" && !string.IsNullOrEmpty(yocoToken))
                    {
                        paymentSuccess = ProcessYocoPayment(yocoToken, amount, out message);
                    }
                    else
                    {
                        paymentSuccess = true;
                        message = "Payment recorded successfully.";
                    }

                    //// --- 2️⃣ Insert payment record if successful ---
                    if (paymentSuccess)
                    {
                        using (var conn = new System.Data.SqlClient.SqlConnection(
                           System.Configuration.ConfigurationManager.ConnectionStrings["connString"].ConnectionString))
                        {
                            var cmd = new System.Data.SqlClient.SqlCommand(
                                "INSERT INTO Payment (amountPaid, paymentDate, paymentMethod, quotation_id) VALUES (@staff_id, @amount, @date, @method, @quotation_id)", conn);
                            cmd.Parameters.AddWithValue("@method", paymentMethod);
                            cmd.Parameters.AddWithValue("@amount", amount);
                            cmd.Parameters.AddWithValue("@date", DateTime.Now);
                            cmd.Parameters.AddWithValue("@quotation_id", int.Parse(ViewState["QuotationID"].ToString()));

                            conn.Open();
                            cmd.ExecuteNonQuery();
                            conn.Close();
                        }
                    }

                    // --- 3️⃣ Return JSON response ---
                    Response.ContentType = "application/json";
                    Response.Write(JsonConvert.SerializeObject(new
                    {
                        success = paymentSuccess,
                        message = message
                    }));
                    Response.End();
                }
                catch (Exception ex)
                {
                    Response.StatusCode = 500;
                    Response.ContentType = "application/json";
                    Response.Write(JsonConvert.SerializeObject(new
                    {
                        success = false,
                        message = "Server error: " + ex.Message
                    }));
                    Response.End();
                }
            }

            //Function to process Yoco card payments
            private bool ProcessYocoPayment(string token, decimal amount, out string message)
            {
                try
                {
                    string secretKey = "sk_live_32dc92da7mE9qNkc19148edb204a"; //Replace with your actual secret key
                    string apiUrl = "https://online.yoco.com/v1/charges";

                    int amountInCents = (int)(amount * 100);

                    var postData = new
                    {
                        token = token,
                        amountInCents = amountInCents,
                        currency = "ZAR"
                    };

                    string jsonData = JsonConvert.SerializeObject(postData);

                    HttpWebRequest request = (HttpWebRequest)WebRequest.Create(apiUrl);
                    request.Method = "POST";
                    request.Headers["Authorization"] = "Basic " + Convert.ToBase64String(Encoding.UTF8.GetBytes(secretKey + ":"));
                    request.ContentType = "application/json";

                    using (var streamWriter = new StreamWriter(request.GetRequestStream()))
                    {
                        streamWriter.Write(jsonData);
                    }

                    var response = (HttpWebResponse)request.GetResponse();
                    using (var reader = new StreamReader(response.GetResponseStream()))
                    {
                        string result = reader.ReadToEnd();
                        dynamic resData = JsonConvert.DeserializeObject(result);

                        if (resData.status == "successful")
                        {
                            message = "Payment successful via Yoco.";
                            return true;
                        }
                        else
                        {
                            message = "Payment failed: " + resData.error;
                            return false;
                        }
                    }
                }
                catch (Exception ex)
                {
                    message = "Error processing payment: " + ex.Message;
                    return false;
                }
            }

            protected void btnConfirmPayment_Click(object sender, EventArgs e)
            {
                try
                {
                    string method = paymentMethod.Value; // because now it's a server control
                    decimal amount;

                    if (!decimal.TryParse(txtAmount.Value, out amount))
                    {
                        Response.Write("<script>alert('Invalid amount entered.');</script>");
                        return;
                    }

                    if (string.IsNullOrEmpty(method))
                    {
                        Response.Write("<script>alert('Please select payment method.');</script>");
                        return;
                    }

                    // Handle EFT or Deposit directly
                    if (method == "Deposit" || method == "EFT" || method == "Cash")
                    {
                        using (var conn = new System.Data.SqlClient.SqlConnection(
                            System.Configuration.ConfigurationManager.ConnectionStrings["connString"].ConnectionString))
                        {
                            var cmd = new System.Data.SqlClient.SqlCommand(
                                "INSERT INTO Payment (amountPaid, paymentDate, paymentMethod, quotation_id) VALUES (@amount, @date, @method, @quotation_id)", conn);
                            cmd.Parameters.AddWithValue("@method", method);
                            cmd.Parameters.AddWithValue("@amount", amount);
                            cmd.Parameters.AddWithValue("@date", DateTime.Now);
                            cmd.Parameters.AddWithValue("@quotation_id", int.Parse(ViewState["QuotationID"].ToString()));

                            conn.Open();
                            cmd.ExecuteNonQuery();
                        }

                        Response.Write("<script>alert('Payment recorded successfully.'); window.location='AddPayment.aspx?quotation_id=" + ViewState["QuotationID"] + "';</script>");

                    }
                    // Card method payment is handled on client via Yoco
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                }
            }

            protected void btnCancel_Click(object sender, EventArgs e)
            {
                Response.Redirect("Payment.aspx");
            }
        }
    }
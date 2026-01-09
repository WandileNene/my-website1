using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace MES_M4
{
    public partial class ManagePayments : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["connString"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadPayments();

        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadPayments();
        }

        private void LoadPayments()
        {
            using (SqlConnection conn = new SqlConnection(connStr))
            {
                string query = @"
            SELECT payment_id, amountPaid, paymentDate, paymentMethod, quotation_id
            FROM Payment
            WHERE (@paymentID = '' OR payment_id = @paymentID)
        ";

                SqlCommand cmd = new SqlCommand(query, conn);

                // Only filter by payment ID
                cmd.Parameters.AddWithValue("@paymentID", txtSearch.Text.Trim());

                conn.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvPayments.DataSource = dt;
                gvPayments.DataBind();
            }
        }

    }
}
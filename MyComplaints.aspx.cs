using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BeCivic
{
    public partial class MyComplaints : Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["dbcs"]?.ConnectionString
                   ?? throw new Exception("Connection string 'dbcs' not found.");
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Session check
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                BindUserComplaints();
            }
        }

        private void BindUserComplaints()
        {
            string currentUser = Session["UserEmail"].ToString();

            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                string query = @"SELECT complaint_id, title, category, location, 
                                        created_at, status, image_path 
                                 FROM complaints 
                                 WHERE user_email = @uEmail 
                                 ORDER BY created_at DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@uEmail", currentUser);

                SqlDataAdapter sda = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                try
                {
                    sda.Fill(dt);

                    gvComplaints.DataSource = dt;   // ✅ IMPORTANT (you missed this)
                    gvComplaints.DataBind();        // ✅ IMPORTANT
                }
                catch (Exception ex)
                {
                    Response.Write("<script>alert('Error: " + ex.Message + "');</script>");
                }
            }
        }

        // 🎯 COLOR ONLY STATUS CELL
        protected void gvComplaints_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                Label lblStatus = (Label)e.Row.FindControl("lblStatus");

                if (lblStatus != null)
                {
                    TableCell cell = (TableCell)lblStatus.Parent;
                    string status = lblStatus.Text.Trim();

                    if (status.Equals("Pending", StringComparison.OrdinalIgnoreCase))
                    {
                        cell.BackColor = System.Drawing.Color.Orange;
                        cell.ForeColor = System.Drawing.Color.White;
                    }
                    else if (status.Equals("In Progress", StringComparison.OrdinalIgnoreCase))
                    {
                        cell.BackColor = System.Drawing.Color.DodgerBlue;
                        cell.ForeColor = System.Drawing.Color.White;
                    }
                    else if (status.Equals("Resolved", StringComparison.OrdinalIgnoreCase))
                    {
                        cell.BackColor = System.Drawing.Color.Green;
                        cell.ForeColor = System.Drawing.Color.White;
                    }
                }
            }
        }
    }
}
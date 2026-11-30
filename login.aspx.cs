using System;
using System.Configuration;
using System.Data.SqlClient;

namespace BeCivic
{
    public partial class Login : System.Web.UI.Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["dbcs"]?.ConnectionString
                   ?? throw new Exception("Connection string 'dbcs' not found.");
        }

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();

            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                lblMsg.Text = "Please enter both email and password.";
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    // ✅ FETCH FULL USER DATA
                    string query = "SELECT full_name, email, role FROM users WHERE email = @email AND password = @password";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.Parameters.AddWithValue("@password", password);

                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        // ✅ STORE SESSION
                        Session["UserEmail"] = reader["email"].ToString();
                        Session["UserName"] = reader["full_name"].ToString();
                        Session["UserRole"] = reader["role"].ToString();

                        string role = reader["role"].ToString();

                        // 🔀 ROLE-BASED REDIRECT
                        if (role == "Admin")
                        {
                            Response.Redirect("AdminDashboard.aspx");
                        }
                        else
                        {
                            Response.Redirect("Home.aspx");
                        }
                    }
                    else
                    {
                        lblMsg.Text = "Invalid Email or Password!";
                    }
                }
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Database Error: " + ex.Message;
            }
        }
    }
}
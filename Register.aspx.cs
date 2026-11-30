using System;
using System.Configuration;
using System.Data.SqlClient;

namespace BeCivic
{
    public partial class Register : System.Web.UI.Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["dbcs"]?.ConnectionString
                   ?? throw new Exception("Connection string 'dbcs' not found.");
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string password = txtPassword.Text.Trim();
            string confirm = txtConfirmPassword.Text.Trim();

            // ❌ Empty field validation
            if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(password))
            {
                ClientScript.RegisterStartupScript(this.GetType(),
                    "toast",
                    "showToast('All fields are required!', 'warning');",
                    true);
                return;
            }

            // ❌ Password mismatch
            if (password != confirm)
            {
                ClientScript.RegisterStartupScript(this.GetType(),
                    "toast",
                    "showToast('Passwords do not match!', 'error');",
                    true);
                return;
            }

            try
            {
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    con.Open();

                    // ❌ Check existing user
                    string checkQuery = "SELECT COUNT(*) FROM users WHERE email = @email";
                    SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                    checkCmd.Parameters.AddWithValue("@email", email);

                    int existingUsers = (int)checkCmd.ExecuteScalar();

                    if (existingUsers > 0)
                    {
                        ClientScript.RegisterStartupScript(this.GetType(),
                            "toast",
                            "showToast('Email already registered!', 'error');",
                            true);
                        return;
                    }

                    // ✅ Insert user
                    string insertQuery = @"INSERT INTO users (full_name, email, password, created_at) 
                                           VALUES (@name, @email, @pass, GETDATE())";

                    SqlCommand cmd = new SqlCommand(insertQuery, con);
                    cmd.Parameters.AddWithValue("@name", name);
                    cmd.Parameters.AddWithValue("@email", email);
                    cmd.Parameters.AddWithValue("@pass", password);

                    cmd.ExecuteNonQuery();

                    // ✅ Success toast + redirect
                    ClientScript.RegisterStartupScript(this.GetType(),
                        "toast",
                        "showToast('Registration successful! Redirecting to login...', 'success');",
                        true);

                    Response.AddHeader("REFRESH", "2;URL=Login.aspx");
                }
            }
            catch (Exception)
            {
                ClientScript.RegisterStartupScript(this.GetType(),
                    "toast",
                    "showToast('Something went wrong. Please try again.', 'error');",
                    true);
            }
        }
    }
}
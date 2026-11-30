using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace BeCivic
{
    public partial class ReportIssue : System.Web.UI.Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["dbcs"]?.ConnectionString
                   ?? throw new Exception("Connection string 'dbcs' not found.");
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security: Redirect to login if user session has expired or is null
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            // 1. VALIDATION
            if (string.IsNullOrWhiteSpace(txtTitle.Text) || string.IsNullOrEmpty(rblCategory.SelectedValue))
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Please fill all required fields!";
                return;
            }

            // 2. DATA PREPARATION
            string title = txtTitle.Text.Trim();
            string category = rblCategory.SelectedValue;
            string description = txtDescription.Text.Trim();
            string location = ddlLocation.SelectedValue;
            string userEmail = Session["UserEmail"].ToString(); // Identifying the user
            string imagePath = "";

            try
            {
                // 3. IMAGE UPLOAD LOGIC
                if (fileUpload.HasFile)
                {
                    string ext = Path.GetExtension(fileUpload.FileName).ToLower();
                    if (ext == ".jpg" || ext == ".jpeg" || ext == ".png")
                    {
                        string fileName = Guid.NewGuid().ToString() + ext;
                        string folder = Server.MapPath("~/Uploads/");
                        if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);

                        fileUpload.SaveAs(Path.Combine(folder, fileName));
                        imagePath = "~/Uploads/" + fileName;
                    }
                }

                // 4. DATABASE INSERT (Including the user link)
                using (SqlConnection con = new SqlConnection(GetConnectionString()))
                {
                    string query = @"INSERT INTO complaints 
                                    (title, category, description, location, image_path, status, created_at, user_email) 
                                    VALUES 
                                    (@title, @category, @description, @location, @image, 'Pending', GETDATE(), @uEmail)";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@title", title);
                    cmd.Parameters.AddWithValue("@category", category);
                    cmd.Parameters.AddWithValue("@description", description);
                    cmd.Parameters.AddWithValue("@location", location);
                    cmd.Parameters.AddWithValue("@image", imagePath);
                    cmd.Parameters.AddWithValue("@uEmail", userEmail); // Tags the complaint

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = "Complaint submitted successfully!";
                ClearForm();
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Error: " + ex.Message;
            }
        }

        private void ClearForm()
        {
            txtTitle.Text = "";
            txtDescription.Text = "";
            ddlLocation.SelectedIndex = 0;
            rblCategory.ClearSelection();
        }
    }
}
using System;

namespace BeCivic
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string currentPage = System.IO.Path.GetFileName(Request.Path);

            // صفحات allowed without login
            if (currentPage == "Login.aspx" || currentPage == "Register.aspx")
            {
                lnkLogin.Visible = true;
                lnkRegister.Visible = true;
                btnLogout.Visible = false;
                lblUser.Text = "";
                return;
            }

            // 🔐 Global Login Check
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            // 👤 Show username
            if (Session["UserName"] != null)
            {
                lblUser.Text = "Welcome, " + Session["UserName"].ToString();
            }

            // 🔁 Toggle Navbar
            lnkLogin.Visible = false;
            lnkRegister.Visible = false;
            btnLogout.Visible = true;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("Login.aspx");
        }
    }
}
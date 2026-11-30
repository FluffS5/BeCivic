using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace BeCivic
{
    public partial class AdminDashboard : Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["dbcs"]?.ConnectionString
                   ?? throw new Exception("Connection string 'dbcs' not found.");
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 ADMIN SECURITY
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadStats();
            }
        }

        private void LoadStats()
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                string query = @"
                SELECT 
                    COUNT(*) AS Total,
                    SUM(CASE WHEN status='Pending' THEN 1 ELSE 0 END) AS Pending,
                    SUM(CASE WHEN status='In Progress' THEN 1 ELSE 0 END) AS Progress,
                    SUM(CASE WHEN status='Resolved' THEN 1 ELSE 0 END) AS Resolved,

                    SUM(CASE WHEN category='Road Damage' THEN 1 ELSE 0 END) AS Road,
                    SUM(CASE WHEN category='Sanitation' THEN 1 ELSE 0 END) AS Sanitation,
                    SUM(CASE WHEN category='Electricity' THEN 1 ELSE 0 END) AS Electricity,
                    SUM(CASE WHEN category='Other' THEN 1 ELSE 0 END) AS Other
                FROM complaints";

                SqlCommand cmd = new SqlCommand(query, con);

                con.Open();
                SqlDataReader reader = cmd.ExecuteReader();

                if (reader.Read())
                {
                    // LABELS
                    lblTotal.Text = reader["Total"]?.ToString() ?? "0";
                    lblPending.Text = reader["Pending"]?.ToString() ?? "0";
                    lblProgress.Text = reader["Progress"]?.ToString() ?? "0";
                    lblResolved.Text = reader["Resolved"]?.ToString() ?? "0";

                    // HIDDEN FIELDS (FOR CHARTS)
                    hfPending.Value = lblPending.Text;
                    hfProgress.Value = lblProgress.Text;
                    hfResolved.Value = lblResolved.Text;

                    hfRoad.Value = reader["Road"]?.ToString() ?? "0";
                    hfSanitation.Value = reader["Sanitation"]?.ToString() ?? "0";
                    hfElectricity.Value = reader["Electricity"]?.ToString() ?? "0";
                    hfOther.Value = reader["Other"]?.ToString() ?? "0";
                }
            }
        }
    }
}
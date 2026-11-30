using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BeCivic
{
    public partial class ManageComplaints : Page
    {
        private string GetConnectionString()
        {
            return ConfigurationManager.ConnectionStrings["dbcs"]?.ConnectionString
                   ?? throw new Exception("Connection string 'dbcs' not found.");
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadCategories();
                LoadComplaints();
            }
        }

        // 🔹 LOAD CATEGORIES
        private void LoadCategories()
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand("SELECT DISTINCT category FROM complaints", con);
                SqlDataReader dr = cmd.ExecuteReader();

                ddlCategoryFilter.DataSource = dr;
                ddlCategoryFilter.DataTextField = "category";
                ddlCategoryFilter.DataValueField = "category";
                ddlCategoryFilter.DataBind();

                ddlCategoryFilter.Items.Insert(0, new ListItem("All", ""));
            }
        }

        // 🔹 LOAD DEFAULT DATA
        private void LoadComplaints()
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                string query = @"SELECT complaint_id, title, category, location, status, created_at 
                                 FROM complaints 
                                 ORDER BY complaint_id DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvManage.DataSource = dt;
                gvManage.DataBind();
            }
        }

        // 🔍 FILTER LOGIC
        protected void btnFilter_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                string query = @"SELECT complaint_id, title, category, location, status, created_at 
                                 FROM complaints WHERE 1=1";

                if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                    query += " AND status = @status";

                if (!string.IsNullOrEmpty(ddlCategoryFilter.SelectedValue))
                    query += " AND category = @category";

                if (!string.IsNullOrEmpty(txtFromDate.Text))
                    query += " AND created_at >= @fromDate";

                if (!string.IsNullOrEmpty(txtToDate.Text))
                    query += " AND created_at <= @toDate";

                if (!string.IsNullOrEmpty(txtSearch.Text))
                    query += " AND (title LIKE @search OR location LIKE @search)";

                SqlCommand cmd = new SqlCommand(query, con);

                if (!string.IsNullOrEmpty(ddlStatusFilter.SelectedValue))
                    cmd.Parameters.AddWithValue("@status", ddlStatusFilter.SelectedValue);

                if (!string.IsNullOrEmpty(ddlCategoryFilter.SelectedValue))
                    cmd.Parameters.AddWithValue("@category", ddlCategoryFilter.SelectedValue);

                if (!string.IsNullOrEmpty(txtFromDate.Text))
                    cmd.Parameters.AddWithValue("@fromDate", txtFromDate.Text);

                if (!string.IsNullOrEmpty(txtToDate.Text))
                    cmd.Parameters.AddWithValue("@toDate", txtToDate.Text);

                if (!string.IsNullOrEmpty(txtSearch.Text))
                    cmd.Parameters.AddWithValue("@search", "%" + txtSearch.Text + "%");

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvManage.DataSource = dt;
                gvManage.DataBind();
            }
        }

        // 🔄 RESET FILTERS
        protected void btnReset_Click(object sender, EventArgs e)
        {
            ddlStatusFilter.SelectedIndex = 0;
            ddlCategoryFilter.SelectedIndex = 0;
            txtFromDate.Text = "";
            txtToDate.Text = "";
            txtSearch.Text = "";

            LoadComplaints();
        }

        protected void gvManage_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string status = DataBinder.Eval(e.Row.DataItem, "status").ToString();

                DropDownList ddl = (DropDownList)e.Row.FindControl("ddlStatus");
                if (ddl != null)
                {
                    ListItem item = ddl.Items.FindByValue(status);
                    if (item != null)
                    {
                        ddl.ClearSelection();
                        item.Selected = true;
                    }
                }
            }
        }

        protected void gvManage_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (!int.TryParse(e.CommandArgument?.ToString(), out int id))
                return;

            using (SqlConnection con = new SqlConnection(GetConnectionString()))
            {
                con.Open();

                if (e.CommandName == "UpdateStatus")
                {
                    GridViewRow row = (GridViewRow)((Control)e.CommandSource).NamingContainer;
                    DropDownList ddl = (DropDownList)row.FindControl("ddlStatus");

                    SqlCommand cmd = new SqlCommand(
                        "UPDATE complaints SET status=@status WHERE complaint_id=@id", con);

                    cmd.Parameters.AddWithValue("@status", ddl.SelectedValue);
                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();

                    lblMsg.Text = "Status updated successfully!";
                    lblMsg.ForeColor = System.Drawing.Color.Green;
                }

                else if (e.CommandName == "DeleteComplaint")
                {
                    SqlCommand cmd = new SqlCommand(
                        "DELETE FROM complaints WHERE complaint_id=@id", con);

                    cmd.Parameters.AddWithValue("@id", id);
                    cmd.ExecuteNonQuery();

                    lblMsg.Text = "Complaint deleted successfully!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }

            LoadComplaints();
        }
    }
}
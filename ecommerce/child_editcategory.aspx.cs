using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace ecommerce
{
    public partial class child_editcategory : System.Web.UI.Page
    {
        Connection_Class obj = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                grid_bind();
            }
            
        }

        
        public void grid_bind()
        {
            string s = "select * from category_table";
            DataSet ds = obj.fn_dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

       
        protected void GridView1_RowEditing1(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            grid_bind();
        }

        protected void GridView1_RowCancelingEdit1(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            grid_bind();
        }

        protected void GridView1_RowUpdating1(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            GridViewRow row = GridView1.Rows[e.RowIndex];
            TextBox txtcat = (TextBox)GridView1.Rows[i].FindControl("txtcat");
            TextBox txtdesc = (TextBox)GridView1.Rows[i].FindControl("txtdesc");
            DropDownList dropdwn = (DropDownList)GridView1.Rows[i].FindControl("dropdwn");
            FileUpload fileupld = (FileUpload)GridView1.Rows[i].FindControl("fileupld");
            string k = "~/category_img/" + fileupld.FileName;
            fileupld.SaveAs(MapPath(k));
            string n = dropdwn.SelectedItem.Text;
            string f = "update category_table set category_name='" + txtcat.Text + "',description='" + txtdesc.Text + "',photo='" + k + "',category_status='"+n+"' where category_id=" + getid + "";
            int m = obj.fn_nonquery(f);
            GridView1.EditIndex = -1;
            grid_bind();
        }
    }
}
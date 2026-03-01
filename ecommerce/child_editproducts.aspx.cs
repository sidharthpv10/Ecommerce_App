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
    public partial class child_editproducts : System.Web.UI.Page
    {
        Connection_Class obj4 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                grid_bind();
            }
        }

        public void grid_bind()
        {
            string s = "select * from product_table";
            DataSet ds = obj4.fn_dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }
        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            GridViewRow rw = GridView1.Rows[e.RowIndex];
            TextBox txtname = (TextBox)GridView1.Rows[i].FindControl("txtname");
            TextBox txtprize = (TextBox)GridView1.Rows[i].FindControl("txtprize");
            TextBox txtspec = (TextBox)GridView1.Rows[i].FindControl("txtspec");
            FileUpload fileupld = (FileUpload)GridView1.Rows[i].FindControl("fileupld");
            string k = "~/product_img/" + fileupld.FileName;
            fileupld.SaveAs(MapPath(k));
            DropDownList dropdwn = (DropDownList)GridView1.Rows[i].FindControl("dropdwn");
            string m = dropdwn.SelectedItem.Text;
            DropDownList dropdwnsts = (DropDownList)GridView1.Rows[i].FindControl("dropdwnsts");
            string n = dropdwnsts.SelectedItem.Text;
            string f = "update product_table set product_name='" + txtname.Text + "',product_prize=" +Convert.ToInt32(txtprize.Text) + ",product_spec='" + txtspec.Text + "',product_photo='" + k + "',stock_qty=" +Convert.ToInt32(m) + ",status='" + n + "' where product_id="+getid+"";
            int j = obj4.fn_nonquery(f);
            GridView1.EditIndex = -1;
            grid_bind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            grid_bind();
            GridViewRow row = GridView1.Rows[e.NewEditIndex];
            DropDownList dropdwn = (DropDownList)row.FindControl("dropdwn");
            if (dropdwn != null)
            {
              for (int i = 0; i <= 100; i++)
              {
                 dropdwn.Items.Add(i.ToString());
              }
                    string currentQty = ((DataRowView)row.DataItem)?["stock_qty"]?.ToString();
                    if (currentQty != null && dropdwn.Items.FindByText(currentQty) != null)
                    {
                        dropdwn.SelectedValue = currentQty;
                    }
            }
            }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            grid_bind();
        }

        }
    }

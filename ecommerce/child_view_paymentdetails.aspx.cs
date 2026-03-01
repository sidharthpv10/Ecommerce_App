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
    public partial class child_view_paymentdetails : System.Web.UI.Page
    {
        Connection_Class obj11 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                grid_bind();
            }
        }
        public void grid_bind()
        {
            string s = "select order_table.order_id,user_table.user_name,product_table.product_name,product_table.product_prize,order_table.order_qty,order_table.subtotal,order_table.order_status,order_table.date from user_table inner join order_table on user_table.user_id=order_table.user_id inner join product_table on order_table.product_id=product_table.product_id where order_table.order_status='paid'";
            DataSet ds = obj11.fn_dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            grid_bind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            grid_bind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            DropDownList dropdwn = (DropDownList)GridView1.Rows[i].FindControl("dropdwn");
            string f = dropdwn.SelectedItem.Text;
            string k = "update order_table set order_status='"+f+"' where order_id=" + getid + "";
            int j = obj11.fn_nonquery(k);
            GridView1.EditIndex = -1;
            grid_bind();
        }
    }
}
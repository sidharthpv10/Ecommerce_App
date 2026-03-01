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
    public partial class child_view_cart : System.Web.UI.Page
    {
        Connection_Class obj8 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fn_join();
            }
        }
        public void fn_join()
        {
            string s = "select product_table.product_name,product_table.product_prize,product_table.stock_qty,cart_table.cart_id,cart_table.quantity,cart_table.subtotal,cart_table.status from product_table join cart_table on product_table.product_id=cart_table.product_id where user_id=" + Session["uid"] + " and cart_table.status=" + 1 + "";
            DataSet ds = obj8.fn_dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            fn_join();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);
            GridViewRow row = GridView1.Rows[i];
            DropDownList dropdwn = (DropDownList)row.FindControl("dropdwn");
            if (dropdwn != null)
            {
                int newQty = Convert.ToInt32(dropdwn.SelectedValue);
                string f = "update cart_table set quantity = " + newQty + ", subtotal = product_table.product_prize * " + newQty + " from cart_table join product_table on cart_table.product_id = product_table.product_id where cart_id = " + getid + "";
                int k = obj8.fn_nonquery(f);
            }

            GridView1.EditIndex = -1;
            fn_join();

        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            fn_join();
        }

        protected void GridView1_RowDeleting(object sender, GridViewDeleteEventArgs e)
        {
            int i = e.RowIndex;
            int id = Convert.ToInt32(GridView1.DataKeys[i].Value);
            string f = "delete from cart_table where cart_id=" + id + "";
            int j = obj8.fn_nonquery(f);
            fn_join();
        }

        protected void GridView1_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow && GridView1.EditIndex == e.Row.RowIndex)
            {
                DropDownList dropdwn = (DropDownList)e.Row.FindControl("dropdwn");
                int stockQty = Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "stock_qty"));
                int currentQty = Convert.ToInt32(DataBinder.Eval(e.Row.DataItem, "quantity"));

                for (int i = 1; i <= stockQty; i++)
                {
                    dropdwn.Items.Add(new ListItem(i.ToString(), i.ToString()));
                }

                if (dropdwn.Items.FindByValue(currentQty.ToString()) != null)
                {
                    dropdwn.SelectedValue = currentQty.ToString();
                }

            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string k = "select product_id from cart_table where user_id=" + Session["uid"] + " and status=" + 1 + "";
            SqlDataReader dr = obj8.fn_reader(k);
            List<int> listproduct = new List<int>();
            while (dr.Read())
            {
                listproduct.Add(Convert.ToInt32(dr["product_id"].ToString()));
            }
            foreach(int i in listproduct)
            {
                string l = "select * from cart_table where product_id=" + i + " and user_id=" + Session["uid"] + " and status=" + 1 + "";
                SqlDataReader dr1 = obj8.fn_reader(l);
                int quantity = 0;
                int sub_total = 0;
                while (dr1.Read())
                {
                    quantity = Convert.ToInt32(dr1["quantity"].ToString());
                    sub_total = Convert.ToInt32(dr1["subtotal"].ToString());
                }
                string m = "insert into order_table values(" + Session["uid"] + "," + i + "," + quantity + "," + sub_total + ",'ordered','" + DateTime.Now.ToString("yyyy-MM-dd") + "')";
                int a = obj8.fn_nonquery(m);
                if (a == 1)
                {
                    string n = "update cart_table set status=" + 0 + " where product_id=" + i + " and user_id=" + Session["uid"] + "";
                    int j = obj8.fn_nonquery(n);
                    if (j == 1)
                    {
                        continue;
                           
                    }
                    else
                    {
                        Label5.Visible = true;
                        Label5.Text = "Invalid";
                    }
                }

            }

            string f = "select sum(subtotal) from order_table where user_id=" + Session["uid"] + " and order_status='ordered'";
            string g = obj8.fn_linear(f);
            int grand_totl = Convert.ToInt32(g);
            string h = "insert into bill_table values(" + Session["uid"] + "," + grand_totl + ",'" + DateTime.Now.ToString("yyyy-MM-dd") + "')";
            int p = obj8.fn_nonquery(h);
            if (p == 1)
            {
                foreach(int i in listproduct)
                {
                    string q = "update order_table set order_status='purchased' where user_id=" + Session["uid"] + " and product_id=" + i + "";
                    int r = obj8.fn_nonquery(q);
                }
                Response.Redirect("child_bill_page.aspx");
            }

            
        }
    }
}
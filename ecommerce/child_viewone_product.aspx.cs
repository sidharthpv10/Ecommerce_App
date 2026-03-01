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
    public partial class child_viewone_product : System.Web.UI.Page
    {
        Connection_Class obj7 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                datalistbind();

            }
        }
        public void datalistbind()
        {
            string s = "select * from product_table where status='Available' and product_id=" + Session["proid"] + "";
            SqlDataReader dr = obj7.fn_reader(s);
            while (dr.Read())
            {
                ImageButton1.ImageUrl = dr["product_photo"].ToString();
                lablname.Text = dr["product_name"].ToString();
                lablprize.Text = dr["product_prize"].ToString();
                Session["pro_price"] = Convert.ToInt32(dr["product_prize"].ToString());
                labldesc.Text = dr["product_spec"].ToString();
                int prostock = Convert.ToInt32(dr["stock_qty"].ToString());
                for(int i = 1; i <= prostock; i++)
                {
                    DropDownList1.Items.Add(new ListItem(i.ToString(), i.ToString()));
                }
                DropDownList1.DataBind();
            }
            
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("child_usrinterface.aspx");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            Response.Redirect("child_view_cart.aspx");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            
                int proqty = Convert.ToInt32(DropDownList1.SelectedItem.Value);
                int subtotal = proqty * Convert.ToInt32(Session["pro_price"]);
                string k = "select count(cart_id) from cart_table where user_id=" + Session["uid"] + " and product_id=" + Session["proid"] + " and status=" + 1 + "";
                string c=obj7.fn_linear(k);
                 if (c == "1")
                 {
                    Label1.Text = "Item Already Added To Cart";
                 }
                 else
                  {
                string s = "insert into cart_table values(" + Convert.ToInt32(Session["uid"]) + "," + Convert.ToInt32(Session["proid"]) + "," + proqty + "," + subtotal + "," + 1 + ")";
                int i = obj7.fn_nonquery(s);
                    if (i == 1)
                    {
                        Label1.Visible = true;
                        Label1.Text = "Inserted";
                    }
                 }
              
            
            
        }
    }
}
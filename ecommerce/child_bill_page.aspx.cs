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
    public partial class child_bill_page : System.Web.UI.Page
    {
        Connection_Class obj9 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string s = "SELECT dbo.product_table.product_name, dbo.product_table.product_prize, dbo.order_table.order_qty, dbo.order_table.subtotal, dbo.order_table.order_status, dbo.order_table.date, dbo.bill_table.grand_total " +
           "FROM dbo.product_table " +
           "INNER JOIN dbo.order_table ON dbo.product_table.product_id = dbo.order_table.product_id " +
           "INNER JOIN dbo.user_table ON dbo.user_table.user_id = dbo.order_table.user_id " +
           "CROSS JOIN dbo.bill_table " +
           "WHERE dbo.user_table.user_id = " + Session["uid"] + " AND dbo.order_table.order_status = 'purchased'";
                DataSet ds = obj9.fn_dataset(s);
                GridView1.DataSource = ds;
                GridView1.DataBind();
                string f = "SELECT dbo.user_table.user_name, dbo.bill_table.grand_total FROM dbo.user_table INNER JOIN dbo.order_table ON dbo.user_table.user_id = dbo.order_table.user_id CROSS JOIN dbo.bill_table where dbo.user_table.user_id=" + Session["uid"] + " and dbo.order_table.order_status='purchased'";
                SqlDataReader dr = obj9.fn_reader(f);
                while (dr.Read())
                {
                    Label3.Text = dr["user_name"].ToString();
                    int grandtotal = Convert.ToInt32(dr["grand_total"]);
                    Label4.Text = grandtotal.ToString();
                    Session["grandtotal"] = grandtotal;
                }
            }
            
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("child_accountpage.aspx");
        }
    }
}
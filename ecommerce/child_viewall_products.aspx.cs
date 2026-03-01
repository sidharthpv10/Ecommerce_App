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
    public partial class child_product_one : System.Web.UI.Page
    {
        Connection_Class obj6 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                datalistbind();
            }
        }
        public void datalistbind()
        {
            string s = "select * from product_table where status='Available' and category_id=" + Session["catid"] + "";
            DataSet ds = obj6.fn_dataset(s);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["proid"] = id;
            Response.Redirect("child_viewone_product.aspx");
        }

        protected void lnkbtnname_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["proid"] = id;
            Response.Redirect("child_viewone_product.aspx");
        }
    }
}
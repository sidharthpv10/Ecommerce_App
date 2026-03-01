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
    public partial class child_usrinterface : System.Web.UI.Page
    {
        Connection_Class obj5 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                datalist_bind();
            }
        }
        public void datalist_bind()
        {
            string s = "select * from category_table where category_status='Active'";
            DataSet ds = obj5.fn_dataset(s);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void ImageButton1_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["catid"] = id;
            Response.Redirect("child_viewall_products.aspx");
        }

        protected void linkbtnname_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["catid"] = id;
            Response.Redirect("child_viewall_products.aspx");
        }

        protected void linkbtndesc_Command(object sender, CommandEventArgs e)
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Session["catid"] = id;
            Response.Redirect("child_viewall_products.aspx");
        }
    }
}
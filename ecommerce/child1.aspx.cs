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
    public partial class child1 : System.Web.UI.Page
    {
        Connection_Class obj2 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "select count(reg_id) from login_table where email='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
            string f = obj2.fn_linear(s);
            if (f == "1")
            {
                string k = "select reg_id from login_table where email='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
                string id = obj2.fn_linear(k);
                Session["uid"] = id;

                string log = "select log_type from login_table where reg_id=" + Session["uid"] + "";
                string type = obj2.fn_linear(log);
                if (type == "admin")
                {
                    Response.Redirect("child_adminterface.aspx");
                }
                else if (type == "user")
                {
                    Response.Redirect("child_usrinterface.aspx");
                }
            }
            else
            {
                Label3.Text = "invalid";
            }
        }

        protected void linkbtnadmin_Click(object sender, EventArgs e)
        {
            Response.Redirect("reg_childpage.aspx");
        }

        protected void linkbtnusr_Click(object sender, EventArgs e)
        {
            Response.Redirect("reg_userchild.aspx");
        }
    }
}
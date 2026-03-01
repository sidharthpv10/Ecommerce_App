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
    public partial class child_feedbackpage : System.Web.UI.Page
    {
        Connection_Class obj12 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "insert into feedbackmsg_table values(" + Session["uid"] + ",'" + TextBox1.Text + "','null','" + DateTime.Now.ToString("yyyy-MM-dd") + "','send')";
            int i = obj12.fn_nonquery(s);
            if (i == 1)
            {
                Label1.Visible = true;
                Label1.Text = "Thank You For Your Feedback";
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("child_usrinterface.aspx");
        }
    }
}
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
    public partial class reg_userchild : System.Web.UI.Page
    {
        Connection_Class obj = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "select max(reg_id) from login_table";
            string f = obj.fn_linear(s);
            int maxregid = 0;
            if (f == "")
            {
                maxregid = 1;
            }
            else
            {
                int newregid = Convert.ToInt32(f);
                maxregid = newregid + 1;
            }
            string insusr = "insert into user_table values("+maxregid+",'" + TextBox1.Text + "','" + TextBox3.Text + "'," + TextBox2.Text + "," + TextBox4.Text + ",'active')";
            int i = obj.fn_nonquery(insusr);
            if (i == 1)
            {
                string inslog = "insert into login_table values(" + maxregid + ",'" + TextBox5.Text + "','" + TextBox6.Text + "','user')";
                int j = obj.fn_nonquery(inslog);
                if (i == 1 && j == 1)
                {
                    Label8.Visible = true;
                    Label8.Text = "Registered Successfully";
                }
            }
        }
    }
}
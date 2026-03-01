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
    public partial class reg_childpage : System.Web.UI.Page
    {
        Connection_Class obj1 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s = "select max(reg_id) from login_table";
            string f = obj1.fn_linear(s);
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
            string insad = "insert into admin_table values(" + maxregid + ",'" + TextBox1.Text + "'," + TextBox2.Text + ",'" + TextBox3.Text + "')";
            int i = obj1.fn_nonquery(insad);
            if (i == 1)
            {
                string inslog = "insert into login_table values(" + maxregid + ",'" + TextBox4.Text + "','" + TextBox5.Text + "','admin')";
                int j = obj1.fn_nonquery(inslog);
                if (i == 1 && j == 1)
                {
                    Label10.Visible = true;
                    Label10.Text = "Registered Successfully";
                }
            }
        }
    }
}
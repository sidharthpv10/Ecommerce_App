using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ecommerce
{
    public partial class child_addcategory : System.Web.UI.Page
    {
        Connection_Class obj3 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string p = "~/category_img/" + FileUpload1.FileName;
            FileUpload1.SaveAs(MapPath(p));
            string s = "insert into category_table values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + p + "','Active')";
            int i = obj3.fn_nonquery(s);
            if (i == 1)
            {
                Label4.Visible = true;
                Label4.Text = "inserted";
            }
        }

        protected void CustomValidator1_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (FileUpload1.HasFile)
            {
                args.IsValid = true;
            }
            else
            {
                args.IsValid = false;
            }
        }
    }
}
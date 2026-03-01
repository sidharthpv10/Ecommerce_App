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
    public partial class child_accountpage : System.Web.UI.Page
    {
        Connection_Class obj10 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                MultiView1.SetActiveView(View1);

            }
           
        }

        protected void TextBox2_TextChanged(object sender, EventArgs e)
        {
            Page.Validate("accval");
            if (Page.IsValid)
            {
                string str = "select count(account_id) from accounts_table where account_number=" + TextBox2.Text + "";
                string j = obj10.fn_linear(str);
                if (j == "1")
                {
                    Label6.Visible = true;
                    Label6.Text = "Account Number Already Exists";
                }
            }
           
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
           
            string k = DropDownList1.SelectedItem.Text;
            string l = DropDownList2.SelectedItem.Text;
            string s = "insert into accounts_table values(" + Session["uid"] + ",'" + k + "','" + l + "'," + Convert.ToInt32(TextBox2.Text) + "," + Convert.ToInt32(TextBox3.Text) + ")";
            int i = obj10.fn_nonquery(s);
            if (i == 1)
            {
                Label5.Visible = true;
                Label5.Text = "Account Added Successfully";
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            MultiView1.SetActiveView(View2);
            string k = "select account_number from accounts_table where user_id=" + Session["uid"] + "";
            DataSet ds = obj10.fn_dataset(k);
            DropDownList3.DataSource = ds;
            DropDownList3.DataTextField = "account_number"; 
            DropDownList3.DataValueField = "account_number";
            DropDownList3.DataBind();
            DropDownList3.Items.Insert(0, "--select--");

        }

        protected void DropDownList3_SelectedIndexChanged(object sender, EventArgs e)
        {
            string f = "select bank_name from accounts_table where account_number=" + DropDownList3.SelectedItem.Value + "";
            SqlDataReader dr = obj10.fn_reader(f);
            while (dr.Read())
            {
                Label8.Visible = true;
                Label8.Text = dr["bank_name"].ToString();
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            ServiceReference2.ServiceClient ob = new ServiceReference2.ServiceClient();
            string bal = ob.bal_check(DropDownList3.SelectedItem.Value);
            int grandtotal =Convert.ToInt32(Session["grandtotal"]);
            int bank_balance = Convert.ToInt32(bal);
            if (bank_balance > grandtotal)
            {
                Label9.Visible = true;
                Label9.Text = "Payment Successful";
                bank_balance = bank_balance - grandtotal;
                int updatebal = ob.bal_update(Convert.ToInt32(DropDownList3.SelectedItem.Value), bank_balance, Convert.ToInt32(Session["uid"]));
                string j = "select product_id from order_table where user_id=" + Session["uid"] + " and order_status='purchased'";
                SqlDataReader dr = obj10.fn_reader(j);
                List<int> listproduct = new List<int>();
                while (dr.Read())
                {
                    listproduct.Add(Convert.ToInt32(dr["product_id"].ToString()));
                }
                foreach (int i in listproduct)
                {
                    string k = "update order_table set order_status='paid' where product_id=" + i + " and user_id=" + Session["uid"] + " and order_status='purchased'";
                    int l = obj10.fn_nonquery(k);
                    if (l == 1)
                    {
                        string t = "select stock_qty from product_table where product_id=" + i + "";
                        string u = obj10.fn_linear(t).ToString();
                        int total_stock = Convert.ToInt32(u);

                        string m = "select order_qty from order_table where user_id=" + Session["uid"] + " and product_id=" + i + "";
                        string n = obj10.fn_linear(m).ToString();
                        int quantity = Convert.ToInt32(n);

                        int new_stock = total_stock - quantity;
                        string v = "update product_table set stock_qty=" + new_stock + " where product_id=" + i + "";
                        int w = obj10.fn_nonquery(v);
                        if (w == 1)
                        {
                            Response.Redirect("child_feedbackpage.aspx");
                        }
                    }
                }
            }
            else
            {
                Label9.Visible = true;
                Label9.Text = "Insufficient Balance";
            }
            
        }
    }
}
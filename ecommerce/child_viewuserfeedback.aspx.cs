using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Net.Mail;
using System.Text;

namespace ecommerce
{
    public partial class child_viewuserfeedback : System.Web.UI.Page
    {
        Connection_Class obj13 = new Connection_Class();
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                grid_bind();
            }
        }
        public void grid_bind()
        {
            string s = "select feedbackmsg_table.feedback_id,user_table.user_name,feedbackmsg_table.feedback_message,feedbackmsg_table.reply_message,feedbackmsg_table.date,login_table.email from user_table inner join feedbackmsg_table on user_table.user_id=feedbackmsg_table.user_id inner join login_table on feedbackmsg_table.user_id=login_table.reg_id where feedbackmsg_table.feedback_status='send'";
            DataSet ds = obj13.fn_dataset(s);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowEditing(object sender, GridViewEditEventArgs e)
        {
            GridView1.EditIndex = e.NewEditIndex;
            grid_bind();
        }

        protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
        {
            int i = e.RowIndex;
            int getid = Convert.ToInt32(GridView1.DataKeys[i].Value);         
            Session["feedback_id"] = getid;
            Panel1.Visible = true;
            string f = "SELECT dbo.user_table.user_name, dbo.login_table.email FROM dbo.user_table inner join dbo.login_table on user_table.user_id=login_table.reg_id inner join feedbackmsg_table on login_table.reg_id=feedbackmsg_table.user_id where feedbackmsg_table.feedback_status='send'";
            SqlDataReader dr = obj13.fn_reader(f);
            while (dr.Read())
            {
                txtusrname.Text = dr["user_name"].ToString();
                TextBox2.Text = dr["email"].ToString();
            }
            string k = "SELECT dbo.admin_table.name, dbo.login_table.email FROM dbo.login_table inner join dbo.admin_table on login_table.reg_id=admin_table.admin_id where admin_table.admin_id=" + Session["uid"] + "";
            SqlDataReader dr1 = obj13.fn_reader(k);
            while (dr1.Read())
            {
                TextBox3.Text = dr1["name"].ToString();
                TextBox4.Text = dr1["email"].ToString();
            }
        }

        protected void GridView1_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
        {
            GridView1.EditIndex = -1;
            grid_bind();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            SendEmail2(TextBox3.Text, TextBox4.Text, "lhfz deiy ujuh rwph", txtusrname.Text, TextBox2.Text, TextBox5.Text, TextBox6.Text);
            string l = "update feedbackmsg_table set reply_message='" + TextBox6.Text + "' where feedback_id=" + Session["feedback_id"] + "";
            int j = obj13.fn_nonquery(l);
            if (j == 1)
            {
                Label7.Visible = true;
                Label7.Text = "Message Sent.";
                grid_bind();
            }
        }
        public static void SendEmail2(string yourName, string yourGmailUserName, string yourGmailPassword, string toName, string toEmail, string subject, string body)

        {
            string to = toEmail; //To address    
            string from = yourGmailUserName; //From address    
            MailMessage message = new MailMessage(from, to);

            string mailbody = body;
            message.Subject = subject;
            message.Body = mailbody;
            message.BodyEncoding = Encoding.UTF8;
            message.IsBodyHtml = true;
            SmtpClient client = new SmtpClient("smtp.gmail.com", 587); //Gmail smtp    
            System.Net.NetworkCredential basicCredential1 = new
            System.Net.NetworkCredential(yourGmailUserName, yourGmailPassword);
            client.EnableSsl = true;
            client.UseDefaultCredentials = true;
            client.Credentials = basicCredential1;
            try
            {
                client.Send(message);
            }

            catch (Exception ex)
            {
                throw ex;
            }
        }

    }
}
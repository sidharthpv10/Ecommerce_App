using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.Serialization;
using System.ServiceModel;
using System.ServiceModel.Web;
using System.Text;
using System.Data;
using System.Data.SqlClient;

// NOTE: You can use the "Rename" command on the "Refactor" menu to change the class name "Service" in code, svc and config file together.
public class Service : IService
{
	SqlConnection con = new SqlConnection(@"server=LAPTOP-USLUAF59\SQLEXPRESS;database=ecommerce_app;integrated security=true");
	public string bal_check(string account)
    {
		string s = "select balance_amount from accounts_table where account_number=" + account + "";
		SqlCommand cmd = new SqlCommand(s, con);
		con.Open();
		SqlDataReader dr = cmd.ExecuteReader();
		string bal = "";
		while(dr.Read())
        {
			bal = dr["balance_amount"].ToString();
        }
		con.Close();
		return bal;
    }
	public int bal_update(int account, int bal, int userid)
    {
		string f = "update accounts_table set balance_amount=" + bal + " where account_number=" + account + " and user_id=" + userid + "";
		SqlCommand cmd = new SqlCommand(f, con);
		con.Open();
		int i = cmd.ExecuteNonQuery();
		con.Close();
		return i;
    }
	public string GetData(int value)
	{
		return string.Format("You entered: {0}", value);
	}

	public CompositeType GetDataUsingDataContract(CompositeType composite)
	{
		if (composite == null)
		{
			throw new ArgumentNullException("composite");
		}
		if (composite.BoolValue)
		{
			composite.StringValue += "Suffix";
		}
		return composite;
	}
}

using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Data;
using DevExpress.XtraReports.UI;
using DevExpress.XtraPrinting.Preview;
using System.Drawing.Printing;

namespace BIIS_PORTAL.swp
{
    public partial class swpapproval : System.Web.UI.Page
    {
        
        protected void Page_Load(object sender, EventArgs e)
        {
            ListBoxColumn location = new ListBoxColumn("LOCATION_NAME");
            ListBoxColumn ipaddress = new ListBoxColumn("IP_ADDRESS");
            ListBoxColumn username = new ListBoxColumn("USERNAME");
            ListBoxColumn password = new ListBoxColumn("PASSWORD");

            ipaddress.Visible = false;
            username.Visible = false;
            password.Visible = false;

            cmbports.Columns.Add(location);
            cmbports.Columns.Add(ipaddress);
            cmbports.Columns.Add(username);
            cmbports.Columns.Add(password);

            SqlDataSource sqlgrid = new SqlDataSource();

            if (IsCallback)
            {
                sqlgrid.ConnectionString = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", cmbports.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), cmbports.SelectedItem.GetFieldValue("PASSWORD").ToString(), cmbports.SelectedItem.GetFieldValue("USERNAME").ToString()); ;
                sqlgrid.ProviderName = "Oracle.DataAccess.Client";
                sqlgrid.SelectCommand = "SELECT A.APPLIC_ID, B.LASTNAME, B.FIRSTNAME, B.MIDDLENAME, B.BDATE, B.GENDER, B.CTRY_CITZ, C.VALIDFROM, C.VALIDUNTIL, D.PET_NAME, D.REP_NAME FROM APPLIC_MSTR A INNER JOIN PROFILE_MSTR B ON A.PROFILE_ID = B.PROFILE_ID INNER JOIN RECOMMENDATION C ON A.APPLIC_ID = C.APPLIC_ID INNER JOIN PETITIONER D ON A.APPLIC_ID = D.APPLIC_ID INNER JOIN ORMISC E ON A.APPLIC_ID = E.APPLIC_ID WHERE TRUNC(E.MORDATE) >= TRUNC(SYSDATE, 'MM') AND A.APPLIC_CODE IN('050','051') AND A.STATUS_CODE = '061'";
                gridmain.DataSource = sqlgrid;
                gridmain.DataBind();
            }
        }
        protected void cbpmain_Callback(object sender, CallbackEventArgsBase e)
        {

        }

        protected void cbpprint_Callback(object sender, CallbackEventArgsBase e)
        {
            List<object> selectedvalues = gridmain.GetSelectedFieldValues(new string[] { "APPLIC_ID", "LASTNAME", "FIRSTNAME", "BDATE", "GENDER", "PET_NAME", "VALIDFROM", "VALIDUNTIL" });
            Session["swpapproval"] = selectedvalues;
            string applicid = "";

            if (tbcallback.Text == "approve")
            {
                if (selectedvalues.Count > 0)
                {
                    foreach (object[] row in selectedvalues)
                    {
                        applicid = String.Format("{0}, '{1}'", applicid, row[0].ToString());
                    }
                    applicid = applicid.Substring(2);

                    string connectionstring = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", cmbports.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), cmbports.SelectedItem.GetFieldValue("PASSWORD").ToString(), cmbports.SelectedItem.GetFieldValue("USERNAME").ToString());
                    using (OracleConnection dbconnect = new OracleConnection(connectionstring))
                    {
                        string dbcommandstring = String.Format("UPDATE APPLIC_MSTR SET STATUS_CODE = '067' WHERE APPLIC_ID IN ({0})", applicid);
                        using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                        {
                            dbconnect.Open();
                            dbcommand.ExecuteNonQuery();
                            dbconnect.Close();
                        }
                    }
                    approvalinsert("APPROVED", selectedvalues);
                }
            }
            else if (tbcallback.Text == "disapprove")
            {
                if (selectedvalues.Count > 0)
                {
                    foreach (object[] row in selectedvalues)
                    {
                        applicid = String.Format("{0}, '{1}'", applicid, row[0].ToString());
                    }
                    applicid = applicid.Substring(2);

                    string connectionstring = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", cmbports.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), cmbports.SelectedItem.GetFieldValue("PASSWORD").ToString(), cmbports.SelectedItem.GetFieldValue("USERNAME").ToString());
                    using (OracleConnection dbconnect = new OracleConnection(connectionstring))
                    {
                        string dbcommandstring = String.Format("UPDATE APPLIC_MSTR SET STATUS_CODE = '090' WHERE APPLIC_ID IN ({0})", applicid);
                        using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                        {
                            dbconnect.Open();
                            dbcommand.ExecuteNonQuery();
                            dbconnect.Close();
                        }
                    }
                }
                approvalinsert("DISAPPROVED", selectedvalues);
            }
        }

        private void approvalinsert(string action, List<object> selectedvalues)
        {
            string connectionstring = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", cmbports.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), cmbports.SelectedItem.GetFieldValue("PASSWORD").ToString(), cmbports.SelectedItem.GetFieldValue("USERNAME").ToString());
            using (OracleConnection dbconnect = new OracleConnection(connectionstring))
            {
                string dbcommandstring;
                foreach (object[] row in selectedvalues)
                {
                    dbcommandstring = "INSERT INTO APPROVAL(APPLIC_ID, USER_ID, APPRVD_BY, ACTION, DATEPRPD, DATEACTION, VALIDFROM, VALIDUNTIL, STATUS, DATE_ENCODED, TIME_ENCODED) VALUES(:APPLIC_ID, :USER_ID, :APPRVD_BY, :ACTION, :DATEPRPD, :DATEACTION, :VALIDFROM, :VALIDUNTIL, :STATUS, :DATE_ENCODED, :TIME_ENCODED)";
                    using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                    {
                        dbcommand.Parameters.Add("APPLIC_ID", row[0].ToString());
                        dbcommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                        dbcommand.Parameters.Add("APPRVD_BY", currentboc());
                        dbcommand.Parameters.Add("ACTION", action);
                        dbcommand.Parameters.Add("DATEPRPD", DateTime.Now);
                        dbcommand.Parameters.Add("DATEACTION", DateTime.Now);
                        dbcommand.Parameters.Add("VALIDFROM", DateTime.Parse(row[6].ToString()));
                        dbcommand.Parameters.Add("VALIDUNTIL", DateTime.Parse(row[7].ToString()));
                        dbcommand.Parameters.Add("STATUS", "1");
                        dbcommand.Parameters.Add("DATE_ENCODED", DateTime.Now);
                        dbcommand.Parameters.Add("TIME_ENCODED", DateTime.Now.ToString("HH:mm"));
                        dbconnect.Open();
                        dbcommand.ExecuteNonQuery();
                        dbconnect.Close();
                    }
                }
               
            }
        }

        private string currentboc()
        {
            string bocid = "0";
            string connectionstring = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", cmbports.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), cmbports.SelectedItem.GetFieldValue("PASSWORD").ToString(), cmbports.SelectedItem.GetFieldValue("USERNAME").ToString());
            using (OracleConnection dbconnect = new OracleConnection(connectionstring))
            {
                string dbcommandstring = "SELECT * FROM BOC_MSTR WHERE COMMISSIONER = '1'";

                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbconnect.Open();
                    using (OracleDataReader dbReader = dbcommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            bocid = dbReader[0].ToString();
                        }
                    }
                    dbconnect.Close();
                }
            }
            return bocid;
        }
    }
}
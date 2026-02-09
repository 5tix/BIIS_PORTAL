using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.RA9225
{
    public partial class document_requests : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string ragroup = checkUserGroup();
            if (ragroup == "1BD50F0BC0E240ABB656D1EB5198866C")//isrecordssection
            {
                (gvmain.Columns["bsicol"] as GridViewColumn).Visible = false;
                (gvmain.Columns["drvscol"] as GridViewColumn).Visible = true;
                (gvmain.Columns["recordscol"] as GridViewColumn).Visible = true;
            }
            else if (ragroup == "3AB9EEBC38314FB89283D170193DAEC3")//isbsi
            {
                (gvmain.Columns["bsicol"] as GridViewColumn).Visible = true;
                (gvmain.Columns["drvscol"] as GridViewColumn).Visible = false;
                (gvmain.Columns["recordscol"] as GridViewColumn).Visible = false;
            }
            else
            {
                (gvmain.Columns["bsicol"] as GridViewColumn).Visible = false;
                (gvmain.Columns["drvscol"] as GridViewColumn).Visible = false;
                (gvmain.Columns["recordscol"] as GridViewColumn).Visible = false;
            }
        }

        private string checkUserGroup()
        {
            bool isRecords = false;
            string userGroupsID = "";
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT USER_GROUPS_ID FROM USER_GROUPS_ASSIGN WHERE USER_GROUPS_ID IN ('3AB9EEBC38314FB89283D170193DAEC3', '1BD50F0BC0E240ABB656D1EB5198866C') AND USER_ID = :USER_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            userGroupsID = dbReader[0].ToString();
                        }
                    }
                    dbConnect.Close();
                }
            }
            return userGroupsID;
        }

        protected void cbreportstatus_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            string dbCommandString = "";
            string dbCommandStringLogs = "INSERT INTO RECORDS_DOCUMENT_LOGS (APPLIC_ID, USER_ID, ACTION_TAKEN, ACTION_DATETIME) VALUES (:APPLIC_ID, :USER_ID, :ACTION_TAKEN, :ACTION_DATETIME)";
            string selectedid = hfselectedid["id"].ToString();
            string selectedapplicid = hfselectedid["applicid"].ToString();
            string action = hfselectedid["hasdocu"].ToString();
            if (action == "done")
            {
                dbCommandString = "UPDATE RECORDS_DOCUMENT_REQUESTS SET CONFIRMED_BY_ID = :CONFIRMED_BY_ID, CONFIRMED_BY_DATE = :CONFIRMED_BY_DATE, STATUS = :STATUS WHERE ID = :ID";
            }
            else if (action == "what")
            {
                dbCommandString = "UPDATE RECORDS_DOCUMENT_REQUESTS SET CHECKED_BY_ID = :CHECKED_BY_ID, CHECKED_BY_DATE = :CHECKED_BY_DATE, HAS_DOCUMENTS = :HAS_DOCUMENTS, STATUS = :STATUS, CHECKED_BY_REMARKS = :CHECKED_BY_REMARKS WHERE ID = :ID";
            }
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_BSI_DB"].ConnectionString))
            {
                dbConnect.Open();
                using (var transQuery = dbConnect.BeginTransaction())
                {
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                       if (action == "done") //close request
                        {
                            dbCommand.Parameters.Add("CONFIRMED_BY_ID", Session["USER_ID"]);
                            dbCommand.Parameters.Add("CONFIRMED_BY_DATE", DateTime.Now);
                            dbCommand.Parameters.Add("STATUS", "3");
                            dbCommand.Parameters.Add("ID", selectedid);
                        }
                        else if (action == "what") //dynamic status
                        {
                            dbCommand.Parameters.Add("CHECKED_BY_ID", Session["USER_ID"]);
                            dbCommand.Parameters.Add("CHECKED_BY_DATE", DateTime.Now);
                            dbCommand.Parameters.Add("HAS_DOCUMENTS", cmbstatus.Value);
                            dbCommand.Parameters.Add("STATUS", "1");
                            dbCommand.Parameters.Add("CHECKED_BY_REMARKS", lblrepstat.Text);
                            dbCommand.Parameters.Add("ID", selectedid);
                        }

                        dbCommand.ExecuteNonQuery();
                    }

                    using (OracleCommand dbCommand = new OracleCommand(dbCommandStringLogs, dbConnect))
                    {
                        if (action == "done") //close request
                        {
                            dbCommand.Parameters.Add("APPLIC_ID", selectedapplicid);
                            dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                            dbCommand.Parameters.Add("ACTION_TAKEN", "CLOSE REQUEST");
                            dbCommand.Parameters.Add("ACTION_DATETIME", DateTime.Now);
                        }
                        else if (action == "what") //dynamic status
                        {
                            dbCommand.Parameters.Add("APPLIC_ID", selectedapplicid);
                            dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                            dbCommand.Parameters.Add("ACTION_TAKEN", "UPDATE STATUS: " + cmbstatus.Value + " REMARKS: " + lblrepstat.Text);
                            dbCommand.Parameters.Add("ACTION_DATETIME", DateTime.Now);
                        }

                        dbCommand.ExecuteNonQuery();
                    }
                    transQuery.Commit();
                }
                dbConnect.Close();
            }
        }

        protected void gvmain_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gvmain.VisibleRowCount > 0)
            {
                if (string.Compare(e.GetValue("STATUS").ToString(), "3") == 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#c5c5c5");
                }
                else
                {
                    if (string.Compare(e.GetValue("HAS_DOCUMENTS").ToString(), "1") == 0) //no documents
                    {
                        e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ff0000");
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#ffeaea");
                    }
                    else if (string.Compare(e.GetValue("HAS_DOCUMENTS").ToString(), "2") == 0) //has documents (physical)
                    {
                        e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#c37e00");
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff8e4");
                    }
                    else if (string.Compare(e.GetValue("HAS_DOCUMENTS").ToString(), "3") == 0) //has documents (drvs)
                    {
                        e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00a700");
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9fff8");
                    }
                }
            }
        }
    }
}
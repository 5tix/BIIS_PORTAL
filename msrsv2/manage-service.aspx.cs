using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv2
{
    public partial class manage_service : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT * FROM UNIT_ASSIGNMENT WHERE EMP_ID = :EMP_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("EMP_ID", Session["USER_ID"].ToString());
                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        while (dbReader.Read())
                        {
                            Session["MSR_UNIT"] = dbReader.GetString(2);
                        }
                    }
                    dbConnect.Close();
                }
            }
        }

        protected void cbfinish_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "UPDATE REQUEST_MAIN SET DATETIME_CLOSED = :DATETIME_CLOSED, TICKET_STATUS_ID = :TICKET_STATUS_ID WHERE REQUEST_ID = :REQUEST_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("DATETIME_CLOSED", DateTime.Now);
                    dbCommand.Parameters.Add("TICKET_STATUS_ID", "7");
                    dbCommand.Parameters.Add("REQUEST_ID", tbid.Text);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void cbupdate_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "UPDATE REQUEST_MAIN SET EMP_ID = :EMP_ID, FULLNAME = :FULLNAME, DATETIME_ASSIGNED = :DATETIME_ASSIGNED, ASSIGNED_BY_ID = :ASSIGNED_BY_ID, ASSIGNED_BY_NAME = :ASSIGNED_BY_NAME, TICKET_STATUS_ID = :TICKET_STATUS_ID WHERE REQUEST_ID = :REQUEST_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("EMP_ID", cmb_personnel.Value);
                    dbCommand.Parameters.Add("FULLNAME", cmb_personnel.Text);
                    dbCommand.Parameters.Add("DATETIME_ASSIGNED", DateTime.Now);
                    dbCommand.Parameters.Add("ASSIGNED_BY_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("ASSIGNED_BY_NAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("TICKET_STATUS_ID", "3");
                    dbCommand.Parameters.Add("REQUEST_ID", tbid.Text);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void gv_request_list_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gv_request_list.VisibleRowCount > 0)
            {
                if (string.Compare(e.GetValue("TICKET_STATUS_ID").ToString(), "1") == 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00a700");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9fff8");
                }
                else if (string.Compare(e.GetValue("TICKET_STATUS_ID").ToString(), "7") == 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#c1c1c1");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9f9f9");
                }
            }
        }
    }
}
using DevExpress.XtraBars;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cqss
{
    public partial class DeroImage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) {
                if (txt_searchName.Text != "") {
                    Sql_filePath.SelectCommand = string.Format("SELECT FOLDER_NUMBER, SUBJECT_PROFILE, REFERENCE_NUMBER, DOCUMENT_PATH, RECORD_TYPE, RECORD_SUB_TYPE, NUMBER_OF_PAGES FROM IMAGE_INDICES WHERE  REFERENCE_NUMBER LIKE '%{0}%'  OR FOLDER_NUMBER  LIKE '%{0}%' OR RECORD_TYPE  LIKE '%{0}%' OR RECORD_SUB_TYPE  LIKE '%{0}%' OR SUBJECT_PROFILE LIKE '%{0}%'", txt_searchName.Text.Replace(" ", "%").ToUpper());
                    gridDeroResult.DataSourceID = "Sql_filePath";
                    gridDeroResult.DataBind();
                    
                }
            }
        }
        protected void cb_getrefnumber_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
         
        }
        protected void cb_search_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Sql_filePath.SelectCommand = string.Format("SELECT FOLDER_NUMBER, SUBJECT_PROFILE, REFERENCE_NUMBER, DOCUMENT_PATH, RECORD_TYPE, RECORD_SUB_TYPE, NUMBER_OF_PAGES FROM IMAGE_INDICES WHERE  REFERENCE_NUMBER LIKE '%{0}%'  OR FOLDER_NUMBER  LIKE '%{0}%' OR RECORD_TYPE  LIKE '%{0}%' OR RECORD_SUB_TYPE  LIKE '%{0}%' OR SUBJECT_PROFILE LIKE '%{0}%'", txt_searchName.Text.Replace(" ", "%").ToUpper());
            gridDeroResult.DataSourceID = "Sql_filePath";
            gridDeroResult.DataBind();
            
            Guid G = Guid.NewGuid();

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["DRVS_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO TRANSACTION_LOGS (SEARCH, EVENT_TYPE, DATE_TIME, WS_IP, WS_NAME, USER_ID, LOGS_ID) VALUES (:SEARCH, :EVENT_TYPE, :DATE_TIME, :WS_IP, :WS_NAME,  :USER_ID, :LOGS_ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":SEARCH", OracleDbType.Varchar2).Value = txt_searchName.Text;
                    cmd.Parameters.Add(":EVENT_TYPE", OracleDbType.Varchar2).Value = "SEARCH";
                    cmd.Parameters.Add(":DATE_TIME", OracleDbType.Varchar2).Value = DateTime.Now;
                    cmd.Parameters.Add(":WS_IP", OracleDbType.Varchar2).Value = clientIPdr();
                    cmd.Parameters.Add(":WS_NAME", OracleDbType.Varchar2).Value = clientIPdr();
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":LOGS_ID", OracleDbType.Varchar2).Value = G;
                    cmd.ExecuteNonQuery();
                }
            }   
        }
        protected void cb_getdocumentpath_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["DOC_PATH"] = gridDeroResult.GetRowValues(gridDeroResult.FocusedRowIndex, "DOCUMENT_PATH").ToString();
           Session["REFERENCE_NO"] = gridDeroResult.GetRowValues(gridDeroResult.FocusedRowIndex, "REFERENCE_NUMBER").ToString();

            Guid G = Guid.NewGuid();

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["DRVS_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO TRANSACTION_LOGS (SEARCH, EVENT_TYPE, DATE_TIME, WS_IP, WS_NAME, USER_ID, LOGS_ID) VALUES (:SEARCH, :EVENT_TYPE, :DATE_TIME, :WS_IP, :WS_NAME,  :USER_ID, :LOGS_ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":SEARCH", OracleDbType.Varchar2).Value = Session["REFERENCE_NO"];
                    cmd.Parameters.Add(":EVENT_TYPE", OracleDbType.Varchar2).Value = "VIEW";
                    cmd.Parameters.Add(":DATE_TIME", OracleDbType.Varchar2).Value = DateTime.Now;
                    cmd.Parameters.Add(":WS_IP", OracleDbType.Varchar2).Value = clientIPdr();
                    cmd.Parameters.Add(":WS_NAME", OracleDbType.Varchar2).Value = clientIPdr();
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":LOGS_ID", OracleDbType.Varchar2).Value = G;
                    cmd.ExecuteNonQuery();
                }
            }
        }
        
        private string clientIPdr()
        {
            string workstation_ip = Request.UserHostAddress;

            return workstation_ip;
            
        }
        private string clientPCnameDR()
        {
            string computer_name = System.Net.Dns.GetHostEntry(Request.UserHostName).HostName;

            return computer_name;
            
        }

        //protected void cb_print_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        //{

        //}
    }

}
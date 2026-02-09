using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.OVERIDE
{
	public partial class ccs_maintenance : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
        protected void cb_application_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            sql_APPLICATION.SelectCommand = string.Format("SELECT * FROM CCS_APPLIC WHERE APPLIC_ID = '{0}'", txt_application.Text);
            grid_application.DataSourceID = "sql_APPLICATION";
            grid_application.DataBind();
        }

        protected void cb_verified_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            SQL_VERIFIED_TRAVEL.SelectCommand = string.Format("select * from travel_cert where travel_id in (SELECT travel_id FROM travel_mstr  WHERE  travel_doc_num  = '{0}')", text_verified.Text.ToUpper());
            GRID_VERIFIED.DataSourceID = "SQL_VERIFIED_TRAVEL";
            GRID_VERIFIED.DataBind();
        }

        protected void cb_update_travel_cert_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["CCS_MAIN_OracleDataAccessClient"].ConnectionString))
            {
                string ipsql = string.Format("UPDATE TRAVEL_CERT SET  FOLDER_ID = :FOLDER_ID , FULLNAME= :FULLNAME , APPLIC_ID = :APPLIC_ID WHERE FOLDER_ID = '{0}'", old_folder_id.Text.Trim());

                con.Open();
                using (OracleCommand cmd = new OracleCommand(ipsql, con))
                {
                    cmd.Parameters.Add("FOLDER_ID", OracleDbType.Varchar2).Value = txt_folder_id.Text;
                    cmd.Parameters.Add("FULLNAME", OracleDbType.Varchar2).Value = txt_fullname.Text;
                    cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = txt_applic_id.Text;
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void CB_NTSP_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            SQL_NTSP.SelectCommand = string.Format("SELECT * FROM VERIFIED_NTSP WHERE NTSP_FOLDER_ID LIKE '%{0}%' OR ORD_REF_NO LIKE '%{0}%'", txtsearch_ntsp.Text.ToUpper());
            grid_ntsp.DataSourceID = "SQL_NTSP";
            grid_ntsp.DataBind();
        }
        protected void CB_UPDATE_NTSP_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_APPLIC_OracleDataAccessClient"].ConnectionString))
            {
                string ipsql = string.Format("UPDATE VERIFIED_NTSP SET NTSP_FOLDER_ID = :NTSP_FOLDER_ID WHERE NTSP_FOLDER_ID = '{0}' ", OLD_NTSP_FOLDER.Text.Trim());

                con.Open();
                using (OracleCommand cmd = new OracleCommand(ipsql, con))
                {
                    cmd.Parameters.Add("NTSP_FOLDER_ID", OracleDbType.Varchar2).Value = NEW_FOLDER_ID.Text;
                    cmd.ExecuteNonQuery();
                }
            }
            
        }
    }
}
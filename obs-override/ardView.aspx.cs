using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.obs_override
{
    public partial class ardView : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                sql_cardprinting.SelectCommand = string.Format("SELECT * FROM AGENDA_LIST_VIEW WHERE STATUS = '1' AND TO_CHAR(DATE_IMP, 'MM/DD/YYYY') = '{0}'", date_from.Text);
                grid_cardprinting.DataSourceID = "sql_cardprinting";
                grid_cardprinting.DataBind();
            }
        }
        protected void cb_updateStatus_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            var applic_id = grid_cardprinting.GetRowValues(grid_cardprinting.FocusedRowIndex, "APPLIC_ID").ToString();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_DBA_OracleDataAccessClient"].ConnectionString))
            {
                string sqlagendalist = string.Format("UPDATE AGENDA_LIST SET STATUS = :STATUS, DATE_PRNT = :DATE_PRNT WHERE APPLIC_ID = '{0}'", applic_id);

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sqlagendalist, con))
                {
                    cmd.Parameters.Add("STATUS", OracleDbType.Varchar2).Value = "2";
                    cmd.Parameters.Add("DATE_PRNT", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                }
            }
            /// nagkakalaman lang ung old values na logs pag validity ang na update
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_APPLIC_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO OBS_VALIDITY_LOGS (APPLIC_ID, DATE_UPDATED, USER_ID, USER_FULLNAME, ACTION) VALUES (:APPLIC_ID, :DATE_UPDATED, :USER_ID, :USER_FULLNAME, :ACTION)");
                
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = applic_id;
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "ARD PRNT";
                    cmd.ExecuteNonQuery();
                }
            }

        }

        protected void grid_print_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    export_approved.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    export_approved.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    export_approved.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }
    }
}
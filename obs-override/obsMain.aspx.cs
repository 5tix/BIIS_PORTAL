using DevExpress.Web;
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
    public partial class obsMain : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                ///SELECT * FROM AGENDA_LIST_VIEW WHERE STATUS = '1' and TRUNC(DATE_IMP) = (SELECT TRUNC(SYSDATE) FROM DUAL)
                var getdate = DateTime.Now.ToString("MM/dd/yyyy");
                var date_imp = DateTime.Now.ToString("MM/dd/yyyy");

                sql_list_application.SelectCommand = string.Format("SELECT * FROM AGENDA_LIST WHERE (AGENDA_DATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY')) ", date_from.Text, date_to.Text);
                grid_listAplication.DataSourceID = "sql_list_application";
                grid_listAplication.DataBind();
                Session["SESSIONDATE"] = getdate;

            }
        }
        protected void cb_getapplic_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }
        protected void cb_list_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            sql_list_application.SelectCommand = string.Format("SELECT * FROM AGENDA_LIST WHERE (AGENDA_DATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY')) ", date_from.Text, date_to.Text);
            grid_listAplication.DataSourceID = "sql_list_application";
            grid_listAplication.DataBind();
        }
        protected void grid_update_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_DBA_OracleDataAccessClient"].ConnectionString))
            {
                string sqlagendalist = string.Format("UPDATE AGENDA_LIST SET VALIDITY = :VALIDITY WHERE APPLIC_ID = '{0}'", applic_txt.Text);

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sqlagendalist, con))
                {
                    cmd.Parameters.Add("VALIDITY", OracleDbType.Date).Value = e.NewValues["VALIDITY"];
                    cmd.ExecuteNonQuery();
                }

                string sqlapproval = string.Format("UPDATE APPROVAL SET VALIDUNTIL = :VALIDUNTIL WHERE APPLIC_ID = '{0}'", applic_txt.Text);
                using (OracleCommand cmd = new OracleCommand(sqlapproval, con))
                {
                    cmd.Parameters.Add("VALIDUNTIL", OracleDbType.Date).Value = e.NewValues["VALIDITY"];
                    cmd.ExecuteNonQuery();
                }

            }
            grid_update.DataBind();
            e.Cancel = true;
            grid_update.CancelEdit();

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_APPLIC_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO OBS_VALIDITY_LOGS (APPLIC_ID, OLD_VALUES, DATE_UPDATED, USER_ID, USER_FULLNAME, ACTION) VALUES (:APPLIC_ID, :OLD_VALUES, :DATE_UPDATED, :USER_ID, :USER_FULLNAME, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = e.OldValues["VALIDITY"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void cb_print_atbo_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["FLAG"] = "0";
            List<object> applicIDprint = grid_listAplication.GetSelectedFieldValues("APPLIC_ID");
            string fieldID = "";
            for (var ctr = 0; ctr <= applicIDprint.Count - 1; ctr++)
                fieldID = fieldID + applicIDprint[ctr].ToString() + "','";
            fieldID = fieldID.Remove(fieldID.Length - 3);
            Session["applic_value"] = fieldID;
        }

        protected void cb_updateStatus_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_DBA_OracleDataAccessClient"].ConnectionString))
            {
                string sqlagendalist = string.Format("UPDATE AGENDA_LIST SET STATUS = :STATUS, DATE_IMP = :DATE_IMP WHERE APPLIC_ID = '{0}'", applic_txt.Text);

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sqlagendalist, con))
                {
                    cmd.Parameters.Add("STATUS", OracleDbType.Varchar2).Value = "1";
                    cmd.Parameters.Add("DATE_IMP", OracleDbType.Date).Value = DateTime.Now;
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
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = applic_txt.Text;
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "OBS APPRD";
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void detail_OR_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["OR_EXPAND"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            var A = Session["EXPAND"];
        }

        protected void grid_implemmented_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    export_implemented.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    export_implemented.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    export_implemented.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }

        protected void cb_print_implementation_Callback(object source, CallbackEventArgs e)
        {
            Session["FLAG"] = "1";
            List<object> applicIDprint = grid_implemmented.GetSelectedFieldValues("APPLIC_ID");
            string fieldID = "";
            for (var ctr = 0; ctr <= applicIDprint.Count - 1; ctr++)
                fieldID = fieldID + applicIDprint[ctr].ToString() + "','";
            fieldID = fieldID.Remove(fieldID.Length - 3);
            Session["APPLIC_IMP"] = fieldID;
        }
    }
}
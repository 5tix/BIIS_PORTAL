using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cash
{
    public partial class encode_deposite : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }
        protected void grid_depencoded_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["USER_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["USER_ID"] = Session["USER_ID"];
            e.NewValues["DATE_ENCODE"] = DateTime.Today;

        }
        protected void grid_depencoded_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO CASH_DEPOSITE_LOGS (DEP_ID, UP_DATE,  DEP_AMOUNT, DEP_CODE, DEP_DATE, DATE_ENCODE, OFFICE_NAME, REMARKS, SCAN_DEP, UP_USERID, UP_USER_FULLNAME, ACTION) VALUES (:DEP_ID,  :UP_DATE,  :DEP_AMOUNT, :DEP_CODE, :DEP_DATE, :DATE_ENCODE, :OFFICE_NAME, :REMARKS, :SCAN_DEP, :UP_USERID, :UP_USER_FULLNAME, :ACTION)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":DEP_ID", OracleDbType.Varchar2).Value = e.OldValues["DEP_ID"];
                    cmd.Parameters.Add(":UP_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":DEP_AMOUNT", OracleDbType.Varchar2).Value = e.OldValues["DEP_AMOUNT"];
                    cmd.Parameters.Add(":DEP_CODE", OracleDbType.Varchar2).Value = e.OldValues["DEP_CODE"];
                    cmd.Parameters.Add(":DEP_DATE", OracleDbType.Date).Value = e.OldValues["DEP_DATE"];
                    cmd.Parameters.Add(":DATE_ENCODE", OracleDbType.Date).Value = e.OldValues["DATE_ENCODE"];
                    cmd.Parameters.Add(":OFFICE_NAME", OracleDbType.Varchar2).Value = e.OldValues["OFFICE_NAME"];
                    cmd.Parameters.Add(":REMARKS", OracleDbType.Varchar2).Value = e.OldValues["REMARKS"];
                    cmd.Parameters.Add(":SCAN_DEP", OracleDbType.Blob).Value = e.OldValues["SCAN_DEP"];
                    cmd.Parameters.Add(":UP_USERID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":UP_USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATED";
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}
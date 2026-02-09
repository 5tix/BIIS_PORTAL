using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;

namespace BIIS_PORTAL.administrator
{
    public partial class manage_pages : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void gridviewPages_CustomColumnDisplayText(object sender, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.FieldName == "PARENT_ID" && e.Value == System.DBNull.Value)
                e.DisplayText = "ROOT";
        }
        protected void gridviewPages_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["PAGE_ADDRESS"] = (e.NewValues["PAGE_ADDRESS"] == null) ? null : e.NewValues["PAGE_ADDRESS"].ToString().ToLower();
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
        }
        protected void gridviewPages_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["PAGE_ADDRESS"] = (e.NewValues["PAGE_ADDRESS"] == null) ? null : e.NewValues["PAGE_ADDRESS"].ToString().ToLower();
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewPages_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                }
                catch (Exception)
                {
                    e.Cancel = true;
                }
                using (OracleTransaction tran = conn.BeginTransaction())
                {
                    try
                    {
                        using (OracleCommand cmd = conn.CreateCommand())
                        {
                            cmd.Transaction = tran;
                            cmd.CommandText = "DELETE FROM USER_GROUPS_PAGE_ACCESS WHERE PAGE_ID = :PAGE_ID";
                            cmd.Parameters.Add("PAGE_ID", OracleDbType.Varchar2).Value = e.Values[0];
                            cmd.ExecuteNonQuery();
                            cmd.Parameters.Clear();
                            cmd.CommandText = "UPDATE WEB_CONTENT SET PARENT_ID = NULL WHERE PARENT_ID = :PARENT_ID";
                            cmd.Parameters.Add("PARENT_ID", OracleDbType.Varchar2).Value = e.Values[0];
                            cmd.ExecuteNonQuery();
                            tran.Commit();
                        }
                    }
                    catch (Exception)
                    {
                        tran.Rollback();
                        e.Cancel = true;
                    }
                }
            }
        }
    }
}
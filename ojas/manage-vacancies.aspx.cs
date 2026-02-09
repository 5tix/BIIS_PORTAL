using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;

namespace BIIS_PORTAL.oja
{
    public partial class manage_vacancies : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void gridviewJobGroup_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_OJAS_OracleDataAccessClient"].ConnectionString))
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
                            cmd.CommandText = "DELETE FROM OJA_GROUP_JOB_LIST WHERE GROUP_ID = :GROUP_ID";
                            cmd.Parameters.Add("GROUP_ID", OracleDbType.Varchar2).Value = e.Values[0];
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
        

        protected void gridviewJobGroup_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_OJAS_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = "SELECT COUNT(*) FROM OJA_GROUP WHERE UPPER(GROUP_NAME) = UPPER(:GROUP_NAME)";
                    cmd.Parameters.Add("GROUP_NAME", OracleDbType.Varchar2).Value = e.NewValues["GROUP_NAME"];
                    Int32 count = Convert.ToInt32(cmd.ExecuteScalar());
                    if (count > 0)
                    {                        
                        e.Cancel = true;                        
                    }
                }
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];


        }
        protected void gridviewJobGroup_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewJobGroup_CustomButtonInitialize(object sender, DevExpress.Web.ASPxGridViewCustomButtonEventArgs e)
        {
            var status = gridviewJobGroup.GetRowValues(e.VisibleIndex, "STATUS");
            if (e.ButtonID == "btnInActive")
            {
                if (status.ToString() == "INACTIVE")
                    e.Visible = DevExpress.Utils.DefaultBoolean.False;
            }
            else if (e.ButtonID == "btnActive")
            {
                if (status.ToString() == "ACTIVE")
                    e.Visible = DevExpress.Utils.DefaultBoolean.False;
            }
        }
        protected void gridviewJobGroup_CustomButtonCallback(object sender, DevExpress.Web.ASPxGridViewCustomButtonCallbackEventArgs e)
        {
            try
            {
                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_OJAS_OracleDataAccessClient"].ConnectionString))
                {
                    conn.Open();
                    var groupID = gridviewJobGroup.GetRowValues(e.VisibleIndex, "GROUP_ID").ToString();
                    using (OracleTransaction tran = conn.BeginTransaction())
                    {
                        using (OracleCommand cmd = conn.CreateCommand())
                        {
                            cmd.Transaction = tran;

                            if (e.ButtonID == "btnActive")
                            {
                                cmd.CommandText = "UPDATE OJA_GROUP SET STATUS = 'INACTIVE' WHERE STATUS = 'ACTIVE'";
                                cmd.ExecuteNonQuery();
                                cmd.CommandText = "UPDATE OJA_GROUP SET STATUS = 'ACTIVE' WHERE GROUP_ID = :GROUP_ID";
                                cmd.Parameters.Add("GROUP_ID", OracleDbType.Varchar2).Value = groupID;
                                cmd.ExecuteNonQuery();
                            }
                            else if (e.ButtonID == "btnInActive")
                            {
                                cmd.CommandText = "UPDATE OJA_GROUP SET STATUS = 'INACTIVE' WHERE GROUP_ID = :GROUP_ID";
                                cmd.Parameters.Add("GROUP_ID", OracleDbType.Varchar2).Value = groupID;
                                cmd.ExecuteNonQuery();
                            }
                            tran.Commit();
                            gridviewJobGroup.DataBind();
                        }
                    }
                }
            }
            catch (Exception)
            {

            }
        }

        protected void gridviewJobGroupItems_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
        }
        protected void gridviewJobGroupItems_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
        }
        protected void gridviewJobGroupItems_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewJobGroupItems_CommandButtonInitialize(object sender, DevExpress.Web.ASPxGridViewCommandButtonEventArgs e)
        {
            if (e.ButtonType == DevExpress.Web.ColumnCommandButtonType.New)
            {
                if (cboGroupId.Value == null)
                    e.Visible = false;
            }
        }
        protected void gridviewJobGroupItems_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
            xportr.FileName = "OJAS_Group_Items_" + DateTime.Now.ToString("yyyyMMdd");
        }

        protected void cboGroupId_Callback(object sender, CallbackEventArgsBase e)
        {
            cboGroupId.DataBind();
        }

        protected void gridviewPlantilla_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_OJAS_OracleDataAccessClient"].ConnectionString))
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
                            cmd.CommandText = "DELETE FROM OJA_GROUP_JOB_LIST WHERE JOB_ID = :JOB_ID";
                            cmd.Parameters.Add("JOB_ID", OracleDbType.Varchar2).Value = e.Values[0];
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
        protected void gridviewPlantilla_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
        }
        protected void gridviewPlantilla_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewPlantilla_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
            xportr.FileName = "OJAS_Position_List_" + DateTime.Now.ToString("yyyyMMdd");
        }

    }
}
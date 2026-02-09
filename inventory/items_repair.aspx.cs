using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using BIIS_PORTAL._1Public;
using System.Configuration;

namespace BIIS_PORTAL.inventory
{
    public partial class items_repair : System.Web.UI.Page
    {
        Guid guid = Guid.NewGuid();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void grid_repair_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    export_logs.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    export_logs.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    export_logs.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }

        }

        protected void grid_repair_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["PROCESS_ID"] = guid.ToString();
            e.NewValues["USER_ID"] = Session["USER_ID"];
            e.NewValues["USER_FULLNAME"] = Session["FULLNAME"];
         
        }

        protected void grid_repair_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {

        }

        protected void grid_repair_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

        }

    }
}
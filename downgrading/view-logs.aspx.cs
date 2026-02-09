using System;

namespace BIIS_PORTAL.downgrading
{
    public partial class view_logs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            xportr.FileName = "Cancellation_Forfeiture_Logs_" + DateTime.Now.ToString("yyyyMMdd");
        }
        protected void grdvwCancellationLogs_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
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
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.inventory.pod_inventory
{
    public partial class POD_item_logs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void item_inventory_logs_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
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
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cash
{
    public partial class cash_dep_logs : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void item_dep_logs_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    dep_logs.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    dep_logs.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    dep_logs.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.SWP
{
    public partial class swp_stats : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (IsPostBack)
            {
                var a = date_from.Text;
                var b = date_to.Text;

                SQL_swp.SelectCommand = string.Format(" SELECT E.APPLIC_DESC ,To_Char(A.MORDATE, 'YYYY') AS YEAR, COUNT(1) AS COUNT FROM SUBPORT_ORMISC A, SUBPORT_APPLIC_MSTR B, SUBPORT_APPROVAL C, APPLIC_TYPE E WHERE ( TRUNC(A.MORDATE) BETWEEN TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{1}', 'MM/dd/yyyy'))) AND B.APPLIC_CODE IN('051','050','060') AND A.MORSTAT = 'RELEASED' AND A.APPLIC_ID = B.APPLIC_ID AND B.APPLIC_ID = C.APPLIC_ID AND B.APPLIC_CODE = E.APPLIC_CODE AND C.ACTION = 'APPROVED' GROUP BY E.APPLIC_DESC,To_Char(A.MORDATE, 'YYYY')  ORDER BY E.APPLIC_DESC,To_Char(A.MORDATE, 'YYYY')", a, b);

                //swp_grid.DataSourceID = "SQL_swp";
                swp_grid.DataBind();
            }
        }

        protected void cb_getdata_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var a = date_from.Text;
            var b = date_to.Text;
            SQL_swp.SelectCommand = string.Format(" SELECT E.APPLIC_DESC ,To_Char(A.MORDATE, 'YYYY') AS YEAR, COUNT(1) AS COUNT FROM SUBPORT_ORMISC A, SUBPORT_APPLIC_MSTR B, SUBPORT_APPROVAL C, APPLIC_TYPE E WHERE ( TRUNC(A.MORDATE) BETWEEN TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{1}', 'MM/dd/yyyy'))) AND B.APPLIC_CODE IN('051','050','060') AND A.MORSTAT = 'RELEASED' AND A.APPLIC_ID = B.APPLIC_ID AND B.APPLIC_ID = C.APPLIC_ID AND B.APPLIC_CODE = E.APPLIC_CODE AND C.ACTION = 'APPROVED' GROUP BY E.APPLIC_DESC,To_Char(A.MORDATE, 'YYYY')  ORDER BY E.APPLIC_DESC,To_Char(A.MORDATE, 'YYYY')", a, b);
            //swp_grid.DataSourceID = "SQL_swp";
            swp_grid.DataBind();

        }

        protected void swp_grid_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    expo_swp_stats.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    expo_swp_stats.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    expo_swp_stats.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }

        }
    }
}
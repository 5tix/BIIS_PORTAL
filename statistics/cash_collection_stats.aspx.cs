using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Data.Filtering;
using DevExpress.Web;
using DevExpress.Web.ASPxPivotGrid;

namespace BIIS_PORTAL.statistics
{
    public partial class cash_collection_stats : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (date_from.Text == "")
            {
                date_from.Text = DateTime.Now.ToString("MM/dd/yyyy");
                date_to.Text = DateTime.Now.ToString("MM/dd/yyyy");
            }

                sql_location_total_expr.SelectCommand = string.Format("SELECT SUM(ORAMT) AS EORAMT, LOCATION_NAME, LOCATION_CODE FROM  OR_MSTR WHERE OR_TYPE = 'E' AND ( ORDATE BETWEEN TO_DATE('{0}', 'MM/dd/yyyy') AND TO_DATE('{1}', 'MM/dd/yyyy'))  AND ORSTAT = 'RELEASED'  GROUP BY LOCATION_NAME, LOCATION_CODE", date_from.Text, date_to.Text);
                grid_loc_misc_data.DataBind();

                sql_location_total_misc.SelectCommand = string.Format("SELECT SUM(oramt) AS MORAMT, LOCATION_NAME, LOCATION_CODE FROM  OR_MSTR WHERE OR_TYPE = 'M' AND  ( ORDATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY'))  AND ORSTAT = 'RELEASED'  GROUP BY LOCATION_NAME , LOCATION_CODE", date_from.Text, date_to.Text);
                misc_offices.DataBind();

        }
        protected void cb_search_data_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var a = date_from.Text;
            var b = date_to.Text;
            var location = "";

            sql_location_total_expr.SelectCommand = string.Format("SELECT SUM(ORAMT) AS EORAMT, LOCATION_NAME, LOCATION_CODE FROM  OR_MSTR WHERE OR_TYPE = 'E' AND ( ORDATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY'))  AND ORSTAT = 'RELEASED'  GROUP BY LOCATION_NAME , LOCATION_CODE", a, b);
            grid_loc_misc_data.DataBind();

            sql_location_total_misc.SelectCommand = string.Format("SELECT SUM(oramt) AS MORAMT, LOCATION_NAME, LOCATION_CODE  FROM  OR_MSTR WHERE OR_TYPE = 'M' AND  ( ORDATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}','MM/DD/YYYY'))  AND ORSTAT = 'RELEASED'  GROUP BY LOCATION_NAME , LOCATION_CODE", a, b);
            misc_offices.DataBind();
        }
        protected void misc_offices_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    expo_misc_offices.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    expo_misc_offices.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    expo_misc_offices.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }
        protected void grid_loc_misc_data_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    export_items.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    export_items.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    export_items.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }
        protected void detail_OR_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var location = (sender as ASPxGridView).GetMasterRowKeyValue();
            var a = date_from.Text;
            var b = date_to.Text;
            
            sql_detailrow_expr.SelectCommand = string.Format("SELECT PAYMENT_TYPE.TRANS_DESC,OR_MSTR.ORDATE,OR_MSTR.LOCATION_NAME,SUM(OR_MSTR.ORAMT),Count(1) AS ITEM_COUNT FROM OR_MSTR INNER JOIN PAYMENT_TYPE ON PAYMENT_TYPE.TRANS_ID = OR_MSTR.TRANS_ID WHERE OR_MSTR.OR_TYPE = 'M' AND ( OR_MSTR.ORDATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY'))  AND OR_MSTR.ORSTAT = 'RELEASED' AND OR_MSTR.LOCATION_CODE = '{2}' GROUP BY PAYMENT_TYPE.TRANS_DESC, OR_MSTR.LOCATION_NAME,OR_MSTR.ORDATE ORDER BY PAYMENT_TYPE.TRANS_DESC, OR_MSTR.LOCATION_NAME,OR_MSTR.ORDATE", a, b, location);
        }
    }
}
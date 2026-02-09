using DevExpress.Data.Filtering;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cash
{
    public partial class cash_collection_airports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
           {
                var a = date_from.Text;
                var b = date_to.Text;
                var location = "";
                if (airport_location.Value != null)
                {
                    location = string.Format("WHERE PORT_NAME = '{0}'", airport_location.Value);
                }
                SQL_AIRPORT_MISC.SelectCommand = string.Format("SELECT PORT_NAME AS LOCATION ,PORT_ID ,(SELECT SUM(OR_AMOUNT) FROM AIRPORT_OR_MSTR WHERE AIRPORT_LOCATION.PORT_ID = AIRPORT_OR_MSTR.PORT AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')))  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'M'  ) AS OR_AMOUNT FROM AIRPORT_LOCATION {2}", a, b, location);
                airport_misc_collection.DataBind();

                SQL_AIPORT_EXPR.SelectCommand = string.Format("SELECT PORT_NAME AS LOCATION, PORT_ID ,(SELECT SUM(OR_AMOUNT) FROM AIRPORT_OR_MSTR WHERE AIRPORT_LOCATION.PORT_ID = AIRPORT_OR_MSTR.PORT AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')))  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'E'  ) AS OR_AMOUNT FROM AIRPORT_LOCATION {2}", a, b, location);
                airport_expr_cillection.DataBind();
                SQL_GRID_TRANSACTION_MISC.SelectCommand = string.Format("SELECT APPLIC_ID  , LASTNAME || ', ' || GIVENNAME || ' ' || MIDDLENAME AS FULLNAME1, OR_NO, ORDATE, USERNAME, ORSTAT, OR_AMOUNT FROM AIRPORT_OR_MSTR WHERE PORT = '{0}'  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'M' AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{2}', 'MM/dd/yyyy'))) ORDER BY APPLIC_ID ASC", Session["get_office_loc_misc"], a, b);
                AIRPORT_MISC_DATA.DataBind();

                SQL_GRID_TRANSACTION_EXPR.SelectCommand = string.Format("SELECT APPLIC_ID  , LASTNAME || ', ' || GIVENNAME || ' ' || MIDDLENAME AS FULLNAME1, OR_NO, ORDATE, USERNAME, ORSTAT, OR_AMOUNT FROM AIRPORT_OR_MSTR WHERE PORT = '{0}'  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'E' AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{2}', 'MM/dd/yyyy'))) ORDER BY APPLIC_ID ASC", Session["get_office_loc_expr"], a, b);
                AIRPORT_EXPR_DATA.DataBind();

            }

        }
        protected void cb_search_data_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var a = date_from.Text;
            var b = date_to.Text;
            var location = "";
            if (airport_location.Value != null)
            {
                location = string.Format("WHERE PORT_NAME = '{0}'", airport_location.Value);
            }

            SQL_AIRPORT_MISC.SelectCommand = string.Format("SELECT PORT_NAME AS LOCATION, PORT_ID ,(SELECT SUM(OR_AMOUNT) FROM AIRPORT_OR_MSTR WHERE AIRPORT_LOCATION.PORT_ID = AIRPORT_OR_MSTR.PORT AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')))  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'M'  ) AS OR_AMOUNT FROM AIRPORT_LOCATION {2}", a, b, location);
            airport_misc_collection.DataBind();

            SQL_AIPORT_EXPR.SelectCommand = string.Format("SELECT PORT_NAME AS LOCATION, PORT_ID ,(SELECT SUM(OR_AMOUNT) FROM AIRPORT_OR_MSTR WHERE AIRPORT_LOCATION.PORT_ID = AIRPORT_OR_MSTR.PORT AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')))  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'E'  ) AS OR_AMOUNT FROM AIRPORT_LOCATION {2}", a, b, location);
            airport_expr_cillection.DataBind();

            SQL_GRID_TRANSACTION_MISC.SelectCommand = string.Format("SELECT APPLIC_ID  , LASTNAME || ', ' || GIVENNAME || ' ' || MIDDLENAME AS FULLNAME1, OR_NO, ORDATE, USERNAME, ORSTAT, OR_AMOUNT FROM AIRPORT_OR_MSTR WHERE PORT = '{0}'  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'M' AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{2}', 'MM/dd/yyyy'))) ORDER BY APPLIC_ID ASC", Session["get_office_loc_misc"], a, b);
            AIRPORT_MISC_DATA.DataBind();

            SQL_GRID_TRANSACTION_EXPR.SelectCommand = string.Format("SELECT APPLIC_ID  , LASTNAME || ', ' || GIVENNAME || ' ' || MIDDLENAME AS FULLNAME1, OR_NO, ORDATE, USERNAME, ORSTAT, OR_AMOUNT FROM AIRPORT_OR_MSTR WHERE PORT = '{0}'  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'E' AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{2}', 'MM/dd/yyyy'))) ORDER BY APPLIC_ID ASC", airport_location.Text, a, b);
            AIRPORT_EXPR_DATA.DataBind();
        }

        protected void airport_misc_collection_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    EPORT_MISC.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    EPORT_MISC.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    EPORT_MISC.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }

        protected void airport_expr_cillection_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {

            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    export_airport_expr.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    export_airport_expr.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    export_airport_expr.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }

        protected void cb_getpath_misc_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            var a = date_from.Text;
            var b = date_to.Text;
            Session["get_office_loc_misc"] = airport_misc_collection.GetRowValues(airport_misc_collection.FocusedRowIndex, "PORT_ID").ToString();

            SQL_GRID_TRANSACTION_MISC.SelectCommand = string.Format("SELECT APPLIC_ID  , LASTNAME || ', ' || GIVENNAME || ' ' || MIDDLENAME AS FULLNAME1, OR_NO, ORDATE, USERNAME, ORSTAT, OR_AMOUNT FROM AIRPORT_OR_MSTR WHERE PORT = '{0}'  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'M' AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{2}', 'MM/dd/yyyy'))) ORDER BY APPLIC_ID ASC", Session["get_office_loc_misc"], a, b);
            AIRPORT_MISC_DATA.DataBind();

        }
        protected void cb_getpath_expr_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

            var a = date_from.Text;
            var b = date_to.Text;
            Session["get_office_loc_expr"] = airport_expr_cillection.GetRowValues(airport_expr_cillection.FocusedRowIndex, "PORT_ID").ToString();

            SQL_GRID_TRANSACTION_EXPR.SelectCommand = string.Format("SELECT APPLIC_ID  , LASTNAME || ', ' || GIVENNAME || ' ' || MIDDLENAME AS FULLNAME1, OR_NO, ORDATE, USERNAME, ORSTAT, OR_AMOUNT FROM AIRPORT_OR_MSTR WHERE PORT = '{0}'  AND ORSTAT = 'RELEASED' AND OR_TYPE = 'E' AND ( TRUNC(ORDATE) BETWEEN TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{2}', 'MM/dd/yyyy'))) ORDER BY APPLIC_ID ASC", Session["get_office_loc_expr"], a, b);
            AIRPORT_EXPR_DATA.DataBind();

        }

        protected void detail_expr_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EXPAND"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            var A = Session["EXPAND"];
        }

        protected void AIRPORT_MISC_DATA_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    EXPORT_MISC_APPLIC.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    EXPORT_MISC_APPLIC.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    EXPORT_MISC_APPLIC.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }




        }

        protected void AIRPORT_EXPR_DATA_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    EXPORT_EXPR_APPLIC.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    EXPORT_EXPR_APPLIC.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    EXPORT_EXPR_APPLIC.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }

        }

        protected void print_misc_airport_Callback(object source, CallbackEventArgs e)
        {

            GridViewDataColumn col = AIRPORT_MISC_DATA.Columns["USERNAME"] as GridViewDataColumn;
            string filter = col.FilterExpression;

            string filterValue = string.Empty;
            CriteriaOperator criteria = CriteriaOperator.Parse(filter);

            if (criteria is BinaryOperator)
            {
                filterValue = ((criteria as BinaryOperator).RightOperand as OperandValue).Value.ToString();
            }
            
            Session["tellerAIR"] = filterValue;
            Session["star_dateAIR"] = date_from.Text;
            Session["end_dateAIR"] = date_to.Text;
            Session["code_locationAIR"] = airport_misc_collection.GetRowValues(airport_misc_collection.FocusedRowIndex, "PORT_ID").ToString();









        }
    }
}
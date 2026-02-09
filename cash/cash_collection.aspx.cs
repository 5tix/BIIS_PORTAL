using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Data.Filtering;
using DevExpress.Web;

namespace BIIS_PORTAL.cash
{
    public partial class cash_collection : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            //ListBoxColumn location_name = new ListBoxColumn("LOCATION_NAME");
            //boConnectionString.Columns.Add(location);

            ListBoxColumn textLOCATION = new ListBoxColumn("LOCATION_NAME");
            ListBoxColumn textLOCATIONID = new ListBoxColumn("LOCATION_CODE");
            textLOCATIONID.Visible = false;
            office_location.Columns.Add(textLOCATION);
            office_location.Columns.Add(textLOCATIONID);

            if (IsPostBack)
            {
                var a = date_from.Text;
                var b = date_to.Text;
                var location = "";

                if (Session["get_office_loc_misc"] != null)
                {
                  
                    SQL_GRID_MISC.SelectCommand = string.Format("SELECT * FROM  OR_MSTR WHERE OR_TYPE = 'M' AND LOCATION_CODE = '{0}'  AND ORSTAT = 'RELEASED' AND ( ORDATE BETWEEN TO_DATE('{1}', 'MM/DD/YYYY') AND TO_DATE('{2}', 'MM/DD/YYYY')) ORDER BY APPLIC_ID ASC", Session["get_office_loc_misc"], a, b);
                    grid_misc_data.DataSourceID = "SQL_GRID_MISC";
                   grid_misc_data.DataBind();
                    //grid_misc_data.FilterExpression = string.Empty;
                }
                if (Session["get_office_loc_expr"] != null)
                {
                    SQL_GRID_EXPR.SelectCommand = string.Format("SELECT * FROM  OR_MSTR WHERE  OR_TYPE = 'E' AND LOCATION_CODE = '{0}'  AND ORSTAT = 'RELEASED' AND ( ORDATE BETWEEN TO_DATE('{1}', 'MM/dd/yyyy') AND TO_DATE('{2}', 'MM/dd/yyyy')) ORDER BY APPLIC_ID ASC", Session["get_office_loc_expr"], a, b);
                    grid_expr_data.DataBind();
                }
                if (office_location.Value != null)
                {
                    location = string.Format("AND LOCATION_CODE = '{0}'", office_location.SelectedItem.GetFieldValue("LOCATION_CODE").ToString());
                }
                sql_location_total_expr.SelectCommand = string.Format("SELECT SUM(ORAMT) AS EORAMT, LOCATION_NAME, LOCATION_CODE FROM  OR_MSTR WHERE OR_TYPE = 'E' AND ( ORDATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY'))  AND ORSTAT = 'RELEASED'  {2} GROUP BY LOCATION_NAME, LOCATION_CODE", a, b, location);
                grid_loc_misc_data.DataBind();

                sql_location_total_misc.SelectCommand = string.Format("SELECT SUM(oramt) AS MORAMT, LOCATION_NAME, LOCATION_CODE FROM  OR_MSTR WHERE OR_TYPE = 'M' AND  ( ORDATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY'))  AND ORSTAT = 'RELEASED'  {2} GROUP BY LOCATION_NAME , LOCATION_CODE", a, b, location);
                misc_offices.DataBind();
            }
        }
        protected void cb_search_data_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var a = date_from.Text;
            var b = date_to.Text;
            var location = "";
            if (office_location.Value != null)
            {
                location = string.Format("AND LOCATION_CODE = '{0}'", office_location.SelectedItem.GetFieldValue("LOCATION_CODE").ToString());
            }

            sql_location_total_expr.SelectCommand = string.Format("SELECT SUM(ORAMT) AS EORAMT, LOCATION_NAME, LOCATION_CODE FROM  OR_MSTR WHERE OR_TYPE = 'E' AND ( ORDATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY'))  AND ORSTAT = 'RELEASED' {2} GROUP BY LOCATION_NAME , LOCATION_CODE", a, b, location);
            grid_loc_misc_data.DataBind();

            sql_location_total_misc.SelectCommand = string.Format("SELECT SUM(oramt) AS MORAMT, LOCATION_NAME, LOCATION_CODE  FROM  OR_MSTR WHERE OR_TYPE = 'M' AND  ( ORDATE BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}','MM/DD/YYYY'))  AND ORSTAT = 'RELEASED' {2} GROUP BY LOCATION_NAME , LOCATION_CODE", a, b, location);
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
        protected void cb_getpath_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["get_office_loc_misc"] = " ";
            Session["get_office_loc_misc"] = misc_offices.GetRowValues(misc_offices.FocusedRowIndex, "LOCATION_CODE").ToString();
            
            var a = date_from.Text;
            var b = date_to.Text;

            SQL_GRID_MISC.SelectCommand = string.Format("SELECT * FROM  OR_MSTR WHERE OR_TYPE = 'M' AND LOCATION_CODE = '{0}'  AND ORSTAT = 'RELEASED' AND ( ORDATE BETWEEN TO_DATE('{1}', 'MM/DD/YYYY') AND TO_DATE('{2}', 'MM/DD/YYYY')) ORDER BY APPLIC_ID ASC", Session["get_office_loc_misc"], a, b);
            grid_misc_data.DataSourceID = "SQL_GRID_MISC";
            grid_misc_data.DataBind();
        }
        protected void cb_getpath_expr_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["get_office_loc_expr"] = " ";
            Session["get_office_loc_expr"] = grid_loc_misc_data.GetRowValues(grid_loc_misc_data.FocusedRowIndex, "LOCATION_CODE").ToString();
           
            var a = date_from.Text;
            var b = date_to.Text;

            SQL_GRID_EXPR.SelectCommand = string.Format("SELECT * FROM  OR_MSTR WHERE OR_TYPE = 'E' AND LOCATION_CODE = '{0}'  AND ORSTAT = 'RELEASED' AND ( ORDATE BETWEEN TO_DATE('{1}', 'MM/DD/YYYY') AND TO_DATE('{2}', 'MM/DD/YYYY')) ORDER BY APPLIC_ID ASC", Session["get_office_loc_expr"], a, b);
            grid_expr_data.DataBind();
        }
        protected void detail_expr_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EXPAND"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            var A = Session["EXPAND"];
        }
        protected void grid_misc_data_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    export_miscapplic.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    export_miscapplic.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    export_miscapplic.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }

        protected void grid_expr_data_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    export_expapplic.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    export_expapplic.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    export_expapplic.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }
        protected void print_misc_Callback(object source, CallbackEventArgs e)
        {

            GridViewDataColumn col = grid_misc_data.Columns["TELLER"] as GridViewDataColumn;
            string filter = col.FilterExpression;
           
            string filterValue = string.Empty;
            CriteriaOperator criteria = CriteriaOperator.Parse(filter);
            
            if (criteria is BinaryOperator) {
                filterValue = ((criteria as BinaryOperator).RightOperand as OperandValue).Value.ToString();
            }
            
            Session["teller_val"] = filterValue;
            Session["star_date"] = date_from.Text;
            Session["end_date"] = date_to.Text;
            Session["code_location"] = misc_offices.GetRowValues(misc_offices.FocusedRowIndex, "LOCATION_CODE").ToString();
            //grid_misc_data.FilterExpression = "ALL";
            //misc_offices.GetRowValues(misc_offices.FocusedRowIndex, "LOCATION_CODE").ToString();
            //office_location.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
            //grid_misc_data.AutoFilterByColumn(grid_misc_data.Columns["TELLER"].Columns.Clear(), "");
           

        }

        protected void print_expr_Callback(object source, CallbackEventArgs e)
        {

            GridViewDataColumn col = grid_expr_data.Columns["TELLER"] as GridViewDataColumn;
            string filter = col.FilterExpression;

            string filterValue = string.Empty;
            CriteriaOperator criteria = CriteriaOperator.Parse(filter);

            if (criteria is BinaryOperator)
            {
                filterValue = ((criteria as BinaryOperator).RightOperand as OperandValue).Value.ToString();
            }
             Session["tellerval"] = filterValue;
            Session["stardate"] = date_from.Text;
            Session["enddate"] = date_to.Text;
            Session["codelocation"] = grid_loc_misc_data.GetRowValues(grid_loc_misc_data.FocusedRowIndex, "LOCATION_CODE").ToString();
        }
    }
}
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace BIIS_PORTAL.item_reports
{
    public partial class item_group : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        //protected void cb_insert_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        //{
        //    try
        //    {

        //        using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SYSTEM_OracleDataAccessClient"].ConnectionString))
        //    {
        //        string sql = string.Format("INSERT INTO MISD_INVENTORY (ITEM_TYPE, ITEM_MODEL, SERIAL_NO, DATE_ACQUIRED, DATE_DEPLOYED, DEPLOYED_TO, DEPLOYED_BY, ITEM_LOCATION, DATE_TIME_ADDED, USER_ID, USER_FULLNAME ) VALUES (:ITEM_TYPE, :ITEM_MODEL, :SERIAL_NO, :DATE_ACQUIRED, :DATE_DEPLOYED, :DEPLOYED_TO, :DEPLOYED_BY, :ITEM_LOCATION, :DATE_TIME_ADDED, :USER_ID, :USER_FULLNAME)");

        //        con.Open();
        //        using (OracleCommand cmd = new OracleCommand(sql, con))
        //        {
        //            cmd.Parameters.Add(":ITEM_TYPE", OracleDbType.Varchar2).Value = item_type.Text;
        //            cmd.Parameters.Add(":ITEM_MODEL", OracleDbType.Varchar2).Value = item_model.Text;
        //            cmd.Parameters.Add(":SERIAL_NO", OracleDbType.Varchar2).Value = serial_no.Text;
        //            cmd.Parameters.Add(":DATE_ACQUIRED", OracleDbType.Date).Value = date_acquired.Value;
        //            cmd.Parameters.Add(":DATE_DEPLOYED", OracleDbType.Date).Value = date_deployed.Value;
        //            cmd.Parameters.Add(":DEPLOYED_TO", OracleDbType.Varchar2).Value = deployed_to.Text.ToUpper();
        //            cmd.Parameters.Add(":DEPLOYED_BY", OracleDbType.Varchar2).Value = deployed_by.Text.ToUpper();
        //            cmd.Parameters.Add(":ITEM_LOCATION", OracleDbType.Varchar2).Value = item_location.Text.ToUpper();
        //            cmd.Parameters.Add(":DATE_TIME_ADDED", OracleDbType.Date).Value = DateTime.Now;
        //            cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = "545353543";
        //            cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = "HGFHFHF";
        //            cmd.ExecuteNonQuery();
        //        }
        //    }

        //    }
        //    catch (Exception)
        //    {

        //    }


        //}

        protected void grid_items_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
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
        protected void grid_items_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["EMU_INVENTORY_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO MISD_INVENTORY_LOGS (SERIAL_NO,  ITEM_TYPE , ITEM_MODEL,  DATE_ACQUIRED, DATE_DEPLOYED, DEPLOYED_TO, DEPLOYED_BY, ITEM_LOCATION, DATE_TIME_ADDED,  USER_ID, USER_FULLNAME, DATE_MODIFY, ITEM_STATUS, OPERATION, ISSUED_TO) VALUES (:SERIAL_NO, :ITEM_TYPE, :ITEM_MODEL, :DATE_ACQUIRED, :DATE_DEPLOYED, :DEPLOYED_TO, :DEPLOYED_BY, :ITEM_LOCATION,  :DATE_TIME_ADDED, :USER_ID, :USER_FULLNAME, :DATE_MODIFY, :ITEM_STATUS, :OPERATION, :ISSUED_TO)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":SERIAL_NO", OracleDbType.Varchar2).Value = e.NewValues["SERIAL_NO"];
                    cmd.Parameters.Add(":ITEM_TYPE", OracleDbType.Varchar2).Value = e.NewValues["ITEM_TYPE"];
                    cmd.Parameters.Add(":ITEM_MODEL", OracleDbType.Varchar2).Value = e.NewValues["ITEM_MODEL"];
                    cmd.Parameters.Add(":DATE_ACQUIRED", OracleDbType.Date).Value = e.NewValues["DATE_ACQUIRED"];
                    cmd.Parameters.Add(":DATE_DEPLOYED", OracleDbType.Date).Value = e.NewValues["DATE_DEPLOYED"];
                    cmd.Parameters.Add(":DEPLOYED_TO", OracleDbType.Varchar2).Value = e.NewValues["DEPLOYED_TO"];
                    cmd.Parameters.Add(":DEPLOYED_BY", OracleDbType.Varchar2).Value = e.NewValues["DEPLOYED_BY"];
                    cmd.Parameters.Add(":ITEM_LOCATION", OracleDbType.Varchar2).Value = e.NewValues["ITEM_LOCATION"];
                    cmd.Parameters.Add(":DATE_TIME_ADDED", OracleDbType.Date).Value = e.OldValues["DATE_TIME_ADDED"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":DATE_MODIFY", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ITEM_STATUS", OracleDbType.Varchar2).Value = e.NewValues["ITEM_STATUS"];
                    cmd.Parameters.Add(":OPERATION", OracleDbType.Varchar2).Value = "UPDATED";
                    cmd.Parameters.Add(":ISSUED_TO", OracleDbType.Varchar2).Value = e.NewValues["ISSUED_TO"];
                    cmd.ExecuteNonQuery();
                }
            }
           
        }
        protected void grid_items_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["EMU_INVENTORY_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO MISD_INVENTORY_LOGS (SERIAL_NO,  ITEM_TYPE , ITEM_MODEL,  DATE_ACQUIRED, DATE_DEPLOYED, DEPLOYED_TO, DEPLOYED_BY, ITEM_LOCATION, DATE_TIME_ADDED,  USER_ID, USER_FULLNAME, ITEM_STATUS, OPERATION, ISSUED_TO) VALUES (:SERIAL_NO, :ITEM_TYPE, :ITEM_MODEL, :DATE_ACQUIRED, :DATE_DEPLOYED, :DEPLOYED_TO, :DEPLOYED_BY, :ITEM_LOCATION,  :DATE_TIME_ADDED, :USER_ID, :USER_FULLNAME, :ITEM_STATUS, :OPERATION, :ISSUED_TO)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":SERIAL_NO", OracleDbType.Varchar2).Value = e.NewValues["SERIAL_NO"];
                    cmd.Parameters.Add(":ITEM_TYPE", OracleDbType.Varchar2).Value = e.NewValues["ITEM_TYPE"];
                    cmd.Parameters.Add(":ITEM_MODEL", OracleDbType.Varchar2).Value = e.NewValues["ITEM_MODEL"];
                    cmd.Parameters.Add(":DATE_ACQUIRED", OracleDbType.Date).Value = e.NewValues["DATE_ACQUIRED"];
                    cmd.Parameters.Add(":DATE_DEPLOYED", OracleDbType.Date).Value = e.NewValues["DATE_DEPLOYED"];
                    cmd.Parameters.Add(":DEPLOYED_TO", OracleDbType.Varchar2).Value = e.NewValues["DEPLOYED_TO"];
                    cmd.Parameters.Add(":DEPLOYED_BY", OracleDbType.Varchar2).Value = e.NewValues["DEPLOYED_BY"];
                    cmd.Parameters.Add(":ITEM_LOCATION", OracleDbType.Varchar2).Value = e.NewValues["ITEM_LOCATION"];
                    cmd.Parameters.Add(":DATE_TIME_ADDED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":ITEM_STATUS", OracleDbType.Varchar2).Value = e.NewValues["ITEM_STATUS"];
                    cmd.Parameters.Add(":OPERATION", OracleDbType.Varchar2).Value = "ADDED";
                    cmd.Parameters.Add(":ISSUED_TO", OracleDbType.Varchar2).Value = e.NewValues["ISSUED_TO"];
                    cmd.ExecuteNonQuery();
                }
            }
      
            e.NewValues["USER_ID"] = Session["USER_ID"];
            e.NewValues["USER_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["DATE_TIME_ADDED"] = DateTime.Now;
          
        }
        protected void grid_items_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["EMU_INVENTORY_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO MISD_INVENTORY_LOGS (SERIAL_NO,  ITEM_TYPE , ITEM_MODEL,  DATE_ACQUIRED, DATE_DEPLOYED, DEPLOYED_TO, DEPLOYED_BY, ITEM_LOCATION, DATE_TIME_ADDED, USER_ID, USER_FULLNAME, DATE_MODIFY, ITEM_STATUS, OPERATION, ISSUED_TO) VALUES    (:SERIAL_NO, :TEM_TYPE, :ITEM_MODEL, :DATE_ACQUIRED, :DATE_DEPLOYED, :DEPLOYED_TO, :DEPLOYED_BY, :ITEM_LOCATION, :DATE_TIME_ADDED, :USER_ID, :USER_FULLNAME, :DATE_MODIFY, :ITEM_STATUS, :OPERATION, :ISSUED_TO)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":SERIAL_NO", OracleDbType.Varchar2).Value = e.Values["SERIAL_NO"];
                    cmd.Parameters.Add(":ITEM_TYPE", OracleDbType.Varchar2).Value = e.Values["ITEM_TYPE"];
                    cmd.Parameters.Add(":ITEM_MODEL", OracleDbType.Varchar2).Value = e.Values["ITEM_MODEL"];
                    cmd.Parameters.Add(":DATE_ACQUIRED", OracleDbType.Date).Value = e.Values["DATE_ACQUIRED"];
                    cmd.Parameters.Add(":DATE_DEPLOYED", OracleDbType.Date).Value = e.Values["DATE_DEPLOYED"];
                    cmd.Parameters.Add(":DEPLOYED_TO", OracleDbType.Varchar2).Value = e.Values["DEPLOYED_TO"];
                    cmd.Parameters.Add(":DEPLOYED_BY", OracleDbType.Varchar2).Value = e.Values["DEPLOYED_BY"];
                    cmd.Parameters.Add(":ITEM_LOCATION", OracleDbType.Varchar2).Value = e.Values["ITEM_LOCATION"];
                    cmd.Parameters.Add(":DATE_TIME_ADDED", OracleDbType.Date).Value = e.Values["DATE_TIME_ADDED"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":DATE_MODIFY", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ITEM_STATUS", OracleDbType.Varchar2).Value = e.Values["ITEM_STATUS"];
                    cmd.Parameters.Add(":OPERATION", OracleDbType.Varchar2).Value = "DELETED";
                    cmd.Parameters.Add(":ISSUED_TO", OracleDbType.Varchar2).Value = e.Values["ISSUED_TO"];
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void cb_printbarcode_Callback(object source, CallbackEventArgs e)
        {
            Session["barcode_serialno"] = grid_items.GetRowValues(grid_items.FocusedRowIndex, "SERIAL_NO").ToString();
            string a = Session["barcode_serialno"].ToString();
        }

        protected void cb_print_atbo_Callback(object source, CallbackEventArgs e)
        {
            try
            {
                Session["item_location"] = grid_items.GetRowValues(grid_items.FocusedRowIndex, "ITEM_LOCATION").ToString();
                List<object> serial_itemType = grid_items.GetSelectedFieldValues(new string[] { "ITEM_TYPE", "SERIAL_NO" });
                Session["serial&type"] = serial_itemType;
                Session["BRING_NAME"] = bring_name.Text.ToUpper();
                Session["_txtpurpose"] = purpose_txt.Text.ToUpper();
            }
            catch (Exception)
            {

            }
        }
    }

}
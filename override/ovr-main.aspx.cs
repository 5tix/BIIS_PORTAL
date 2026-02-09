using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using Oracle.ManagedDataAccess.Types;
using System.Drawing;
using BIIS_PORTAL.swp.classes;
using System.IO;
using DevExpress.Web;
using System.Data;

namespace BIIS_PORTAL.OVERIDE
{
    public partial class ovr_main : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            ListBoxColumn location = new ListBoxColumn("LOCATION_NAME");
            ListBoxColumn ipaddress = new ListBoxColumn("IP_ADDRESS");
            ListBoxColumn username = new ListBoxColumn("USERNAME");
            ListBoxColumn password = new ListBoxColumn("PASSWORD");
            ListBoxColumn locationcode = new ListBoxColumn("LOCATION_CODE");

            ipaddress.Visible = false;
            username.Visible = false;
            password.Visible = false;
            locationcode.Visible = false;

            cboConnectionString.Columns.Add(location);
            cboConnectionString.Columns.Add(ipaddress);
            cboConnectionString.Columns.Add(username);
            cboConnectionString.Columns.Add(password);
            cboConnectionString.Columns.Add(locationcode);

            if (!IsPostBack)

            {
                SQL_VISA_STICKER_SEQ.ConnectionString = "";
                SQL_APPLIC_MSTR.ConnectionString = "";
                SQL_GRID_OPSMISC.ConnectionString = "";
                SQL_GRID_OPSEXPR.ConnectionString = "";
                SQL_GRID_ORMISC.ConnectionString = "";
                SQL_GRID_OREXPR.ConnectionString = "";
                SQL_GRID_ASSESSITEMS.ConnectionString = "";
                SQL_VISAEXTNAPPL.ConnectionString = "";
                SQL_LAST_ADMIT.ConnectionString = "";
                SQL_PROFILE_MSTR.ConnectionString = "";
                SQL_PASSPORT_DETAILS.ConnectionString = "";
                SQL_PERSONAL_INFORMATION.ConnectionString = "";

                SQL_PHIL_ADDRS.ConnectionString = "";
                SQL_IMPLEMENTATION.ConnectionString = "";
                SQL_VISA_STICKER_DETAILS.ConnectionString = "";
                SQL_RECOMMENDATION.ConnectionString = "";
                SQL_RAFFLE.ConnectionString = "";
                SQL_AGENDA.ConnectionString = "";
                SQL_APPROVAL.ConnectionString = "";
                SQL_AGENDA_LIST.ConnectionString = "";
                sql_releasing_.ConnectionString = "";
               
            }
            else
            {
                //string scrtcon = ConfigurationManager.ConnectionStrings["sample_connection"].ToString();
                
                var  con1 = string.Format("DATA SOURCE={0};PASSWORD={1};USER ID={2}", cboConnectionString.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), cboConnectionString.SelectedItem.GetFieldValue("PASSWORD").ToString(), cboConnectionString.SelectedItem.GetFieldValue("USERNAME").ToString());

                SQL_VISA_STICKER_SEQ.ConnectionString = con1;
                SQL_VISA_STICKER_SEQ.SelectCommand = string.Format("SELECT * FROM  VISA_STICKER_SEQ  WHERE SERIAL_NO_SEQ = '{0}'", txt_visastickerseq.Text.Trim());
                grid_visastickerseq.DataBind();
                grid_visastickerseq.DataSourceID = "SQL_VISA_STICKER_SEQ";

               
                SQL_APPLIC_MSTR.ConnectionString = con1;
               
                SQL_GRID_OPSMISC.ConnectionString =con1;
                SQL_GRID_OPSEXPR.ConnectionString= con1;
                SQL_GRID_ORMISC.ConnectionString= con1;
                SQL_GRID_OREXPR.ConnectionString =con1;
                SQL_GRID_ASSESSITEMS.ConnectionString= con1;
                SQL_VISAEXTNAPPL.ConnectionString= con1;
                SQL_LAST_ADMIT.ConnectionString= con1;
                SQL_PROFILE_MSTR.ConnectionString =con1;
                SQL_PASSPORT_DETAILS.ConnectionString= con1;
                SQL_PERSONAL_INFORMATION.ConnectionString= con1;

                SQL_PHIL_ADDRS.ConnectionString =con1;
                SQL_IMPLEMENTATION.ConnectionString =con1;
                SQL_VISA_STICKER_DETAILS.ConnectionString =con1;
                SQL_RECOMMENDATION.ConnectionString =con1;
                SQL_RAFFLE.ConnectionString= con1;
                SQL_AGENDA.ConnectionString =con1;
                SQL_APPROVAL.ConnectionString =con1;
              

                /// d kasama agenda list pag hindi main or aura ang office  MAIN OFFICE/BI SATELLITE OFFICE,SM AURA TOWER
                ///// 
                if (cboConnectionString.SelectedItem.GetFieldValue("LOCATION_NAME").ToString() == "MAIN OFFICE" || cboConnectionString.SelectedItem.GetFieldValue("LOCATION_NAME").ToString() == "BI SATELLITE OFFICE,SM AURA TOWER")
                {
                    SQL_AGENDA_LIST.ConnectionString = con1;
                }
                else
                {
                    SQL_AGENDA_LIST.ConnectionString = "DATA SOURCE=172.15.0.22:1521/BIVAIS;PASSWORD=bivims_appdbmain;USER ID=BIVIMSDB";

                }

                ///////////////////////////////

                sql_releasing_.ConnectionString= con1;
                
            }
            
            //SQL_APPLIC_MSTR.ProviderName   =  ConfigurationManager.ConnectionStrings["BIVAIS_DBLINK_OracleDataAccessClient"].ProviderName;
            // SQL_APPLIC_MSTR.ConnectionString  = ConfigurationManager.ConnectionStrings["BIVAIS_DBLINK_OracleDataAccessClient"].ConnectionString;

        }
        protected void cb_getdata_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }
        protected void grid_applic_mstr_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
          
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["APPLIC_CODE"].ToString() + "," + e.OldValues["STATUS_CODE"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "APPLIC_MSTR";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void grid_opsmisc_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
           
           using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
           {
            string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

            con.Open();
            using (OracleCommand cmd = new OracleCommand(sql, con))
            {
                cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["MOPSSTAT"].ToString() + "," + e.OldValues["MOPSAMT"].ToString() + "," + e.OldValues["TRANS_ID"].ToString());
                cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "OPSMISC";
                cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                cmd.ExecuteNonQuery();
            }
        }
    }
        protected void GRID_OPSEXPR_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {


            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["EOPSSTAT"].ToString() + "," + e.OldValues["EOPSAMT"].ToString() + "," + e.OldValues["TRANS_ID"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "OPSEXPR";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void GRID_ORMISC_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
     
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["MOPSNO"].ToString() + "," + e.OldValues["MORDATE"].ToString() + "," + e.OldValues["MORTIME"].ToString() + "," + e.OldValues["MORSTAT"].ToString() + "," + e.OldValues["MORAMT"].ToString() + "," + e.OldValues["PAYTYPE"].ToString() + "," + e.OldValues["PAYTYPENO"].ToString() + "," + e.OldValues["TRANS_ID"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "ORMISC";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void GRID_ASSESITEMS_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
           
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["ITEM_ID"].ToString() + "," + e.OldValues["ITEM_QTY"].ToString() + "," + e.OldValues["ITEM_FEE"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "ASSESS_ITEMS";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void GRID_ASSESITEMS_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            ////// DELETE ASSESS_ITEMS VALUE
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.Values["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.Values["ITEM_ID"].ToString() + "," + e.Values["ITEM_QTY"].ToString() + "," + e.Values["ITEM_FEE"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "ASSESS_ITEMS";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "DELETE";
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void grid_applic_mstr_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {

        }
        protected void GRID_OREXPR_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {


        

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["EOPSNO"].ToString() + "," + e.OldValues["EORSTAT"].ToString() + "," + e.OldValues["EORAMT"].ToString() + "," + e.OldValues["PAYTYPE"].ToString() + "," + e.OldValues["PAYTYPENO"].ToString() + "," + e.OldValues["EORDATE"].ToString() + "," + e.OldValues["EORTIME"].ToString() + "," + e.OldValues["TRANS_ID"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "OREXPR";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }

        }
        protected void GRID_VISAEXTNAPPL_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value =  e.OldValues["VALIDUNTIL"].ToString();
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "VISAEXTNAPPL";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }
        protected void grid_last_admit_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

     
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["PROFILE_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["ARRDATE"].ToString() + "," + e.OldValues["FLIGHTNO"].ToString() + "," + e.OldValues["IMMIGSTAT"].ToString() + "," + e.OldValues["PPTNO"].ToString() + "," + e.OldValues["ALWDSTAY"].ToString() + "," + e.OldValues["ACRITEM"].ToString() + "," + e.OldValues["DATENTRD"].ToString() + "," + e.OldValues["ANNREP"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "LAST_ADMIT";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_passport_details_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
          

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["PPTNUM"].ToString() + "," + e.OldValues["ISSUEDATE"].ToString() + "," + e.OldValues["EXPIRYDATE"].ToString() + "," + e.OldValues["COUNTRY"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "PASSPORT_DETAILS";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_personal_information_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
         
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["CIVIL_STATUS"].ToString() + "," + e.OldValues["BIRTHPLACE"].ToString() + "," + e.OldValues["OCCUPATION"].ToString() + "," + e.OldValues["HEIGHT"].ToString() + "," + e.OldValues["WEIGHT"].ToString() + "," + e.OldValues["HAIR_COLOR"].ToString() + "," + e.OldValues["EYE_COLOR"].ToString() + "," + e.OldValues["RACE"].ToString() + "," + e.OldValues["COMPLEXION"].ToString() + "," + e.OldValues["MARKS"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "PERSONAL_INFORMATION";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_philppine_address_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

        
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["PROVINCE"].ToString() + "," + e.OldValues["CTYMUN"].ToString() + "," + e.OldValues["VILLAGE"].ToString() + "," + e.OldValues["NO_STREET"].ToString() + "," + e.OldValues["ZIPCODE"].ToString() + "," + e.OldValues["TELNO"].ToString() + "," + e.OldValues["CELNO"].ToString() + "," + e.OldValues["EMAIL_ADDRS"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "PHIL_ADDRS";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_implementation_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {


            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["VISAEXTNO"].ToString() + "," + e.OldValues["FORMNO"].ToString() + "," + e.OldValues["CTRLNO"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "IMPLEMENTATION";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_visa_sticker_details_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
          
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["SERIAL_NUMBER"].ToString() + "," + e.OldValues["VISA_STICKER_NO"].ToString() + "," + e.OldValues["VISA_VALIDITY"].ToString() + "," + e.OldValues["VISA_STATUS"].ToString() + "," + e.OldValues["PASSPORT_NO"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "VISA_STICKER_DETAILS";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_recommendation_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
          
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["ORDREF_ID"].ToString() + "," + e.OldValues["OFFICER_ID"].ToString() + "," + e.OldValues["ACTION"].ToString() + "," + e.OldValues["VALIDFROM"].ToString() + "," + e.OldValues["VALIDUNTIL"].ToString() + "," + e.OldValues["DATEPRPD"].ToString() + "," + e.OldValues["STATUS"].ToString() + "," + e.OldValues["UPDATED_BY"].ToString() + "," + e.OldValues["INTERVIEWING_OFFICER"].ToString() + "," + e.OldValues["REVIEWING_OFFICER"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "RECOMMENDATION";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_raffle_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["OFFICER_ID"].ToString() + "," + e.OldValues["DATEPRPD"].ToString() + "," + e.OldValues["HEARING_DATE"].ToString() + "," + e.OldValues["HEARING_TIME"].ToString() + "," + e.OldValues["HO_INDEX"].ToString() + "," + e.OldValues["EVALUATED"].ToString() + "," + e.OldValues["HO_TYPE"].ToString() + "," + e.OldValues["SEC_HEARING_DATE"].ToString() + "," + e.OldValues["IMPLEM_DATE"].ToString() + "," + e.OldValues["BIOMETRICS_TIME"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "RAFFLE";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_agenda_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

        
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["AGENDA_ID"].ToString() + "," + e.OldValues["PRPDDATE"].ToString() + "," + e.OldValues["AGENDADATE"].ToString() + "," + e.OldValues["BOC1_ID"].ToString() + "," + e.OldValues["BOC2_ID"].ToString() + "," + e.OldValues["BOC3_ID"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "AGENDA";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_approval_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

         
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["APPRVD_BY"].ToString() + "," + e.OldValues["ACTION"].ToString() + "," + e.OldValues["DATEPRPD"].ToString() + "," + e.OldValues["DATEACTION"].ToString() + "," + e.OldValues["VALIDFROM"].ToString() + "," + e.OldValues["VALIDUNTIL"].ToString() + "," + e.OldValues["REMARKS"].ToString() + "," + e.OldValues["STATUS"].ToString() + "," + e.OldValues["DATE_ENCODED"].ToString() + "," + e.OldValues["TIME_ENCODED"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "APPROVAL";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_agenda_list_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

           
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["FOLDER_NO"].ToString() + "," + e.OldValues["APPLICANT_NAME"].ToString() + "," + e.OldValues["NATIONALITY"].ToString() + "," + e.OldValues["PETITIONER"].ToString() + "," + e.OldValues["NAME_DEPENDENTS"].ToString() + "," + e.OldValues["VISA_TYPE"].ToString() + "," + e.OldValues["VALIDITY"].ToString() + "," + e.OldValues["HEARING_OFFICER"].ToString() + "," + e.OldValues["OFFICE"].ToString() + "," + e.OldValues["AGENDA_DATE"].ToString() + "," + e.OldValues["AGENDA_ID"].ToString() + "," + e.OldValues["LOCATION_ID"].ToString() + "," + e.OldValues["PREPARED_BY"].ToString() + "," + e.OldValues["PREPARED_DATE"].ToString() + "," + e.OldValues["PREPARED_TIME"].ToString() + "," + e.OldValues["ORDATE"].ToString() + "," + e.OldValues["BDATE"].ToString() + "," + e.OldValues["NO_DEPENDENTS"].ToString() + "," + e.OldValues["YRS_VALIDITY"].ToString() + "," + e.OldValues["DEPENDENT"].ToString() + "," + e.OldValues["GROUP_NO"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "AGENDA_LIST";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void grid_releasing_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

         
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["RLSDTO"].ToString() + "," + e.OldValues["ACCRID"].ToString() + "," + e.OldValues["NAME"].ToString() + "," + e.OldValues["RELATION"].ToString() + "," + e.OldValues["ADDRESS"].ToString() + "," + e.OldValues["CONTACTNO"].ToString() + "," + e.OldValues["DATERLSD"].ToString() + "," + e.OldValues["TIMERLSD"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "RELEASING";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        private string clientPCname()
        {
            //string computer_name = System.Net.Dns.GetHostEntry(Request.UserHostName).HostName;

            //return computer_name;
            return Session["USER_ID"].ToString();

        }

        private string clientIP()
        {
            //string workstation_ip = Request.UserHostAddress;

            //return workstation_ip;

            return Session["USER_ID"].ToString();
        }

        protected void grid_profile_mstr_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {


            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["PROFILE_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["LASTNAME"].ToString() + "," + e.OldValues["FIRSTNAME"].ToString() + "," + e.OldValues["MIDDLENAME"].ToString() + "," + e.OldValues["CTRY_CITZ"].ToString() + "," + e.OldValues["BDATE"].ToString() + "," + e.OldValues["GENDER"].ToString() + "," + e.OldValues["FULLNAME"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "PROFILE_MSTR";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }

        }
        
        protected void GRID_ORMISC_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.NewValues["MORNO"].ToString() + "," + e.NewValues["MOPSNO"].ToString() + "," + e.NewValues["MORDATE"].ToString() + "," + e.NewValues["MORTIME"].ToString() + "," + e.NewValues["MORSTAT"].ToString() + "," + e.NewValues["MORAMT"].ToString() + "," + e.NewValues["TELLER"].ToString() + "," + e.NewValues["PAYTYPE"].ToString() + "," + e.NewValues["PAYTYPENO"].ToString() + "," + e.NewValues["TRANS_ID"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "ORMISC";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "INISERT";
                    cmd.ExecuteNonQuery();
                }
            }

        }

        protected void GRID_OREXPR_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["APPLIC_ID"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.NewValues["EORNO"].ToString() + "," + e.NewValues["EOPSNO"].ToString() + "," + e.NewValues["EORSTAT"].ToString() + "," + e.NewValues["EORAMT"].ToString() + "," + e.NewValues["TELLER"].ToString() + "," + e.NewValues["PAYTYPE"].ToString() + "," + e.NewValues["PAYTYPENO"].ToString() + "," + e.NewValues["EORDATE"].ToString() + "," + e.NewValues["EORTIME"].ToString() + "," + e.NewValues["TRANS_ID"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "OREXPR";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "INISERT";
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void CB_VISA_SEQ_Callback(object sender, CallbackEventArgsBase e)
        {


            SQL_VISA_STICKER_SEQ.SelectCommand = string.Format("SELECT * FROM  VISA_STICKER_SEQ  WHERE SERIAL_NO_SEQ = '{0}'", txt_visastickerseq.Text.Trim());
            grid_visastickerseq.DataBind();
            grid_visastickerseq.DataSourceID = "SQL_VISA_STICKER_SEQ";
        }

        protected void grid_visastickerseq_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO BIVAIS_LOGS (APPLIC_ID, OLD_VALUES, TABLE_NAME, LOCATION_ID, WORKSTATION_NAME, WORKSTATION_IP, USERNAME, USER_ID, DATE_UPDATED, ACTION ) VALUES (:APPLIC_ID, :OLD_VALUES, :TABLE_NAME, :LOCATION_ID, :WORKSTATION_NAME, :WORKSTATION_IP, :USERNAME, :USER_ID, :DATE_UPDATED, :ACTION)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = e.NewValues["SERIAL_NO_SEQ"];
                    cmd.Parameters.Add(":OLD_VALUES", OracleDbType.Varchar2).Value = (e.OldValues["SERIAL_NO_SEQ"].ToString() + "," + e.OldValues["STATUS"].ToString() + "," + e.OldValues["REMARKS"].ToString());
                    cmd.Parameters.Add(":TABLE_NAME", OracleDbType.Varchar2).Value = "VISA_STICKER_SEQ";
                    cmd.Parameters.Add(":LOCATION_ID", OracleDbType.Varchar2).Value = cboConnectionString.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();
                    cmd.Parameters.Add(":WORKSTATION_NAME", OracleDbType.Varchar2).Value = clientPCname();
                    cmd.Parameters.Add(":WORKSTATION_IP", OracleDbType.Varchar2).Value = clientIP();
                    cmd.Parameters.Add(":USERNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "UPDATE";
                    cmd.ExecuteNonQuery();
                }
            }





        }
    }
}
using System;
using System.Configuration;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using BIIS_PORTAL._1Public;
using System.IO;
using System.Collections;
using System.Diagnostics;

namespace BIIS_PORTAL.cis
{
    public partial class cis_main : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
           
            if (IsPostBack)
            {
                string mystring = txt_searchNumber.Text.ToUpper();
                string[] parts = mystring.Split(' ');
                string fullname_1 = string.Join("%", parts);
                Array.Reverse(parts);
                string fullname_2 = string.Join("%", parts);

                SqlDataSource1.SelectCommand = string.Format("SELECT ICARDMSTR.APPLICATIONID, ICARDMSTR.ACRNUMBER, ICARDMSTR.LASTNAME ||',' ||  ' ' || ICARDMSTR.GIVENNAME || '' || ICARDMSTR.MIDDLENAME AS FULLNAME, ICARDMSTR.GENDER, ICARDMSTR.SPOUSENAME, ICARDMSTR.ORNUMBER , ASIOFILE_MSTR.ATAP_NO FROM ICARDMSTR  INNER JOIN ASIOFILE_MSTR ON ICARDMSTR.APPLICATIONID = ASIOFILE_MSTR.APPLICATIONID WHERE ASIOFILE_MSTR.ATAP_NO = '{0}' OR ICARDMSTR.APPLICATIONID = '{0}' OR ICARDMSTR.ACRNUMBER = '{0}' OR ICARDMSTR.ORNUMBER = '{0}' OR ICARDMSTR.FULLNAME LIKE '%{1}%'  OR ICARDMSTR.FULLNAME LIKE '%{2}%'", txt_searchNumber.Text.Replace(" ", "%"), fullname_1, fullname_2);
                gridview_HITS.DataBind();
             //   travek_verification();
            }
            else {
                //Session["acr_no"] = "";
            }
            //if (IsCallback) {
            
            //    travek_verification();
            //}
        }
        protected void CB_GETINFO_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string grid_get_value = gridview_HITS.GetRowValues(gridview_HITS.FocusedRowIndex, "APPLICATIONID").ToString();
            Session["grid_get_value"] = grid_get_value;

            form_personal_info.DataBind();

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["ICARDDB_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT CMFINGERID, CMFINGERIMAGE FROM FINGERPRINTS WHERE APPLICATIONID = '{0}' OR ACRNUMBER = '{0}' AND CMFINGERID IN ('1', '6') ", grid_get_value);

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            if (dr["CMFINGERID"].ToString() == "1")
                            {
                                right_thumb.Value = (dr.GetValue(1) as byte[]);
                            }
                            else if (dr["CMFINGERID"].ToString() == "6")
                            {
                                left_thumb.Value = (dr.GetValue(1) as byte[]);
                            }
                        }
                    }
                }
            }
        }
        protected void CB_TRAVEL_DERO_Callback(object sender, CallbackEventArgsBase e)
        {
            travek_verification();
        }
       
        protected void grid_value_hits_Callback(object sender, CallbackEventArgsBase e)
        {

            // for grid popup
            string mystring = txt_searchNumber.Text.ToUpper();
            string[] parts = mystring.Split(' ');
            string fullname_1 = string.Join("%", parts);
             Array.Reverse(parts);
            string fullname_2 = string.Join("%", parts);
           
            SqlDataSource1.SelectCommand = string.Format("SELECT ICARDMSTR.APPLICATIONID, ICARDMSTR.ACRNUMBER, ICARDMSTR.LASTNAME ||',' ||  ' ' || ICARDMSTR.GIVENNAME || '' || ICARDMSTR.MIDDLENAME AS FULLNAME, ICARDMSTR.GENDER, ICARDMSTR.SPOUSENAME, ICARDMSTR.ORNUMBER , ASIOFILE_MSTR.ATAP_NO FROM ICARDMSTR  INNER JOIN ASIOFILE_MSTR ON ICARDMSTR.APPLICATIONID = ASIOFILE_MSTR.APPLICATIONID WHERE ASIOFILE_MSTR.ATAP_NO = '{0}' OR ICARDMSTR.APPLICATIONID = '{0}' OR ICARDMSTR.ACRNUMBER = '{0}' OR ICARDMSTR.ORNUMBER = '{0}' OR ICARDMSTR.FULLNAME LIKE '%{1}%'  OR ICARDMSTR.FULLNAME LIKE '%{2}%'", txt_searchNumber.Text.Replace(" ", "%").ToUpper(), fullname_1, fullname_2);
                //gridview_HITS.DataSourceID = "SqlDataSource1";
              gridview_HITS.DataBind();
            }



        protected void cb_print_RA7919_Callback(object source, CallbackEventArgs e)
        {
            Session["acr_no"] = acr_no.Value;
            var RA_7919 = Session["acr_no"];
        }


        protected void cb_print_ICARD_Callback(object source, CallbackEventArgs e)
        {
            Session["acrIcard"] = acr_no.Value;
            var icard_no = Session["acrIcard"];
        }
        protected void cb_print_ACR_Callback(object source, CallbackEventArgs e)
        {
            Session["icard"] = acr_no.Value;
            var icard_no = Session["icard"];

           Session["name_acr_label"] = txt_lastname.Text + "," + txt_firstname.Text + " " + txt_middlename.Text;
        }
        public void travek_verification()
        {
            string condition_name = "";
            string birthdate1 = "";
            condition_name = string.Format(" (FULLNAME LIKE '{0}%'", txt_lastname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_firstname.Text.ToString().Replace(" ", "").ToUpper());
            condition_name = condition_name + string.Format(" OR FULLNAME LIKE '{0}%'", txt_firstname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_lastname.Text.ToString().Replace(" ", "").ToUpper());
            
            if (txt_middlename.Value != null)
            {
                condition_name = condition_name + String.Format(" OR FULLNAME LIKE '{0}%'", txt_lastname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_firstname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_middlename.Text.ToString().Replace(" ", "").ToUpper());
                condition_name = condition_name + String.Format(" OR FULLNAME LIKE '{0}%')", txt_firstname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_lastname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_middlename.Text.ToString().Replace(" ", "").ToUpper());
            }
            else
            {
                condition_name = condition_name + string.Format(")");
            }
            if (txt_bdate.Value != null)
            {
                birthdate1 = String.Format(" AND BDATE = '{0}'", Convert.ToDateTime(txt_bdate.Text).ToString("dd-MMM-yy").ToUpper());
            }
            var passport_value = "";
            if (passport_no.Value != null) {

                passport_value = string.Format("TRAVEL_DOC_NUM = '{0}'", passport_no.Text.Replace(" ", "").ToUpper());
            }
            SQL_travel_dero.SelectCommand = string.Format("SELECT LASTNAME || ', ' || ' ' || GIVENNAME || ' ' || MIDDLENAME AS FULLNAME, BDATE, TRAVEL_DATE, TRAVEL_TYPE FROM TRAVEL_MSTR WHERE {0}  ORDER BY TRAVEL_DATE DESC", passport_value);
            
            GRID_TRAVEL.DataSourceID = "SQL_travel_dero";
            GRID_TRAVEL.DataBind();
        }

        protected void GRID_TRAVEL_PageIndexChanged(object sender, EventArgs e)
        {
            travek_verification();
            
        }

        //protected void sample_Click(object sender, EventArgs e)
        //{
        //    Process p = new Process();
        //    p.StartInfo.FileName = @"C:\Users\Administrator\Desktop\SYSTEM\WindowsApplication1\publish\Setup.exe";
        //    p.Start();
        //}
    }
}

        
   

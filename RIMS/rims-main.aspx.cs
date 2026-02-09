using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.RIMS
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //DateTime now = DateTime.Now;
            //DateTime modifiedDatetime = now.AddMonths(2);
            //SAMPLE.ForeColor = System.Drawing.Color.Red;
            //SAMPLE.Text =  modifiedDatetime.ToString("dd MMM yyyy");



            if (gridviewHITS.IsCallback)
            {
                var dateofbirth = "";
                string mystring = txt_searchNumber.Text.ToUpper();
                string[] parts = mystring.Split(' ');

                //string a = parts[0];

                //string b = parts[1];

                //string c = parts[2];

                //TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{1}', 'MM/dd/yyyy'))

                string fullname_1 = string.Join("", parts);
                Array.Reverse(parts);
                string fullname_2 = string.Join("", parts);

                if (date_of_birth.Value != null)
                {
                    dateofbirth = string.Format(" AND PROFILE_MSTR.BDATE = TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) ", date_of_birth.Text);
                }
                SqlDataSource1.SelectCommand = string.Format("SELECT  APPLIC_MSTR.APPLIC_ID, APPLIC_MSTR.APPLIC_CODE,  PROFILE_MSTR.LASTNAME ||',' ||  ' ' || PROFILE_MSTR.FIRSTNAME || '' || PROFILE_MSTR.MIDDLENAME AS FULLNAME, PROFILE_MSTR.GENDER, PROFILE_MSTR.BDATE FROM APPLIC_MSTR  INNER JOIN PROFILE_MSTR ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID WHERE (APPLIC_MSTR.APPLIC_ID = '{0}' OR PROFILE_MSTR.FULLNAME LIKE '{1}%'  OR PROFILE_MSTR.FULLNAME LIKE '{2}%') {3}", txt_searchNumber.Text.Replace(" ", "%"), fullname_1, fullname_2, dateofbirth);
                gridviewHITS.DataBind();
            }
            else
            {

            }
        }
        protected void cb_get_data_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }
        protected void grid_dependents_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["RECORDS_ID"] = Session["EXPAND"];
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
        }
        protected void get_vims_records_date_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            
            string grid_value = gridviewHITS.GetRowValues(gridviewHITS.FocusedRowIndex, "APPLIC_ID").ToString();

            Session["GRID_APPLIC_ID"] = grid_value;
            string grid_CODE = gridviewHITS.GetRowValues(gridviewHITS.FocusedRowIndex, "APPLIC_CODE").ToString();
            


            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_RIMS_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT RETENTION_TOTAL FROM RECORD_DISPOSITION_SCHED WHERE APPLIC_CODE = '{0}'", grid_CODE);

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {

                            Session["APPLICCODE"] = dr.GetValue(0);
                            
                        } 
                    }
                }
            }
            
        }
        protected void grid_filelocation_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void grid_servicing_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["ISSUED_DATE"] = DateTime.Now;
            e.NewValues["ISSUED_BY_ID"] = Session["USER_ID"];
            e.NewValues["ISSUED_BY"] = Session["FULLNAME"];
        }
        //protected void grid_servicing_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        //{
        //    e.NewValues["RETURNED_DATE"] = DateTime.Now;
        //    e.NewValues["RETURNED_TO_ID"] = Session["USER_ID"];
        //    e.NewValues["RETURNED_TO"] = Session["FULLNAME"];
        //}

        protected void grid_servicing_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["RETURNED_DATE"] = DateTime.Now;
            e.NewValues["RETURNED_TO_ID"] = Session["USER_ID"];
            e.NewValues["RETURNED_TO"] = Session["FULLNAME"];
        }
        protected void grid_filelocation_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
        }
        protected void cb_grid_hits_Callback(object sender, CallbackEventArgsBase e)
        {
            var dateofbirth = "";
            string mystring = txt_searchNumber.Text.ToUpper();
            string[] parts = mystring.Split(' ');
            string fullname_1 = string.Join("", parts);
            Array.Reverse(parts);
            string fullname_2 = string.Join("", parts);
            
            if (date_of_birth.Value != null)
            {
                dateofbirth = string.Format(" AND PROFILE_MSTR.BDATE = TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) ", date_of_birth.Text);
            }

            SqlDataSource1.SelectCommand = string.Format("SELECT  APPLIC_MSTR.APPLIC_ID, APPLIC_MSTR.APPLIC_CODE,  PROFILE_MSTR.LASTNAME ||',' ||  ' ' || PROFILE_MSTR.FIRSTNAME || '' || PROFILE_MSTR.MIDDLENAME AS FULLNAME, PROFILE_MSTR.GENDER, PROFILE_MSTR.BDATE FROM APPLIC_MSTR  INNER JOIN PROFILE_MSTR ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID WHERE (APPLIC_MSTR.APPLIC_ID = '{0}' OR PROFILE_MSTR.FULLNAME LIKE '{1}%'  OR PROFILE_MSTR.FULLNAME LIKE '{2}%') {3} ", txt_searchNumber.Text.Replace(" ", "%"), fullname_1, fullname_2, dateofbirth);
            gridviewHITS.DataBind();
            
            // logs //
            
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_RIMS_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO RIMS_LOGS (SEARCH_PARAMETER, DATE_TIME_ACCESS, USER_FULLNAME, USER_ID) VALUES (:SEARCH_PARAMETER, :DATE_TIME_ACCESS, :USER_FULLNAME, :USER_ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":SEARCH_PARAMETER", OracleDbType.Varchar2).Value = txt_searchNumber.Value;
                    cmd.Parameters.Add(":DATE_TIME_ACCESS", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                   
                    cmd.ExecuteNonQuery();
                }
            }
            //logs
        }

        protected void grid_records_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
        }
    }
}
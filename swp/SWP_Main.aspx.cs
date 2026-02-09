using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.SWP
{
    public partial class SWP_Main : System.Web.UI.Page
    {
        protected void Page_Init(object sender, EventArgs e)
        {
          
            //RECOMMENDATION
            txt_prepared_by.Value = Session["FULLNAME"];
            txt_date_prepared.Date = DateTime.Now;

            //APPROVAL
            txt_prepared.Date = DateTime.Now;
            txt_approval_prepared.Value = Session["FULLNAME"];
            txt_date_approved.Date = DateTime.Now;


            //RECOMMENDATION DATE
            txt_valid_from.Date = DateTime.Now;
            //txt_valid_until.Date = txt_valid_from.Date.AddMonths(+3);
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            //  txt_valid_until.Date = txt_valid_from.Date.AddMonths(+3);
            
        }

        protected void cb_getprofile_data_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

            Session["swp_number"] = "";
           
            SQL_profiledata.SelectCommand = string.Format("SELECT  APPLIC_MSTR.APPLIC_ID,  TO_CHAR(PROFILE_MSTR.BDATE,'DD MON YYYY') as BDATE, PROFILE_MSTR.GENDER, PROFILE_MSTR.CTRY_CITZ, APPLIC_TYPE.APPLIC_DESC,  APPLIC_STATUS.STATUS_DESC, PROFILE_MSTR.LASTNAME || ','|| PROFILE_MSTR.FIRSTNAME || '' || PROFILE_MSTR.MIDDLENAME AS FULLNAMEPROFILE,  USER_MSTR.FULLNAME, PROFILE_MSTR.LASTNAME, PROFILE_MSTR.FIRSTNAME , PROFILE_MSTR.MIDDLENAME FROM BIVIMSDBA.APPLIC_MSTR INNER JOIN BIVIMSDBA.PROFILE_MSTR   ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID  INNER JOIN BIVIMSDBA.APPLIC_TYPE  ON APPLIC_MSTR.APPLIC_CODE = APPLIC_TYPE.APPLIC_CODE  INNER JOIN BIVIMSDBA.APPLIC_STATUS ON APPLIC_MSTR.STATUS_CODE = APPLIC_STATUS.STATUS_CODE  INNER JOIN BIVIMSDBA.USER_MSTR  ON APPLIC_MSTR.USER_ID = USER_MSTR.USER_ID WHERE APPLIC_MSTR.APPLIC_ID = '{0}' AND APPLIC_CODE in ( '050', '072')", txt_searchNumber.Text.Trim());

            form_profile.DataBind();

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["ICARDDB26_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT IMG_STREAM FROM IMAGE_MSTR WHERE APPLIC_ID = '{0}' ", txt_searchNumber.Text.Trim());

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            try
                            {
                                PASSPORT_IMAGE.Value = (dr.GetValue(0) as byte[]);
                            }
                            catch (Exception)
                            {
                            }

                        }
                    }
                }
            }
            //FOR TRANSACTION HISTORY
            SQL_transaction.SelectCommand = string.Format("SELECT  APPLIC_MSTR.APPLIC_ID,  TO_CHAR(PROFILE_MSTR.BDATE,'DD MON YYYY') as BDATE, PROFILE_MSTR.GENDER,PROFILE_MSTR.CTRY_CITZ, APPLIC_TYPE.APPLIC_DESC,  APPLIC_STATUS.STATUS_DESC, PROFILE_MSTR.LASTNAME || ','|| PROFILE_MSTR.FIRSTNAME || '' || PROFILE_MSTR.MIDDLENAME AS FULLNAMEPROFILE, SWP_MSTR.VALID_FROM, SWP_MSTR.VALID_UNTIL FROM BIVIMSDBA.APPLIC_MSTR INNER JOIN BIVIMSDBA.PROFILE_MSTR   ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID  INNER JOIN BIVIMSDBA.APPLIC_TYPE  ON APPLIC_MSTR.APPLIC_CODE = APPLIC_TYPE.APPLIC_CODE  INNER JOIN BIVIMSDBA.APPLIC_STATUS ON APPLIC_MSTR.STATUS_CODE = APPLIC_STATUS.STATUS_CODE  INNER JOIN BIVIMSDBA.SWP_MSTR ON SWP_MSTR.APPLIC_ID = APPLIC_MSTR.APPLIC_ID  WHERE (LASTNAME = '{0}' AND FIRSTNAME = '{1}' AND BDATE = '{2}') AND STATUS_CODE = '081' and APPLIC_CODE in ( '050', '072')", LASTNAME.Text, FIRSTNAME.Text, txt_date_of_birth.Text);
            TRANSACTION_GRID.DataSourceID = "SQL_transaction";
            TRANSACTION_GRID.DataBind();
        }
        protected void cb_update_date_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
           txt_valid_until.Date = txt_valid_from.Date.AddMonths(+3);
        }
        protected void cb_save_recommendation_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            
            var A = txt_valid_from.Date;
            var B = txt_valid_until.Date;


            try
            {
                using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
                {
                    string ipsql = string.Format("UPDATE APPLIC_MSTR SET STATUS_CODE = :STATUS_CODE WHERE APPLIC_ID = '{0}'", txt_searchNumber.Text.Trim());

                    con.Open();
                    using (OracleCommand cmd = new OracleCommand(ipsql, con))
                    {
                        cmd.Parameters.Add("STATUS_CODE", OracleDbType.Varchar2).Value = "061";

                        cmd.ExecuteNonQuery();
                    }

                    string sql = string.Format("INSERT INTO RECOMMENDATION  (APPLIC_ID, OFFICER_ID, USER_ID, ACTION, VALIDFROM, VALIDUNTIL, DATEPRPD, REMARKS ) VALUES (:APPLIC_ID, :OFFICER_ID, :USER_ID, :ACTION, :VALIDFROM, :VALIDUNTIL, :DATEPRPD, :REMARKS)");

                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = txt_searchNumber.Text.Trim();
                        cmd.Parameters.Add("OFFICER_ID", OracleDbType.Varchar2).Value = txt_recommended.Value;
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("ACTION", OracleDbType.Varchar2).Value = "FOR APPROVAL";
                        cmd.Parameters.Add("VALIDFROM", OracleDbType.Date).Value = txt_valid_from.Date;
                        cmd.Parameters.Add("VALIDUNTIL", OracleDbType.Date).Value = txt_valid_until.Date;
                        cmd.Parameters.Add("DATEPRPD", OracleDbType.Date).Value = DateTime.Today;
                        cmd.Parameters.Add("REMARKS", OracleDbType.Varchar2).Value = txt_note.Text.ToUpper();

                        cmd.ExecuteNonQuery();
                    }

                    sql = string.Format("INSERT INTO PETITIONER (APPLIC_ID, PET_ID, PET_NAME, PET_ADDRESS, POSITION, NATURE_OF_BUSINESS ) VALUES (:APPLIC_ID, :PET_ID, :PET_NAME, :PET_ADDRESS, :POSITION, :NATURE_OF_BUSINESS )");

                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = txt_searchNumber.Text.Trim();
                        cmd.Parameters.Add("PET_ID", OracleDbType.Varchar2).Value = "";
                        cmd.Parameters.Add("PET_NAME", OracleDbType.Varchar2).Value = txt_petitioner_company.Text;
                        cmd.Parameters.Add("PET_ADDRESS", OracleDbType.Varchar2).Value = txt_address.Text.ToUpper();
                        cmd.Parameters.Add("POSITION", OracleDbType.Varchar2).Value = txt_position_applied.Text.ToUpper();
                        cmd.Parameters.Add("NATURE_OF_BUSINESS", OracleDbType.Varchar2).Value = txt_nature_of_business.Text.ToUpper();

                        cmd.ExecuteNonQuery();
                    }
                }

            }

            catch (Exception ex)
            {
                lblMsg.Text = "Temporary error encountered. Please CALL MISD. Details: " + ex.Message;
            }




        }
        protected void cb_save_approval_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {


            try
            {

                using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
                {
                    string ipsql = string.Format("UPDATE APPLIC_MSTR SET STATUS_CODE = :STATUS_CODE WHERE APPLIC_ID = '{0}'", txt_searchNumber.Text.Trim());

                    con.Open();
                    using (OracleCommand cmd = new OracleCommand(ipsql, con))
                    {
                        cmd.Parameters.Add("STATUS_CODE", OracleDbType.Varchar2).Value = "081";

                        cmd.ExecuteNonQuery();
                    }

                    string sql = string.Format("INSERT INTO  APPROVAL (APPLIC_ID, USER_ID, APPRVD_BY, ACTION, DATEPRPD, DATEACTION, VALIDFROM, VALIDUNTIL, REMARKS ) VALUES (:APPLIC_ID, :USER_ID, :APPRVD_BY, :ACTION, :DATEPRPD, :DATEACTION, :VALIDFROM, :VALIDUNTIL, :REMARKS)");

                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = txt_searchNumber.Text.Trim();
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("APPRVD_BY", OracleDbType.Varchar2).Value = txt_approved.Value;
                        cmd.Parameters.Add("ACTION", OracleDbType.Varchar2).Value = "APPROVED";
                        cmd.Parameters.Add("DATEPRPD", OracleDbType.Date).Value = txt_date_approved.Date;
                        cmd.Parameters.Add("DATEACTION", OracleDbType.Date).Value = DateTime.Now;
                        cmd.Parameters.Add("VALIDFROM", OracleDbType.Date).Value = txt_valid_from.Date;
                        cmd.Parameters.Add("VALIDUNTIL", OracleDbType.Date).Value = txt_valid_until.Date;
                        cmd.Parameters.Add("REMARKS", OracleDbType.Varchar2).Value = txt_notes_approval.Text.ToUpper();
                        cmd.ExecuteNonQuery();
                    }
                    sql = string.Format("INSERT INTO  RELEASING (APPLIC_ID, RLSDTO, DATERLSD, TIMERLSD, USER_ID ) VALUES (:APPLIC_ID, :RLSDTO, :DATERLSD, :TIMERLSD, :USER_ID)");

                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = txt_searchNumber.Text.Trim();
                        cmd.Parameters.Add("RLSDTO", OracleDbType.Varchar2).Value = "1";
                        cmd.Parameters.Add("DATERLSD", OracleDbType.Date).Value = DateTime.Now;
                        cmd.Parameters.Add("TIMERLSD", OracleDbType.Varchar2).Value = DateTime.Now.ToString("hh:mm:ss");
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];

                        cmd.ExecuteNonQuery();
                    }
                    // var new_swp_no = getSWPnextID();
                    sql = string.Format("INSERT INTO  SWP_MSTR (APPLIC_ID, SWP_NO, VALID_FROM, VALID_UNTIL, POSITION, DATE_CREATED, USER_ID ) VALUES (:APPLIC_ID, :SWP_NO, :VALID_FROM, :VALID_UNTIL, :POSITION, :DATE_CREATED, :USER_ID )");

                    using (OracleCommand cmd = new OracleCommand(sql, con))
                    {
                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.Varchar2).Value = txt_searchNumber.Text.Trim();
                        cmd.Parameters.Add("SWP_NO", OracleDbType.Varchar2).Value = Session["swp_number"];
                        cmd.Parameters.Add("VALID_FROM", OracleDbType.Date).Value = txt_valid_from.Date;
                        cmd.Parameters.Add("VALID_UNTIL", OracleDbType.Date).Value = txt_valid_until.Date;
                        cmd.Parameters.Add("POSITION", OracleDbType.Varchar2).Value = txt_position_applied.Text.ToUpper();
                        cmd.Parameters.Add("DATE_CREATED", OracleDbType.Date).Value = DateTime.Now;
                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];

                        cmd.ExecuteNonQuery();
                    }



                }

                DateTime D1 = txt_valid_from.Date;
                DateTime D2 = txt_valid_until.Date;
                int DAYS = (D2 - D1).Days / 30;
                Session["DATERANGE_VALUE"] = DAYS;
                var name_count = "";
                if (DAYS == 1)
                {
                    name_count = "one";
                }
                else if (DAYS == 2)
                {
                    name_count = "two";
                }
                else if (DAYS == 3)
                {
                    name_count = "three";
                }
                else
                {
                    name_count = "one";
                }
                Session["NAME_COUNT"] = name_count;

            }
            catch (Exception ex)
            {
                lblMsg.Text = "Temporary error encountered. Please CALL MISD. Details: " + ex.Message;
            }

           


        }
        public void getSWPnextID()
        {
            try
            {
                var officer_initial = "";
                using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
                {
                    con.Open();
                    using (OracleCommand cmd = con.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = string.Format("SELECT NAME_INITIAL FROM SWP_OFFICER WHERE OFFICER_ID = '{0}'", txt_approved.Value);
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                officer_initial = dr[0].ToString();
                            }
                        }
                    }
                }
               
                var SWP_NO_temp = "SWP-" + officer_initial + "/" + "101" + "-" + DateTime.Now.ToString("yy") + "-" ; 
               
                                txt_swp.Text = SWP_NO_temp;
                                Session["swp_number"] = txt_swp.Text + txt_docket_no.Text.ToUpper();
                
            }
            catch { }
        }
        protected void CB_swp_number_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
           getSWPnextID();
        }
        protected void print_cert_swp_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["applic_print"] = txt_searchNumber.Text.Trim();

            //Session["USER_ID"] = "F6B7DB7C69B742D8A80EC338B72044A7";

            Session["approved_by"] = txt_approved.Text;

        }

        protected void print_cert_swp_FINAL_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

        }

       
    }
}
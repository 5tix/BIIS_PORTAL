using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Diagnostics;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using DevExpress.Web;

namespace BIIS_PORTAL.cis
{
    public partial class dual_main : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void cb_getinfo_fromgrid_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

            string grid_get_profile = application_inbox.GetRowValues(application_inbox.FocusedRowIndex, "PROFILE_ID").ToString();
            string grid_get_applic = application_inbox.GetRowValues(application_inbox.FocusedRowIndex, "APPLIC_ID").ToString();


            SQL_PROFILEGET.SelectCommand = string.Format("SELECT * FROM PROFILE_MSTR WHERE PROFILE_ID = '{0}'", grid_get_profile);
            formpassportdetails.DataBind();

            Session["PROFILE_ID_GRIN"] = grid_get_profile;
            Session["APPLIC_ID_GRIN"] = grid_get_applic;
            var b = createGroupID();
        }
        private string createGroupID()
        {
            return Guid.NewGuid().ToString();
        }

        protected void cb_generateid_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string principalID = grid_petition.GetRowValues(grid_petition.FocusedRowIndex, "PRINCIPAL_ID").ToString();
            group_id.Text = principalID;
            Session["dependentID"] = principalID;
        }
        protected void insert_profile_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            string morno = "";
            string eorno = "";
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT A.MORNO, B.EORNO FROM ORMISC A, OREXPR B WHERE A.APPLIC_ID = B.APPLIC_ID AND A.APPLIC_ID = '{0}'", Session["APPLIC_ID_GRIN"]);

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        if (dr.Read())
                        {
                            morno = dr.GetValue(0).ToString();
                            eorno = dr.GetValue(1).ToString();
                        }
                    }
                }
            }
            
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_APPLIC_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO PROFILE_DUAL(PETITIONER_ID, PRINCIPAL_ID, DEPENDENT_ID, DOCKET_NO, APPLIC_ID, PROFILE_ID, LASTNAME, FIRSTNAME, MIDDLENAME, FULLNAME, GENDER, BDATE, PLACE_OF_BIRTH, PASSPORT_NO, COUNTRY_CODE, DATE_OATH, MORNO, EORNO, OFFICE_RECEIPT, APPLICATION_TYPE, UP_BY_USERID, UP_USER_DATE) VALUES (:PETITIONER_ID , :PRINCIPAL_ID, :DEPENDENT_ID, :DOCKET_NO, :APPLIC_ID, :PROFILE_ID, :LASTNAME, :FIRSTNAME, :MIDDLENAME, :FULLNAME, :GENDER, :BDATE, :PLACE_OF_BIRTH, :PASSPORT_NO, :COUNTRY_CODE, :DATE_OATH, :MORNO, :EORNO, :OFFICE_RECEIPT, :APPLICATION_TYPE, :UP_BY_USERID, :UP_USER_DATE)  ");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":PETITIONER_ID", OracleDbType.Varchar2).Value = createGroupID();
                    if (txt_application.Text == "PRINCIPAL")
                    {
                        cmd.Parameters.Add(":PRINCIPAL_ID", OracleDbType.Varchar2).Value = createGroupID();
                    }
                    else
                    {
                        cmd.Parameters.Add(":PRINCIPAL_ID", OracleDbType.Varchar2).Value = "";
                    }
                    if (txt_application.Text == "DEPENDENT")
                    {
                        cmd.Parameters.Add(":DEPENDENT_ID", OracleDbType.Varchar2).Value = Session["dependentID"];
                    }
                    else
                    {
                        cmd.Parameters.Add(":DEPENDENT_ID", OracleDbType.Varchar2).Value = "";
                    }
                    cmd.Parameters.Add(":DOCKET_NO", OracleDbType.Varchar2).Value = "";
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = Session["APPLIC_ID_GRIN"];
                    cmd.Parameters.Add(":PROFILE_ID", OracleDbType.Varchar2).Value = Session["PROFILE_ID_GRIN"];
                    cmd.Parameters.Add(":LASTNAME", OracleDbType.Varchar2).Value = txt_lastname.Text.ToUpper();
                    cmd.Parameters.Add(":FIRSTNAME", OracleDbType.Varchar2).Value = txt_firstname.Text.ToUpper();
                    cmd.Parameters.Add(":MIDDLENAME", OracleDbType.Varchar2).Value = txt_middlename.Text.ToUpper();
                    cmd.Parameters.Add(":FULLNAME", OracleDbType.Varchar2).Value = txt_lastname.Text.ToUpper() + "," + " " + txt_firstname.Text.ToUpper() + " " + txt_middlename.Text.ToUpper();
                    cmd.Parameters.Add(":GENDER", OracleDbType.Varchar2).Value = txt_gender.Text.ToUpper();
                    cmd.Parameters.Add(":BDATE", OracleDbType.Date).Value = txt_bdate.Date;
                    cmd.Parameters.Add(":PLACE_OF_BIRTH", OracleDbType.Varchar2).Value = txt_placebirth.Text.ToUpper();
                    cmd.Parameters.Add(":PASSPORT_NO", OracleDbType.Varchar2).Value = txt_passportNo.Text.ToUpper();
                    cmd.Parameters.Add(":COUNTRY_CODE", OracleDbType.Varchar2).Value = txt_countrycodde.Text.ToUpper();
                    cmd.Parameters.Add(":DATE_OATH", OracleDbType.Date).Value = txt_dateoath.Date;
                    cmd.Parameters.Add(":MORNO", OracleDbType.Varchar2).Value = morno;
                    cmd.Parameters.Add(":EORNO", OracleDbType.Varchar2).Value = eorno;
                    cmd.Parameters.Add(":OFFICE_RECEIPT", OracleDbType.Varchar2).Value = txt_officeplace.Text.ToUpper();
                    cmd.Parameters.Add(":APPLICATION_TYPE", OracleDbType.Varchar2).Value = txt_application.Text.ToUpper();
                    cmd.Parameters.Add(":UP_BY_USERID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":UP_USER_DATE", OracleDbType.Date).Value = DateTime.Now;
                  
                    cmd.ExecuteNonQuery();
                }
            }
        }

        protected void cbsample_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

            string grid_get_profile = grid_petition.GetRowValues(application_inbox.FocusedRowIndex, "PROFILE_ID").ToString();
            string grid_get_applic = grid_petition.GetRowValues(application_inbox.FocusedRowIndex, "APPLIC_ID").ToString();
            SQL_PROFILEGET.SelectCommand = string.Format("SELECT * FROM PROFILE_MSTR WHERE PROFILE_ID = '{0}'", grid_get_profile);
            formpassportdetails.DataBind();

            Session["PROFILE_ID_GRIN"] = grid_get_profile;
            Session["APPLIC_ID_GRIN"] = grid_get_applic;
            var b = createGroupID();

        }
        protected void grid_dependent_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EXPAND_DEPENDENT"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            var A = Session["EXPAND_DEPENDENT"];
        }
    }
}
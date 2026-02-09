using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ccs_gratis
{
    public partial class gratis_encoding : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var a = group_id.Text;
            if (group_id.Value == null)
            {
                SQL_GRATIS_INBOX.SelectCommand = string.Format("select * from GRATIS_PROFILE_DATA ");
                grid_inbox.DataSourceID = "SQL_GRATIS_INBOX";
                grid_inbox.DataBind();
            }
            else
            {
                Session["GROUP_NAME"] = group_id.Text;
                SQL_GRATIS_INBOX.SelectCommand = string.Format("SELECT * FROM GRATIS_PROFILE_DATA WHERE GROUP_ID = '{0}'", group_id.Value);
                grid_inbox.DataSourceID = "SQL_GRATIS_INBOX";
                grid_inbox.DataBind();
            }
        }
        protected void cb_submit_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var a = _profile_id();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["CCS_GRATIS_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO GRATIS_PROFILE_DATA (PROFILE_ID ,GROUP_ID, LASTNAME, FIRSTNAME, MIDDLENAME, FULLNAME, BDATE, GENDER, TDATE_FROM, TDATE_TO, REQ_PURPOSE, VERIFIED_BY, DATE_VERIFIED, USER_ID) VALUES (:PROFILE_ID , :GROUP_ID , :LASTNAME, :FIRSTNAME, :MIDDLENAME , :FULLNAME, :BDATE, :GENDER, :TDATE_FROM, :TDATE_TO, :REQ_PURPOSE, :VERIFIED_BY, :DATE_VERIFIED, :USER_ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":PROFILE_ID", OracleDbType.Varchar2).Value = a;
                    cmd.Parameters.Add(":GROUP_ID", OracleDbType.Varchar2).Value = Session["NEW_GROUP_ID"];
                    cmd.Parameters.Add(":LASTNAME", OracleDbType.Varchar2).Value = lastname.Text;
                    cmd.Parameters.Add(":FIRSTNAME", OracleDbType.Varchar2).Value = firstname.Text;
                    cmd.Parameters.Add(":MIDDLENAME", OracleDbType.Varchar2).Value = middlename.Text;
                    cmd.Parameters.Add(":FULLNAME", OracleDbType.Varchar2).Value = lastname.Text + "," + " " + firstname.Text + " " + middlename.Text;
                    cmd.Parameters.Add(":BDATE", OracleDbType.Date).Value = bdate.Date;
                    cmd.Parameters.Add(":GENDER", OracleDbType.Varchar2).Value = gender.Text;
                    cmd.Parameters.Add(":TDATE_FROM", OracleDbType.Date).Value = tdate_from.Date;
                    cmd.Parameters.Add(":TDATE_TO", OracleDbType.Date).Value = tdate_to.Date;
                    cmd.Parameters.Add(":REQ_PURPOSE", OracleDbType.Varchar2).Value = string.Format("            " + req_purpose.Text);
                    cmd.Parameters.Add(":VERIFIED_BY", OracleDbType.Varchar2).Value = verified_by.Text;
                    cmd.Parameters.Add(":DATE_VERIFIED", OracleDbType.Date).Value = date_verified.Date;
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.ExecuteNonQuery();
                }
            }
            SQL_GRATIS_INBOX.SelectCommand = string.Format("SELECT * FROM GRATIS_PROFILE_DATA WHERE GROUP_ID = '{0}'", group_id.Text);
            grid_inbox.DataSourceID = "SQL_GRATIS_INBOX";
            grid_inbox.DataBind();

            lastname.Text = "";
            firstname.Text = "";
            middlename.Text = "";
            bdate.Text = "";
            gender.Text = ""; 
        }

        protected void cb_print_service_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["group_id"] = group_id.Text;
        }
        protected static string _profile_id()
        { 
            string yeardate = DateTime.Now.ToString("yyyy");
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string profile_no = yeardate + "";
                 con.Open();
                 using (OracleCommand cmd = con.CreateCommand())
                 {
                     cmd.Parameters.Clear();
                     cmd.CommandText  = string.Format("SELECT PROFILE_SEQ.NEXTVAL FROM DUAL", con);
                     using (OracleDataReader dr = cmd.ExecuteReader()) 
                     {
                         while (dr.Read())
                         {
                            profile_no = profile_no + string.Format("{0:000000}", dr["NEXTVAL"]);
                         }
                         return profile_no;
                     }
                 }
            }
        }

        protected static string _applic_id()
        {
            string yeardate = DateTime.Now.ToString("yyyy") + "101" + "160";
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                string applic_id = yeardate + "";
                con.Open();
                using (OracleCommand cmd = con.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT APPLIC_SEQ.NEXTVAL FROM DUAL", con);
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            applic_id = applic_id + string.Format("{0:000000}", dr["NEXTVAL"]);
                        }
                        return applic_id;
                    }
                }
            }
        }

        protected void new_applic_id_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["NEW_GROUP_ID"] = _applic_id(); 
            group_id.Text = Session["NEW_GROUP_ID"].ToString(); 

        }

        protected void grid_inbox_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {

        }

    }
}
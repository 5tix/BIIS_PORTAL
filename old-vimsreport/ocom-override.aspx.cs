using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.old_vimsreport
{
    public partial class ocom_override : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void cb_getapplic_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["ICARDDB26_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT IMG_STREAM FROM IMAGE_MSTR WHERE APPLIC_ID = '{0}' ", applic_txt.Text.Trim());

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
        }

        protected void grin_transaction_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_CONSO_OracleDataAccessClient"].ConnectionString))
            {
                con.Open();
                using (OracleCommand cmd = con.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT APPLIC_ID, LASTNAME || ',' || FIRSTNAME || '' || MIDDLENAME AS APPLICANT_NAME, BDATE, CTRY_CITZ, ORDATE, APPLIC_DESC FROM OR_MSTR WHERE APPLIC_ID = '{0}' AND STATUS_CODE = '051'", applic_txt.Text);
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())   
                        {
                            e.NewValues["APPLIC_ID"] = dr[0].ToString();
                            e.NewValues["APPLICANT_NAME"] = dr[1].ToString();
                            e.NewValues["BDATE"] = dr[2].ToString();
                            e.NewValues["NATIONALITY"] = dr[3].ToString();
                            e.NewValues["ORDATE"] = dr[4].ToString();
                            e.NewValues["AGENDA_DATE"] = DateTime.Now;
                            e.NewValues["LOCATION_ID"] = "101";
                            e.NewValues["PREPARED_BY"] = Session["FULLNAME"];
                            e.NewValues["VISA_TYPE"] = dr[5].ToString();
                            //Session["FULLNAME"];
                        }
                    }
                }

                //if (applic_txt.Text == null) {
                //    return;
                //}

                if (applic_txt.Text != "") {

                    string ipsql = string.Format("UPDATE OR_MSTR SET STATUS_CODE = :STATUS_CODE WHERE APPLIC_ID = '{0}'", applic_txt.Text.Trim());

                   
                    using (OracleCommand cmd = new OracleCommand(ipsql, con))
                    {
                        cmd.Parameters.Add("STATUS_CODE", OracleDbType.Varchar2).Value = "072";

                        cmd.ExecuteNonQuery();
                    }
                }
            }

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_DBA_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO APPROVAL (APPLIC_ID, USER_ID, APPRVD_BY, ACTION, DATEPRPD, DATEACTION,VALIDUNTIL, STATUS, DATE_ENCODED) VALUES (:APPLIC_ID, :USER_ID, :APPRVD_BY, :ACTION, :DATEPRPD, :DATEACTION, :VALIDUNTIL, :STATUS, :DATE_ENCODED)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":APPLIC_ID", OracleDbType.Varchar2).Value = applic_txt.Text;
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"]; ;
                    //Session["USER_ID"];
                    cmd.Parameters.Add(":APPRVD_BY", OracleDbType.Varchar2).Value = Session["FULLNAME"]; ;
                    //
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = "APPROVED";
                    cmd.Parameters.Add(":DATEPRPD", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":DATEACTION", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":VALIDUNTIL", OracleDbType.Date).Value = e.NewValues["VALIDITY"];
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "1";
                    cmd.Parameters.Add(":DATE_ENCODED", OracleDbType.Date).Value = DateTime.Now;

                    cmd.ExecuteNonQuery();
                }
            }

        }
    }
}
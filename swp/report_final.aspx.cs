using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Windows.Forms;

namespace BIIS_PORTAL.SWP
{
    public partial class report_final : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            var _reportfinal = new SWP_Report_Final();


            Session["applic_print"] = "2019753366";


            var position_ = "";
            using (OracleConnection con1 = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                con1.Open();
                using (OracleCommand cmd1 = con1.CreateCommand())
                {
                    cmd1.Parameters.Clear();
                    cmd1.CommandText = string.Format("SELECT APPLIC_MSTR.APPLIC_ID, PROFILE_MSTR.LASTNAME || ','|| PROFILE_MSTR.FIRSTNAME || '' || PROFILE_MSTR.MIDDLENAME AS FULLNAMEPROFILE, PETITIONER.PET_NAME, PROFILE_MSTR.CTRY_CITZ, PETITIONER.POSITION, TO_CHAR(PROFILE_MSTR.BDATE,'DD MON YYYY') AS BDATE FROM BIVIMSDBA.APPLIC_MSTR INNER JOIN BIVIMSDBA.PROFILE_MSTR ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID INNER JOIN BIVIMSDBA.PETITIONER ON APPLIC_MSTR.APPLIC_ID = PETITIONER.APPLIC_ID WHERE APPLIC_MSTR.APPLIC_ID = '{0}'", Session["applic_print"]);
                    using (OracleDataReader dr = cmd1.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            _reportfinal.applic_barcode_fianl.Text = dr[0].ToString();
                            _reportfinal.fullname_final.Text = dr[1].ToString();
                            _reportfinal.name_petitioner_final.Text = dr[2].ToString();
                            _reportfinal.nationality_fianl.Text = dr[3].ToString();
                            position_ = dr[4].ToString();
                            _reportfinal.date_of_birth_final.Text = dr[5].ToString();
                        }
                    }
                }
            }
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                con.Open();
                using (OracleCommand cmd = con.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("select OFFICER_NAME, DESIGNATION  from SWP_OFFICER where officer_id in (select officer_id from recommendation where applic_id =  '{0}')", Session["applic_print"]);
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            _reportfinal.name_signatory_fianl.Text = dr[0].ToString();
                            _reportfinal.position_signatory_fianl.Text = dr[1].ToString();
                        }
                    }
                }
            }
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_TEST_OracleDataAccessClient"].ConnectionString))
            {
                con.Open();
                using (OracleCommand cmd = con.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("select FULLNAME from user_mstr where user_id in(select assessor from opsmisc where applic_id = '{0}')", Session["applic_print"]);
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            _reportfinal.name_recommending_fianl.Text = dr[0].ToString();
                        }
                    }
                }
            }


            // On {0}, petitioner filed an application for extension of applicant's Special Work Permit (SWP) [Commercial].

            // Record show that BI previously granted applicant a SWP valid until {1}.

            // After evaluating the application, we GRANT and ISSUE the final extension of applicant's SWP with a validity of {4} ({5}) months from date of approval hereof, or upon expiry of the contract of employment, whichever comes earlier.

            // It is understood, however, that this permits allows the applicant to work exclusively for the job or position as {6} ({}) of the position as mentioned in tthe Contract of Employment. Should the applicant engage in work or job other than that mentioned herein, this Special Working Permit (Commercial) shall automatically be considered as null and void. This is without prejudice to the possible prosecution of the petitioner and its representative, and applicant for violation of the Philippine Immigration Act of 1940, as amended, and other pertinent existing laws, rule and regulations.

            // Further, applicant shall update his/her temporary visitor's under Sec. 9(a), CA 613 or E.O. 408 during his/her stay in the country as SWP beneficiary and present this Order when updating his/her stay.



            _reportfinal.CreateDocument();
            ASPxDocumentViewer1_final.Report = _reportfinal;

        }
    }
}
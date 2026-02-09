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
    public partial class report_first : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            var _reportfirst = new SWP_Report_First();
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
                            _reportfirst.name_recommending.Text = dr[0].ToString();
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
                            _reportfirst.name_signatory.Text = dr[0].ToString();
                            _reportfirst.position_signatory.Text = dr[1].ToString();
                        }
                    }
                }
            }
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
                            _reportfirst.applic_barcode.Text = dr[0].ToString();
                            _reportfirst.fullname.Text = dr[1].ToString();
                            _reportfirst.name_petitioner.Text = dr[2].ToString();
                            _reportfirst.nationality.Text = dr[3].ToString();
                            position_ = dr[4].ToString();
                            _reportfirst.date_of_birth.Text = dr[5].ToString();
                        }
                    }
                }
            }

            var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            X1.Name = "data1";
            X1.Value = Session["USER_ID"].ToString();
            _reportfirst.sqlDataSource1.Queries[0].Parameters.Clear();
            _reportfirst.sqlDataSource1.Queries[0].Parameters.Add(X1);
            _reportfirst.sqlDataSource1.Fill();
            
            _reportfirst.date_approved.Text = DateTime.Now.ToString("dd MMMM yyyy");
            _reportfirst.swp_no.Text = Session["swp_number"].ToString();
            _reportfirst.date_prepared.Text = DateTime.Now.ToString("dd MMMM yyyy");
            _reportfirst.date_recommending.Text = DateTime.Now.ToString("dd MMMM yyyy");
            _reportfirst.body_one.Html = string.Format("<p style = 'text-align:justify'> &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp On {3}, Petitioner filed a <b>Special Work Permit (Commercial)</b> application in favor of the above-named applicant.</p> <p style = 'text-align:justify'> &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp After evaluating the application, we <b>GRANT</b> and  <b>ISSUE</b> a <b>Special Work Permit (Commercial) </b> in favor of the above-named applicant with a validity ot <b> {0} ({1}) months</b> from approval hereof or upon expiry of the Contract of Employment , whichever is earlier.</p> <p style = 'text-align:justify'> &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp It is understood, however, that this permit allows the applicant to work exclusively for the job or position as <b>{2} </b> of the petitioner as mentioned int the Contract of Employment. Should the applicant engage in work or job other than  the mentioned herein, the Special Work Permit (Commercial) shall automatically be considered as null and void. This is without prejudice to the posible prosecution of the petitioner and its representative , and applicant for violation of the Philippine Immigration Act of 1940, as amended, and other pertinant existing laws, rules and regulations.</p> <p style = 'text-align:justify'> &nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp&nbsp Further, applicant shall update his/her temporary visitor's visa under Sec. 9(a), CA 613 or E.O. 408 during his/her stay in the country as SWP beneficiary and present this Order when updating his/her stay.</p> ", Session["NAME_COUNT"], Session["DATERANGE_VALUE"], position_, DateTime.Now.ToString("dd MMMM yyyy"));

            _reportfirst.CreateDocument();
            ASPxDocumentViewer1_first.Report = _reportfirst;
        }
    }
}
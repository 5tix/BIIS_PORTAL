using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cqss
{
    public partial class weg_files1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string qsRefNo = Request.QueryString["refno"];

            if (string.IsNullOrEmpty(qsRefNo) == false)
            {
                GetWEG_Details(qsRefNo);
            }
            else
            {
                lblRefNo.Text = "REFERENCE NUMBER NOT FOUND";
                lblFullName.Text = "";
                lblDOB.Text = "";
                lblGender.Text = "";
                lblCitz.Text = "";
                lblPassportNo.Text = "";
            }
        }

        private void GetWEG_Details(string refno)
        {
            lblRefNo.Text = refno;

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleTransaction tran = conn.BeginTransaction())
                {
                    try
                    {
                        var query = $"SELECT ew.*, TO_CHAR(ew.DOB, 'mm/dd/yyyy') DOB FROM EFORMS_WEG ew WHERE ew.REFERENCE_NO = '{refno}'";
                        var result = conn.QueryFirstOrDefault<WEG_APPLICANT>(query);

                        var middleName = result.MIDDLE_NAME == null ? " " : result.MIDDLE_NAME;
                        var fullName = result.FIRST_NAME + middleName + result.LAST_NAME;

                        lblFullName.Text = fullName;
                        lblDOB.Text = "DOB : " + result.DOB;
                        lblGender.Text = "Gender : " + result.GENDER;
                        lblCitz.Text = "Citz : " + result.CITIZENSHIP;
                        lblPassportNo.Text = "Passport No. : " + result.PASSPORT_NO;

                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
            }

            sqlGvDetailPage.SelectParameters["REFERENCE_NO"].DefaultValue = refno;
            loadPDFViewer(Convert.ToString(hiddenPdfId.Value));
        }

        public class WEG_APPLICANT
        {
            public string FIRST_NAME { get; set; }
            public string LAST_NAME { get; set; }
            public string MIDDLE_NAME { get; set; }
            public string DOB { get; set; }
            public string GENDER { get; set; }
            public string CITIZENSHIP { get; set; }
            public string PASSPORT_NO { get; set; }
        }

        protected void cbPdfViewer_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            loadPDFViewer(Convert.ToString(e.Parameter));
        }

        private void loadPDFViewer(string id)
        {
            try
            {
                if (id != "")
                {
                    String dbCommandString = "";
                    using (OracleConnection dbConnect =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
                    {
                        dbConnect.Open();
                        dbCommandString = String.Format("SELECT ATTACHMENT_FILE FROM EFORMS_WEG_REQUIREMENTS WHERE ID = '{0}'", id);
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                            {
                                if (dbReader.Read())
                                {
                                    pdfViewer.PdfData = (byte[])dbReader[0];
                                }
                            }
                        }

                        dbConnect.Close();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }
    }
}
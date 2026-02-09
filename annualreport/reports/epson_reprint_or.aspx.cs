using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using DevExpress.Web;
using DevExpress.XtraPrinting;

namespace BIIS_PORTAL.annualreport.reports
{
    public partial class epson_reprint_or : System.Web.UI.Page
    {
        epson_cash_or annual_or = new epson_cash_or();
        epson_cash_exp annual_exp = new epson_cash_exp();
        string ApplicationID = null;
        string OrNo = null;
        string Payor = null;
        string Total = null;
        string OpsNo = null;
        string Assessor = null;
        string EOrNo = null;
        int HasExp = 0;
        int HasMisc = 0;
        string Teller = null;
        string orDate = null;

        protected void Page_Load(object sender, EventArgs e)
        {
            Teller = Request.QueryString["j"];

            ApplicationID = Request.QueryString["a"];
            OrNo = Request.QueryString["b"];
            Payor = Request.QueryString["c"];
            Total = Request.QueryString["d"];
            OpsNo = Request.QueryString["e"];
            Assessor = Request.QueryString["f"];
            EOrNo = Request.QueryString["g"];
            HasExp = Convert.ToInt32(Request.QueryString["h"]);
            HasMisc = Convert.ToInt32(Request.QueryString["i"]);

            orDate = Request.QueryString["k"];
            PrincipalIC();
        }
        void PrincipalIC()
        {
            if(HasMisc >= 1)
            {
                annual_or.Parameters["OR_NO"].Value = OrNo;
                annual_or.Parameters["PAYOR"].Value = Payor;
                annual_or.Parameters["DATE_ISSUED"].Value = orDate;
                annual_or.Parameters["TOTAL"].Value = gettotal(0);
                annual_or.Parameters["TELLER"].Value = Teller;
                annual_or.Parameters["APP_ID"].Value = ApplicationID;
                annual_or.Parameters["OPS_NO"].Value = OpsNo;
                annual_or.Parameters["ASSESSOR"].Value = Assessor;
                annual_or.CreateDocument();
                //EXPRESS
                if (HasExp >= 1)
                {
                    GenerateExpress();
                    annual_or.ModifyDocument(x => { x.AddPages(annual_exp.Pages); });
                }
                ReportViewer1.Report = annual_or;
            }
            else
            {
                GenerateExpress();
                ReportViewer1.Report = annual_exp;
            }
        }

        void GenerateExpress()
        {
            annual_exp.Parameters["OR_NO"].Value = EOrNo;
            annual_exp.Parameters["PAYOR"].Value = Payor;
            annual_exp.Parameters["DATE_ISSUED"].Value = orDate;
            annual_exp.Parameters["TOTAL"].Value = gettotal(1);
            annual_exp.Parameters["TELLER"].Value = Teller;
            annual_exp.Parameters["APP_ID"].Value = ApplicationID;
            annual_exp.Parameters["OPS_NO"].Value = OpsNo;
            annual_exp.Parameters["ASSESSOR"].Value = Assessor;
            annual_exp.CreateDocument();
        }
        protected void ReportViewer1_CacheReportDocument(object sender, DevExpress.XtraReports.Web.CacheReportDocumentEventArgs e)
        {
            e.Key = Guid.NewGuid().ToString();
            Page.Session[e.Key] = e.SaveDocumentToMemoryStream();
        }
        protected void ReportViewer1_RestoreReportDocumentFromCache(object sender, DevExpress.XtraReports.Web.RestoreReportDocumentFromCacheEventArgs e)
        {
            Stream stream = Page.Session[e.Key] as Stream;
            if (stream != null)
                e.RestoreDocumentFromStream(stream);
        }


        private string gettotal(int isexp)//0 or 1
        {
            string totalval = "";
            string dbCommandString = "";
            if (isexp == 0)
            {
                dbCommandString = "SELECT SUM(CASE WHEN ITMFEE_ID != '88888' THEN QTY*ITEM_FEE ELSE 0 END) AS TOTAL FROM APP_FEES WHERE STATUS = 'PAID' AND APP_ID = :APP_ID GROUP BY APP_ID";
            }
            else if (isexp == 1)
            {

                dbCommandString = "SELECT SUM(CASE WHEN ITMFEE_ID = '88888' THEN QTY*ITEM_FEE ELSE 0 END) AS TOTAL FROM APP_FEES WHERE STATUS = 'PAID' AND APP_ID = :APP_ID GROUP BY APP_ID";
            }
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
            {
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("APP_ID", ApplicationID);
                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            totalval = dbReader[0].ToString();
                        }
                    }
                    dbConnect.Close();
                }
            }
            return totalval;
        }
    }
}
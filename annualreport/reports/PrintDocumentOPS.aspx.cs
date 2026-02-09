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
using BIIS_PORTAL.annualreport.models;
using static BIIS_PORTAL.annualreport.models.EvaluationClass;

namespace BIIS_PORTAL.annualreport.reports
{

    public partial class PrintDocumentOPS : System.Web.UI.Page
    {
        EvaluationClass ec = new EvaluationClass();
        OPSMisc misc = new OPSMisc();
        OPSExpr expr = new OPSExpr();
        string ApplicationID;
        string tempCheckMisc;
        string tempCheckExpr;

        protected void Page_Load(object sender, EventArgs e)
        {
            ApplicationID = Request.QueryString["ApplicID"];
            CheckPrintingDetails();

            if (tempCheckMisc != "") ReportViewer1.Report = misc;
            else ReportViewer1.Report = expr;
        }

        void CheckPrintingDetails()
        {
            string strAssessor = ec.GetFullnameSubstring(Session["FULLNAME"].ToString());
            //MISC
            tempCheckMisc = ec.sinQuery("SELECT * FROM APP_FEES WHERE ITMFEE_ID !='88888' AND APP_ID = '" + Session["PRINT_APPLICID"].ToString() + "' AND STATUS IS NULL");
            if (tempCheckMisc != "") GenerateMisc(strAssessor);

            //EXPRESS
            tempCheckExpr = ec.sinQuery("SELECT * FROM APP_FEES WHERE ITMFEE_ID='88888' AND APP_ID = '" + Session["PRINT_APPLICID"].ToString() + "' AND STATUS IS NULL");
            if (tempCheckExpr != "") GenerateExpress(strAssessor);
        }

        void GenerateMisc(string strAssessor)
        {
            misc.Parameters["ApplicationID"].Value = Session["PRINT_APPLICID"].ToString();
            misc.Parameters["TRANS_CODE"].Value = Session["PRINT_TYPECODE"].ToString();
            misc.Parameters["FULLNAME"].Value = Session["PRINT_FULLNAME"].ToString();
            misc.Parameters["ASSESSOR"].Value = strAssessor; //Session["USERNAME"].ToString();
            misc.Parameters["BIRTHDAY"].Value = Session["PRINT_DOB"].ToString();
            misc.Parameters["NATIONALITY"].Value = Session["PRINT_CITZ"].ToString();
            misc.Parameters["OPSDATE"].Value = Convert.ToDateTime(DateTime.Now).ToString("MMM-dd-yyyy");
            misc.Parameters["OPSID"].Value = Session["PRINT_OPSNUM"].ToString();
            misc.Parameters["REFERENCE"].Value = Session["PRINT_REFNO"].ToString();
            misc.Parameters["VALID"].Value = Convert.ToDateTime(DateTime.Now).ToString("MMM-dd-yyyy");
            misc.CreateDocument();
        }

        void GenerateExpress(string strAssessor)
        {
            expr.Parameters["ApplicationID"].Value = Session["PRINT_APPLICID"].ToString();
            expr.Parameters["TRANS_CODE"].Value = Session["PRINT_TYPECODE"].ToString();
            expr.Parameters["FULLNAME"].Value = Session["PRINT_FULLNAME"].ToString();
            expr.Parameters["ASSESSOR"].Value = strAssessor; //Session["USERNAME"].ToString();
            expr.Parameters["BIRTHDAY"].Value = Session["PRINT_DOB"].ToString();
            expr.Parameters["NATIONALITY"].Value = Session["PRINT_CITZ"].ToString();
            expr.Parameters["OPSDATE"].Value = Convert.ToDateTime(DateTime.Now).ToString("MMM-dd-yyyy");
            expr.Parameters["OPSID"].Value = Session["PRINT_OPSNUM"].ToString();
            expr.Parameters["REFERENCE"].Value = Session["PRINT_REFNO"].ToString();
            expr.Parameters["VALID"].Value = Convert.ToDateTime(DateTime.Now).ToString("MMM-dd-yyyy");
            expr.CreateDocument();

            if (tempCheckMisc != "") misc.ModifyDocument(x => { x.AddPages(expr.Pages); });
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
    }
}
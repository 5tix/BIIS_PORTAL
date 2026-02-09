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
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.bi_bsi.Report;
using DevExpress.Web;
using DevExpress.XtraPrinting;

namespace BIIS_PORTAL.bi_bsi.IHandler
{
    public partial class DocumentORPreview : System.Web.UI.Page
    {
        public readonly ApplicationCode _ApplicationCode = new ApplicationCode();
        public readonly BaseModel _BaseModel = new BaseModel();
        string ApplicationID;
        string USERID;
        string PrintType;
        protected async void Page_Load(object sender, EventArgs e)
        {
            ApplicationID = Request.QueryString["ApplicID"];
            var Report = await _ApplicationCode.GetReportInformationModel(ApplicationID);
            ORreport ops = new ORreport();


            ops.Parameters["ApplicationID"].Value = ApplicationID;
            ops.Parameters["FULLNAME"].Value = Report.FULLNAME;
            ops.Parameters["ASSESSOR"].Value = Report.OR_BY;
            ops.Parameters["BIRTHDAY"].Value = Report.DOB;
            ops.Parameters["NATIONALITY"].Value = Report.SHORT_NAME;
            ops.Parameters["ORDATE"].Value = Report.OR_DATE;
            ops.Parameters["ORNO"].Value = Report.OR_NO;
            ops.Parameters["REFERENCE"].Value = Report.REFERENCE_NO;
            ops.CreateDocument();
            ReportViewer1.Report = ops;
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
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
    public partial class DocumentPrintPreview : System.Web.UI.Page
    {
        public readonly ApplicationCode _ApplicationCode = new ApplicationCode();
        public readonly BaseModel _BaseModel = new BaseModel();
        private readonly ServiceModel Services = new ServiceModel();
        OPSreport ops = new OPSreport();
        byte[] DocumentByte;
        string ApplicationID;
        string ServiceID;
        string USERID;
        string CommandType;
        string OPSBY;
        string NATINALITY;
        DateTime OPS_DATE;
        string REFERENCENO;
        string APPOINTMENT_DATE;
        protected async void Page_Load(object sender, EventArgs e)
        {
            ApplicationID = Request.QueryString["ApplicID"];
            ServiceID = Request.QueryString["ServiceID"];
            var CashApplicationIDList = await _BaseModel.GetDependentCashApplicationID(ApplicationID);

            if (ServiceID == Services.Dependent)
            {
                var Report = await _ApplicationCode.GetReportInformationModel(ApplicationID);
                OPSBY = Report.OPS_BY;
                NATINALITY = Report.SHORT_NAME;
                OPS_DATE = Report.OPS_DATE;
                REFERENCENO = Report.REFERENCE_NO;
                APPOINTMENT_DATE = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");
                foreach (var cash in CashApplicationIDList)
                    await DependentIC(cash.CASH_CODE);
            }
            else {
                await PrincipalIC();
                if (CashApplicationIDList.Count() != 0)
                    foreach (var cash in CashApplicationIDList)
                        await DependentIC(cash.CASH_CODE);
            }

            ReportViewer1.Report = ops;
        }
        private async Task PrincipalIC()
        {
            var Report = await _ApplicationCode.GetReportInformationModel(ApplicationID);
            OPSBY = Report.OPS_BY;
            NATINALITY = Report.SHORT_NAME;
            OPS_DATE = Report.OPS_DATE;
            REFERENCENO = Report.REFERENCE_NO;
            APPOINTMENT_DATE = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");
            ops.Parameters["ApplicationID"].Value = ApplicationID;
            ops.Parameters["TRANS_CODE"].Value = Report.CASH_CODE;
            ops.Parameters["FULLNAME"].Value = Report.FULLNAME;
            ops.Parameters["ASSESSOR"].Value = Report.OPS_BY;
            ops.Parameters["BIRTHDAY"].Value = Report.DOB;
            ops.Parameters["NATIONALITY"].Value = Report.SHORT_NAME;
            ops.Parameters["OPSDATE"].Value = Report.OPS_DATE;
            ops.Parameters["OPSID"].Value = Report.CASH_CODE + "M";
            ops.Parameters["REFERENCE"].Value = Report.REFERENCE_NO;
            ops.Parameters["VALID"].Value = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");
            ops.CreateDocument();
            await GenerateExpress(Report);
        }

        private async Task GenerateExpress(ReportingInformationModel Report) {
            ORreport or = new ORreport();
            or.Parameters["ApplicationID"].Value = ApplicationID;
            or.Parameters["TRANS_CODE"].Value = Report.CASH_CODE;
            or.Parameters["FULLNAME"].Value = Report.FULLNAME;
            or.Parameters["ASSESSOR"].Value = Report.OPS_BY;
            or.Parameters["BIRTHDAY"].Value = Report.DOB;
            or.Parameters["NATIONALITY"].Value = Report.SHORT_NAME;
            or.Parameters["OPSDATE"].Value = Report.OPS_DATE;
            or.Parameters["OPSID"].Value = Report.CASH_CODE + "E";
            or.Parameters["REFERENCE"].Value = Report.REFERENCE_NO;
            or.Parameters["VALID"].Value = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");
            or.CreateDocument();
            ops.ModifyDocument(x => { x.AddPages(or.Pages); });
        }
        private async Task DependentIC(string CashCode)
        {
            OPSreport DependentOPS = new OPSreport();
            var Report = await _BaseModel.GetDependentBasicInformationForOpsAsync(CashCode);
            DependentOPS.Parameters["ApplicationID"].Value = ApplicationID;
            DependentOPS.Parameters["TRANS_CODE"].Value = CashCode;
            DependentOPS.Parameters["FULLNAME"].Value = Report.FULLNAME;
            DependentOPS.Parameters["ASSESSOR"].Value = OPSBY;
            DependentOPS.Parameters["BIRTHDAY"].Value = Report.DOB;
            DependentOPS.Parameters["NATIONALITY"].Value = NATINALITY;
            DependentOPS.Parameters["OPSDATE"].Value = OPS_DATE;
            DependentOPS.Parameters["OPSID"].Value = CashCode + "M";
            DependentOPS.Parameters["REFERENCE"].Value = REFERENCENO;
            DependentOPS.Parameters["VALID"].Value = APPOINTMENT_DATE;
            DependentOPS.CreateDocument();

            var model = new ReportingInformationModel()
            {
                CASH_CODE = CashCode,
                FIRST_NAME = Report.FIRST_NAME,
                LAST_NAME = Report.LAST_NAME,
                MIDDLE_NAME = Report.MIDDLE_NAME,
                OPS_BY = OPSBY,
                DOB = Report.DOB,
                SHORT_NAME = NATINALITY,
                OPS_DATE = OPS_DATE,
                REFERENCE_NO = REFERENCENO,
                APPOINTMENT_DATE = Convert.ToDateTime(APPOINTMENT_DATE)
            };

            ops.ModifyDocument(x => { x.AddPages(DependentOPS.Pages); });
            await GenerateExpress(model);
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
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv2
{
    public partial class print_form_test : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            xmsr_print_test report = new xmsr_print_test();

            report.Parameters["controlno"].Value = Request.QueryString["val1"];
            report.Parameters["reqthru"].Value = Request.QueryString["val2"];
            report.Parameters["docudate"].Value = Request.QueryString["val3"];
            report.Parameters["office"].Value = Request.QueryString["val4"];
            report.Parameters["reqby"].Value = Request.QueryString["val5"];
            report.Parameters["recby"].Value = Request.QueryString["val6"];
            report.Parameters["issue"].Value = Request.QueryString["val7"];
            report.Parameters["personnel"].Value = Request.QueryString["val8"];
            report.Parameters["details"].Value = Request.QueryString["val9"];
            report.CreateDocument();
            ReportViewer1.Report = report;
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
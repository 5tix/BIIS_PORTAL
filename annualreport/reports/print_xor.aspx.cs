using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport.reports
{
    public partial class print_xor : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            cash_xor annual_roc = new cash_xor();
            annual_roc.Parameters["p_offloc"].Value = Session["USER_LOC_CODE"];
            annual_roc.Parameters["officeloc"].Value = Session["USER_LOC_NAME"];
            annual_roc.Parameters["reportdate"].Value = Request.QueryString["c"];
            annual_roc.Parameters["userlogin"].Value = Session["FULLNAME"];

            annual_roc.CreateDocument();
            ReportViewer1.Report = annual_roc;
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
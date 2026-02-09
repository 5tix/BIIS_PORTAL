using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport.reports
{
    public partial class print_arreportees : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ARReportees annual_arr = new ARReportees();
            string d1 = Request.QueryString["a"];
            string d2 = Request.QueryString["b"];
            annual_arr.Parameters["offloc_id"].Value = Session["USER_LOC_CODE"];
            annual_arr.Parameters["offname"].Value = Session["USER_LOC_NAME"];
            annual_arr.Parameters["datecreated"].Value = DateTime.Now;
            annual_arr.Parameters["headtext"].Value = String.Format("Below-listed the 2023 Annual Report Reportee processed in this office from {0} to {1}, to wit:", d1, d2); ;
            annual_arr.Parameters["date1"].Value = Convert.ToDateTime(d1);
            annual_arr.Parameters["date2"].Value = Convert.ToDateTime(d2);
            annual_arr.CreateDocument();
            ReportViewer1.Report = annual_arr;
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
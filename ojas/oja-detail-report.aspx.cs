using System;

namespace BIIS_PORTAL.oja
{
    public partial class oja_detail_report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                var report = new xtrareportOJADetailReport();
                report.Parameters[0].Value = Session["OJA_DETAIL_REPORT_PARAM_USER_ID"];
                report.CreateDocument();
                ASPxDocumentViewer1.Report = report;
            }
        }
    }
}
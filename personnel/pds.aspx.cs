using System;
using System.Configuration;

namespace BIIS_PORTAL.personnel
{
    public partial class pds : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                var report = new xtrareportPDS();

                report.sqlDataSource1.ConnectionName = ConfigurationManager.ConnectionStrings["BI_ASIS_XTRAREPORT1"].Name;

                report.Parameters[0].Value = Session["PERSONNEL_PDS_PARAM_USER_ID"];
                report.CreateDocument();
                ASPxDocumentViewer1.Report = report;
            }
        }
    }
}
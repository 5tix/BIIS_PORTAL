using BIIS_PORTAL.oas.Reporting;
using DevExpress.XtraReports.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.oas
{
    public partial class PrintDailyTransactions : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Session["P_ACCOUNT_TYPE_ID"] == null || Session["P_SERVICE_ID"] == null || Session["P_OFFICE_ID"] == null || Session["P_CREATED_FROM"] == null || Session["P_CREATED_TO"] == null)
                    return;

                var transactionsReport = new TransactionsReport();
                transactionsReport.Parameters["P_ACCOUNT_TYPE_ID"].Value = Session["P_ACCOUNT_TYPE_ID"];
                transactionsReport.Parameters["P_ACCOUNT_TYPE_TITLE"].Value = Session["P_ACCOUNT_TYPE_TITLE"];
                transactionsReport.Parameters["P_SERVICE_ID"].Value = $"%{Convert.ToString(Session["P_SERVICE_ID"])}%";
                transactionsReport.Parameters["P_OFFICE_ID"].Value = $"%{Convert.ToString(Session["P_OFFICE_ID"])}%";
                transactionsReport.Parameters["P_CREATED_FROM"].Value = (DateTime)Session["P_CREATED_FROM"];
                transactionsReport.Parameters["P_CREATED_TO"].Value = (DateTime)Session["P_CREATED_TO"];
                transactionsReport.Parameters["P_CANCELLED"].Value = Oas.Domain.GlobalFields.AppStatus.Cancelled;
                transactionsReport.RequestParameters = false;
                Session.Remove("P_ACCOUNT_TYPE_ID");
                Session.Remove("P_ACCOUNT_TYPE_TITLE");
                Session.Remove("P_SERVICE_ID");
                Session.Remove("P_OFFICE_ID");
                Session.Remove("P_CREATED_FROM");
                Session.Remove("P_CREATED_TO");
                Session.Remove("P_CANCELLED");
                var cachedReportSource = new CachedReportSourceWeb(transactionsReport);
                ASPxWebDocumentViewer1.OpenReport(cachedReportSource);
            }
            catch (Exception exception)
            {
                
            }
        }
    }
}
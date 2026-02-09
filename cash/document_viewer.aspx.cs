using System;
using System.Collections;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using BI_Domain.Domain.bi_vims_db.Models;
using BIIS_PORTAL.cash.xtra_reports;
using DevExpress.XtraReports.Web;

namespace BIIS_PORTAL.cash
{
    public partial class document_viewer : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            DateTime date = DateTime.ParseExact(Request.QueryString["date"], "yyyyMMdd", CultureInfo.InvariantCulture);
            string teller = Request.QueryString["teller"] == "null" ? null : Request.QueryString["teller"];

            UserTeller userTeller = await DocStampCollectionsRepository.GetAsync(teller);
            List<AppApplicMstr> applicMstrs = (await DocStampCollectionsRepository.GetAllReleasedByOrDateOrTellerAsync(date, teller)).ToList();

             var docStampCollectionsReportDataSource = new DocStampCollectionsReport()
            {
                PREPARED_BY = Convert.ToString(Session["FULLNAME"]),
                CASHIER = userTeller is null ? "N/A" : userTeller.USER_NAM,
                REPORT_DATE = DateTime.Now.ToString("MM/dd/yyyy hh:mm:ss tt"),
                ApplicMstrs = applicMstrs,
                TOTAL_AMOUNT = Convert.ToDouble(applicMstrs.Sum(am => am.AssessItems.ITEM_FEE))
            };
            var report = new doc_stamp_collections_report();
            report.objectDataSource1.DataSource = docStampCollectionsReportDataSource;
            CachedReportSourceWeb cachedReportSource = new CachedReportSourceWeb(report);
            documentViewer.OpenReport(cachedReportSource);
        }
    }
}
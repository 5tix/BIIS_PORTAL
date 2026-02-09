using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.XtraReports.Web;

namespace BIIS_PORTAL.report
{
    public partial class ReportViewer : System.Web.UI.Page
    {
        
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //var report = new StatisticsReport();
                var report = new DailyStatReport();


                report.Parameters["Report_ID"].Value = Session["REPORT_ID"];
                report.Parameters["USER_ID"].Value = Session["USER_ID"];
                report.Parameters["DATE_FROM"].Value = Session["TravelDateFrom"];
                report.Parameters["DATE_TO"].Value = Session["TravelDateTo"];

                var paxStats = Session["PaxStats"];
                report.objectDataSource1.DataSource = paxStats;
                report.Parameters["TotalAA"].Value = Session["TotalAA"];
                report.Parameters["TotalAC"].Value = Session["TotalAC"];
                report.Parameters["TotalAE"].Value = Session["TotalAE"];
                report.Parameters["TotalAF"].Value = Session["TotalAF"];
                report.Parameters["TotalASD"].Value = Session["TotalASD"];
                report.Parameters["TotalASH"].Value = Session["TotalASH"];
                report.Parameters["TotalAST"].Value = Session["TotalAST"];

                report.Parameters["TotalDA"].Value = Session["TotalDA"];
                report.Parameters["TotalDC"].Value = Session["TotalDC"];
                report.Parameters["TotalDE"].Value = Session["TotalDE"];
                report.Parameters["TotalDF"].Value = Session["TotalDF"];
                report.Parameters["TotalDSD"].Value = Session["TotalDSD"];
                report.Parameters["TotalDSH"].Value = Session["TotalDSH"];
                report.Parameters["TotalDST"].Value = Session["TotalDST"];

               

                report.objectDataSource2.DataSource = Session["FlightStats"];
                report.objectDataSource3.DataSource = Session["DBComp"];
                report.objectDataSource4.DataSource = Session["DBStat"];




                report.CreateDocument();
                var CacheReportSrc = new CachedReportSourceWeb(report);

                //ASPxDocumentViewer1.Report = report;
                StatsPrint.OpenReport(CacheReportSrc);
            }

        }
    }
}
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using DevExpress.Web;
using BIIS_PORTAL.ELearning.Helper;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using DevExpress.XtraReports.UI;

namespace BIIS_PORTAL.ELearning.ReportLoad
{
    public partial class ActivityReportLoad : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            IOLearnManageUser iOLearnManageUser = new IOLearnManageUser();



            ActivityReport summary = new ActivityReport();
            summary.Parameters["XCourseID"].Value = "b5a42390-a2c3-4cd8-9351-0fed25c80bc9";
            summary.Parameters["parameter2"].Value = DateTime.Now;
            summary.Parameters["XCourseName"].Value = "Capstone Presentation";
            summary.Parameters["XGenerate"].Value = "GINES, PIERRE MARIE T.";
            summary.Parameters["XDate"].Value = DateTime.Now;
            using (MemoryStream ms = new MemoryStream())
            {
                summary.ExportToPdf(ms, new PdfExportOptions() { ShowPrintDialogOnOpen = true });
                WriteDocumentToResponse(ms.ToArray(), "pdf", true, "ActivityReportLoad.pdf");
            }

        }
        void WriteDocumentToResponse(byte[] documentData, string format, bool isInline, string fileName)
        {
            string contentType;
            string disposition = (isInline) ? "inline" : "attachment";

            Response.Clear();
            Response.ContentType = "application/" + ".pdf";
            Response.AddHeader("Content-Disposition", String.Format("{0}; filename={1}", disposition, fileName));
            Response.BinaryWrite(documentData);
            Response.Flush();
            Response.Close();

        }



    }
}
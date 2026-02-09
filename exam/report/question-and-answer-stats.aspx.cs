using BI_EXAM.Models;
using DevExpress.Xpo;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;

namespace BIIS_PORTAL.exam.report
{
    public partial class question_and_answer_stats : System.Web.UI.Page
    {
        private Session session1;
        protected void Page_Load(object sender, EventArgs e)
        {
            if( session1 == null)
                session1 = XpoHelper.GetNewSession();
            XpoDataSource1.Session = session1;
        }

        protected void Unnamed_Click(object sender, EventArgs e)
        {

        }

        protected void btnExportPdf_Click(object sender, EventArgs e)
        {
            var exam = session1.GetObjectByKey<EXAM_EXAMINATION>(Guid.Parse(Request.QueryString["examId"]));
            if (exam == null)
                return;

            ASPxPivotGridExporter1.ExportPdfToResponse(exam.EXAM_NAME + " QnA Stats");
        }
    }
}
using DevExpress.Xpo;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam.report
{
    public partial class view_exam_result : System.Web.UI.Page
    {
      
        public BI_EXAM.Models.EXAM_EXAMINATION Examination { get; set; }

        DevExpress.Xpo.Session session1;
        protected void Page_Init(object sender, EventArgs e)
        {
            SetSession();
        }

        void SetSession()
        {
            if (session1 == null)
                session1 = BI_EXAM.Models.XpoHelper.GetNewSession();

            XpoDataSource1.Session = session1;
            XpoDataSource2.Session = session1;
            
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["examId"] == null)
                Response.End();

            Examination = session1.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(Guid.Parse(Request.QueryString["examId"]));

            ASPxGridView1.SettingsText.Title = string.Format("{0} - {1} ({2}) [Passing rate %{3}] - Generated: {4}", Examination.COURSE_ID.COURSE_NAME, Examination.EXAM_NAME, Examination.EXAM_DATE.ToString("yyyy/MM/dd"), Examination.PASSING_RATE, DateTime.Now.ToString("yyyy/MM/dd HH:mm"));
            

        }

        protected void cbGetEmpName_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            if (Request.QueryString["examId"] != null)
            {
                var examId = Guid.Parse(Request.QueryString["examId"]);

                var qry1 = new XPQuery<BI_EXAM.Models.EXAM_EXAMINEE>(session1);
                e.Result = qry1.FirstOrDefault(w => w.EXAM_ID.ID == examId && w.EMP_ID == e.Parameter).FULLNAME;
            }

              
        }
    }
}
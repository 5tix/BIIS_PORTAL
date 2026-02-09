using BI_EXAM.Models;
using DevExpress.Xpo;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class view_exam_result : System.Web.UI.Page
    {
        public string ExamName { get; set; }
        public DateTime ExamDate { get; set; }


        DevExpress.Xpo.Session session1;

        protected override void Render(HtmlTextWriter writer)
        {
            base.Render(writer);
            if (session1 != null)
                session1.Dispose();
        }
        protected void Page_Init(object sender, EventArgs e)
        {
            SetSession();
        }

        void SetSession()
        {
            if (session1 == null)
                session1 = BI_EXAM.Models.XpoHelper.GetNewSession();

            XpoDataSource1.Session = session1;
        }




        protected void Page_Load(object sender, EventArgs e)
        {


            var id = Guid.Parse(Request.QueryString["examId"].ToString());

            var qry1 = new XPQuery<EXAM_ACTUAL_RESULTS>(session1).Where(w => w.EXAM_ID.ID == id).ToList();

            ExamName = qry1[0].EXAM_ID.EXAM_NAME;
            ExamDate = qry1[0].EXAM_ID.EXAM_DATE;
            var examEnd = qry1[0].EXAM_ID.SCHED_TIME_END;

            var qry2 = new XPQuery<EXAM_EXAMINEE>(session1).Where(w => w.EXAM_ID.ID == id).ToList();

            var ds = new List<object>();

            if (DateTime.Compare(DateTime.Now, examEnd) < 0)
            {
                var currentUserOnly = qry1.FirstOrDefault(f => f.EMP_ID == Session["USER_ID"].ToString());

                ASPxGridView1.Columns["ACTION"].Visible = false;


                var data = new { EXAM_ID = currentUserOnly.EXAM_ID.ID, NO_OF_ITEMS = currentUserOnly.NO_OF_ITEMS, SCORE = currentUserOnly.SCORE, RATING = currentUserOnly.RATING, EMP_ID = currentUserOnly.EMP_ID, NAME = qry2.FirstOrDefault(f => f.EMP_ID == currentUserOnly.EMP_ID).FULLNAME };

                ds.Add(data);


            }
            else
            {
                foreach (var exam in qry1)
                {
                    var data = new { EXAM_ID = exam.EXAM_ID.ID, NO_OF_ITEMS = exam.NO_OF_ITEMS, SCORE = exam.SCORE, RATING = exam.RATING, EMP_ID = exam.EMP_ID, NAME = qry2.FirstOrDefault(f => f.EMP_ID == exam.EMP_ID).FULLNAME };

                    ds.Add(data);
                }
            }




            ASPxGridView1.DataSource = ds;
            ASPxGridView1.DataBind();

        }
    }
}
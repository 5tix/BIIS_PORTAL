using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam.UserControl
{
    public partial class manage_examinees : System.Web.UI.UserControl
    {
     
        public string ExamId { get; set; }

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
            if (string.IsNullOrEmpty(ExamId))
                return;

            XpoDataSource1.CriteriaParameters.Add("param1", ExamId);
            
        }

        protected void ASPxGridViewExaminees_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            session1.ExecuteNonQuery("DELETE FROM EXAM_EXAMINEE WHERE ID = :param1", new string[] { "param1" }, new object[] { e.Keys[0] });
            ASPxGridViewExaminees.DataBind();
            e.Cancel = true;
        }

        protected void ASPxGridViewExaminees_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var rows = ASPxGridViewEmployees.GetSelectedFieldValues("USER_ID", "FULLNAME");

            var exam = session1.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(Guid.Parse(ExamId));
            if (exam == null)
                return;

            foreach (object[] r in rows)
            {
                var examinee = new BI_EXAM.Models.EXAM_EXAMINEE(session1);
                examinee.EMP_ID = r[0].ToString();
                examinee.FULLNAME = r[1].ToString();

                var existingExaminee = session1.FindObject<BI_EXAM.Models.EXAM_EXAMINEE>(DevExpress.Data.Filtering.CriteriaOperator.Parse("EXAM_ID = ?param1 && EMP_ID = ?param2 ", new object[] { exam.ID, examinee.EMP_ID }));

                if (existingExaminee == null)
                    exam.EXAMINEEs.Add(examinee);
            }

            session1.Save(exam.EXAMINEEs);

            ASPxGridViewExaminees.DataBind();
        }
    }
}
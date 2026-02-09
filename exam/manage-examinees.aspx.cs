using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
namespace BIIS_PORTAL.exam
{
    public partial class manage_examinees : System.Web.UI.Page
    {
        DevExpress.Xpo.Session session1;
        private string _ExamId;

        protected override void OnInit(EventArgs e)
        {
            SetSession();

            base.OnInit(e);
        }
        void SetSession()
        {
            if (session1 == null)
                session1 = new DevExpress.Xpo.Session();

            XpoDataSource1.Session = session1;
        }




        protected void Page_Load(object sender, EventArgs e)
        {

            _ExamId = Request.QueryString["id"];

            if (string.IsNullOrEmpty(_ExamId))
            {
                Response.End();
                return;
            }


            if (IsPostBack)
            {
                ASPxGridView1.DataSourceID = "SqlDataSource1";
                ASPxGridViewExaminees.DataSourceID = "XpoDataSource1";
            }

        }
        
        protected void ASPxGridViewExaminees_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            session1.ExecuteNonQuery("DELETE FROM EXAM_EXAMINEE WHERE ID = :param1", new string[] { "param1" }, new object[] { e.Keys[0] });
            ASPxGridViewExaminees.DataBind();


            e.Cancel = true;
        }
        
        protected void ASPxGridViewExaminees_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var rows = ASPxGridView1.GetSelectedFieldValues("USER_ID", "FULLNAME");

            var exam = session1.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(Guid.Parse(_ExamId));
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
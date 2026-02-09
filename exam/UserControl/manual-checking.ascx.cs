using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam.UserControl
{
    public partial class manual_checking : System.Web.UI.UserControl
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
            XpoDataSource2.Session = session1;
        }

    
        public BI_EXAM.Models.EXAM_EXAMINATION Examination { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            Examination = session1.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(Guid.Parse(ExamId));

            var gEssays = Examination.GROUP_QUESTIONs.Where(w => w.GROUP_TYPE == "ESSAY").ToList();
            var qry = new DevExpress.Xpo.XPQuery<BI_EXAM.Models.EXAM_ESSAY_QUESTIONS>(session1);
            var result = from r in qry
                         where gEssays.Contains(r.GROUP_QUESTION_ID)
                         select r;

            ASPxGridViewEssayQuestions.DataSource = result;
            ASPxGridViewEssayQuestions.DataBind();


            string questionId = "";
            
            if (ASPxGridViewEssayQuestions.Selection.Count < 1)
            {
                questionId = ASPxGridViewEssayQuestions.GetRowValues(0, "ID").ToString();
            }
            else
            {
                var id = ASPxGridViewEssayQuestions.GetSelectedFieldValues("ID");
                if (id.Count < 1)
                    return;
                questionId = id[0].ToString();
            }


            XpoDataSource1.Criteria = "EXAM_ID = ?params1 && EXAM_QUESTION_ID = ?params2";
            XpoDataSource1.CriteriaParameters.Add("params1", Examination.ID.ToString());
            XpoDataSource1.CriteriaParameters.Add("params2", questionId);

            XpoDataSource2.Criteria = "EXAM_ID = ?param1";
            XpoDataSource2.CriteriaParameters.Add("param1", Examination.ID.ToString());

            ASPxGridViewExamActualAnswerEssay.DataSource = XpoDataSource1;
            ASPxGridViewExamActualAnswerEssay.DataBind();


        }

        protected void ASPxGridViewExamActualAnswerEssay_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if(e.Column.FieldName == "POINTS_GAINED")
            {
                var ctrl = e.Editor as DevExpress.Web.ASPxSpinEdit;
                

                string points = "0";

                if (ASPxGridViewEssayQuestions.Selection.Count < 1)
                {
                    points =  ASPxGridViewEssayQuestions.GetRowValues(0, "POINTS").ToString();
                }
                else
                {
                    var id = ASPxGridViewEssayQuestions.GetSelectedFieldValues("POINTS");
                    if (id.Count < 1)
                        return;
                    points = id[0].ToString();
                }
                ctrl.MinValue = 0;
                ctrl.MaxValue = decimal.Parse(points);
            }
        }

        protected void ASPxGridViewExamActualAnswerEssay_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            var key = Guid.Parse(e.Keys["ID"].ToString());
            var values = ASPxGridViewExamActualAnswerEssay.GetRowValuesByKeyValue(key, "EMP_ID", "POINTS_GAINED") as object[];

            var query = new DevExpress.Xpo.XPQuery<BI_EXAM.Models.EXAM_ACTUAL_ANS>(session1);
            var result = (from r in query
                         where r.ID == key select r).FirstOrDefault();

            var examinee = Examination.EXAMINEEs.Where(w => w.EMP_ID == values[0].ToString()).FirstOrDefault();

            Examination.REMARKS += Environment.NewLine + "Question Id:" + result.EXAM_QUESTION_ID + ";Examinee:" + examinee.FULLNAME + ";Modified By:" + Session["USER_ID"] + ";DateTime:" + DateTime.Now.ToString("yyyy/MM/dd HH:mm:ss");

            Examination.Save();
        }
    }
}
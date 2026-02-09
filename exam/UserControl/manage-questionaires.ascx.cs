using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam.UserControl
{
    public partial class manage_questionaires : System.Web.UI.UserControl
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



            XpoDataSourceCategory.Session = session1;

            XpoDataSourceMCQuestions.Session = session1;
            XpoDataSourceMCQuestionsM.Session = session1;

            XpoDataSourceExactQuestions.Session = session1;
            XpoDataSourceExactQuestionsM.Session = session1;


            XpoDataSourceEssayQuestionsM.Session = session1;
            XpoDataSourceEssayQuestions.Session = session1;

        }
        

        protected void Page_Load(object sender, EventArgs e)
        {
            XpoDataSource1.CriteriaParameters.Add("param1", ExamId);
        }

        protected void ASPxGridViewManageQuestionaires_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues.Add("EXAM_ID!Key", ExamId);
        }

        protected void ASPxGridViewManageQuestionaires_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {

            var group = session1.GetObjectByKey<BI_EXAM.Models.EXAM_Q_GROUP>(Guid.Parse(e.Keys[0].ToString()));
            if (group == null)
                return;

            if(group.GROUP_TYPE == "MULTIPLE CHOICE")
            {
                var mcQs = group.EXAM_MC_QUESTIONSs.ToList();
                mcQs.ForEach(o => o.MC_ANSWERs.ToList().ForEach(a => a.Delete()));
                mcQs.ForEach(o => o.Delete());
            }
            else if(group.GROUP_TYPE == "EXACT")
            {
                group.EXAM_EXACT_QUESTIONSs.ToList().ForEach(o => o.Delete());
            }
            else if(group.GROUP_TYPE == "ESSAY")
            {
                group.EXAM_ESSAY_QUESTIONSs.ToList().ForEach(o => o.Delete());
            }
          
            group.Delete();

            session1.PurgeDeletedObjects();

            ASPxGridViewManageQuestionaires.DataBind();
            e.Cancel = true;
        }


        protected void ASPxGridViewManageQuestionaires_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if (e.Column.FieldName == "GROUP_TYPE" && !ASPxGridViewManageQuestionaires.IsNewRowEditing)
            {
                e.Editor.ReadOnly = true;
                e.Editor.Enabled = false;
            }

        }


        // MULTIPLE CHOICE
        protected void ASPxGridViewMCQuestions_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var rows = ASPxGridViewMCQuestionsM.GetSelectedFieldValues("ID");

            if (rows == null)
                return;

            var group = session1.GetObjectByKey<BI_EXAM.Models.EXAM_Q_GROUP>(Guid.Parse(ASPxTextBoxGroupId.Text));

            if (group == null)
                return;

            var rr = rows.Select(s => Guid.Parse(s.ToString()));

            var xpQuery = new DevExpress.Xpo.XPQuery<BI_EXAM.Models.EXAM_M_MC_QUESTIONS>(session1);
            var result = (from r in xpQuery
                         where rr.Contains(r.ID)
                         select r).ToList();

            foreach(var q in result)
            {
                var addQ = new BI_EXAM.Models.EXAM_MC_QUESTIONS(session1)
                {
                    CATEGORY_ID = q.CATEGORY_ID,
                    QUESTION_ID = q,
                    QUESTION_W = q.QUESTION_W,
                    QUESTION_DESC = q.QUESTION_DESC,
                    QUESTION_IMAGE = q.QUESTION_IMAGE,
                    GROUP_QUESTION_ID = group,
                };

                foreach(var ans in q.EXAM_M_MC_ANSWERSs)
                {
                    var addA = new BI_EXAM.Models.EXAM_MC_ANSWERS(session1)
                    {
                        QUESTION_ID = addQ,
                        ANSWER_ID = ans,
                        ANSWER_W = ans.ANSWER_W,
                        ANSWER_IMAGE = ans.ANSWER_IMAGE,
                    };
                    
                    addQ.MC_ANSWERs.Add(addA);

                    if (ans == q.ANSWER_ID)
                        addQ.ANSWER_ID = addA;
                }

                group.EXAM_MC_QUESTIONSs.Add(addQ);
            }

            session1.Save(group.EXAM_MC_QUESTIONSs);

            ASPxGridViewMCQuestions.DataBind();
        }

        protected void ASPxGridViewMCQuestions_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            var q = session1.GetObjectByKey<BI_EXAM.Models.EXAM_MC_QUESTIONS>(e.Keys[0]);
            if (q == null)
                return;
            q.MC_ANSWERs.ToList().ForEach(o => o.Delete());
            q.Delete();
            session1.PurgeDeletedObjects();



            ASPxGridViewMCQuestions.DataBind();


            e.Cancel = true;
        }



        // EXACT
        protected void ASPxGridViewExactQuestions_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var rows = ASPxGridViewExactQuestionsM.GetSelectedFieldValues("ID");
            
            if (rows == null)
                return;

            var group = session1.GetObjectByKey<BI_EXAM.Models.EXAM_Q_GROUP>(Guid.Parse(ASPxTextBoxGroupId.Text));

            if (group == null)
                return;

            var rr = rows.Select(s => Guid.Parse(s.ToString()));

            var xpQuery = new DevExpress.Xpo.XPQuery<BI_EXAM.Models.EXAM_M_EXACT_QUESTIONS>(session1);
            var result = (from r in xpQuery
                          where rr.Contains(r.ID)
                          select r).ToList();

            foreach(var exactM in result)
            {
                var exactNew = new BI_EXAM.Models.EXAM_EXACT_QUESTIONS(session1)
                {
                    GROUP_QUESTION_ID = group,
                    QUESTION_ID = exactM,
                    CATEGORY_ID = exactM.CATEGORY_ID,
                    QUESTION_W = exactM.QUESTION_W,
                    QUESTION_DESC = exactM.QUESTION_DESC,
                    QUESTION_IMAGE = exactM.QUESTION_IMAGE,
                    ANSWER_W = exactM.ANSWER_W,
                };

                group.EXAM_EXACT_QUESTIONSs.Add(exactNew);
            }

            session1.Save(group.EXAM_EXACT_QUESTIONSs);

            ASPxGridViewExactQuestions.DataBind();

        }

        protected void ASPxGridViewExactQuestions_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            var q = session1.GetObjectByKey<BI_EXAM.Models.EXAM_EXACT_QUESTIONS>(e.Keys[0]);
            if (q == null)
                return;
            q.Delete();
            session1.PurgeDeletedObjects();
            ASPxGridViewMCQuestions.DataBind();
            e.Cancel = true;
        }

        protected void ASPxGridViewEssayQuestions_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var rows = ASPxGridViewEssayM.GetSelectedFieldValues("ID");
            
            if (rows == null)
                return;

            var group = session1.GetObjectByKey<BI_EXAM.Models.EXAM_Q_GROUP>(Guid.Parse(ASPxTextBoxGroupId.Text));

            if (group == null)
                return;

            var rr = rows.Select(s => Guid.Parse(s.ToString()));

            var xpQuery = new DevExpress.Xpo.XPQuery<BI_EXAM.Models.EXAM_M_ESSAY_QUESTIONS>(session1);
            var result = (from r in xpQuery
                          where rr.Contains(r.ID)
                          select r).ToList();

            foreach (var essayM in result)
            {
                var essayNew = new BI_EXAM.Models.EXAM_ESSAY_QUESTIONS(session1)
                {
                    GROUP_QUESTION_ID = group,
                    QUESTION_ID = essayM,
                    CATEGORY_ID = essayM.CATEGORY_ID,
                    QUESTION_W = essayM.QUESTION_W,
                    QUESTION_DESC = essayM.QUESTION_DESC,
                    QUESTION_IMAGE = essayM.QUESTION_IMAGE,
                    POINTS = essayM.POINTS,
                };

                group.EXAM_ESSAY_QUESTIONSs.Add(essayNew);
            }

            session1.Save(group.EXAM_ESSAY_QUESTIONSs);


            ASPxGridViewEssayQuestions.DataBind();
        }

        protected void ASPxGridViewEssayQuestions_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            var q = session1.GetObjectByKey<BI_EXAM.Models.EXAM_ESSAY_QUESTIONS>(e.Keys[0]);
            if (q == null)
                return;
            q.Delete();
            session1.PurgeDeletedObjects();
            ASPxGridViewMCQuestions.DataBind();
            e.Cancel = true;
        }





        // ESSAY
    }
}
using BI_EXAM.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class take_essay : System.Web.UI.Page
    {
        DevExpress.Xpo.Session session1;
        public EXAM_ACTUAL_GROUP GroupActual { get; set; }
        protected override void OnInit(EventArgs e)
        {
            SetSession();
            base.OnInit(e);

        }

        void SetSession()
        {
            if (session1 == null)
                session1 = new DevExpress.Xpo.Session();


        }

        protected void Page_Load(object sender, EventArgs e)
        {
            var groupId = Request.QueryString["actualGroupId"] == null ? Guid.Empty : Guid.Parse(Request.QueryString["actualGroupId"]);

            GroupActual = session1.GetObjectByKey<EXAM_ACTUAL_GROUP>(groupId);

            var list = new List<EXAM_ESSAY_QUESTIONS>();
            foreach (var q in GroupActual.EXAM_ACTUAL_Qs)
            {
                list.Add(GroupActual.Session.GetObjectByKey<EXAM_ESSAY_QUESTIONS>(Guid.Parse(q.QUESTION_ID)));
            }
            ASPxGridView1.DataSource = list;
            ASPxGridView1.DataBind();

        }

        protected void ASPxGridView1_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (e.RowType != DevExpress.Web.GridViewRowType.Data)
                return;

            var ctrl = ASPxGridView1.FindRowTemplateControl(e.VisibleIndex, "biQuestionImage") as DevExpress.Web.ASPxBinaryImage;

            ctrl.Visible = !(ctrl.Value == null);

            var txt = ASPxGridView1.FindRowTemplateControl(e.VisibleIndex, "txtEssayAnswer") as DevExpress.Web.ASPxMemo;

            var q = session1.GetObjectByKey<EXAM_ESSAY_QUESTIONS>(ASPxGridView1.GetRowValues(e.VisibleIndex, "ID"));

            var answered = session1.FindObject<EXAM_ACTUAL_ANS>(DevExpress.Data.Filtering.CriteriaOperator.Parse("EXAM_ID = ? && EMP_ID = ? && EXAM_QUESTION_ID = ?", GroupActual.EXAM_ID.ID, Session["USER_ID"], q.ID.ToString()));

            if (answered != null)
                txt.Value = answered.ANSWERED;

        }

        protected void ASPxCallbackSubmitAnswer_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            try
            {
                var paramss = e.Parameter.Split(';');
                var index = Convert.ToInt32(paramss[0]) - 1;
                var answerId = paramss[1];

                var examId = GroupActual.EXAM_ID.ID;
                var userId = Session["USER_ID"].ToString();

                var question = session1.GetObjectByKey<EXAM_ESSAY_QUESTIONS>(ASPxGridView1.GetRowValues(index, "ID"));

                var ans = session1.FindObject<EXAM_ACTUAL_ANS>(DevExpress.Data.Filtering.CriteriaOperator.Parse("EXAM_ID = ? && EMP_ID = ? && EXAM_QUESTION_ID = ?", examId, userId, question.ID.ToString()));

                var questionActual = GroupActual.EXAM_ACTUAL_Qs.Where(o => o.QUESTION_ID == question.ID.ToString()).FirstOrDefault();


                ans.ANSWERED = answerId;
                ans.POINTS_GAINED = 0;
                ans.ELAPSED_DATE = DateTime.Now;



                ans.Save();


            }
            catch (Exception ex)
            {
                e.Result = ex.Message;
            }
        }
    }
}
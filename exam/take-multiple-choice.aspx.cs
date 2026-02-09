using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class take_multiple_choice : System.Web.UI.Page
    {

        DevExpress.Xpo.Session session1;
        public BI_EXAM.Models.EXAM_ACTUAL_GROUP GroupActual { get; set; }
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

            GroupActual = session1.GetObjectByKey<BI_EXAM.Models.EXAM_ACTUAL_GROUP>(groupId);

            //var list = new List<BI_EXAM.Models.EXAM_MC_QUESTIONS>();
            //foreach (var q in GroupActual.EXAM_ACTUAL_Qs)
            //{
            //    list.Add(GroupActual.Session.GetObjectByKey<BI_EXAM.Models.EXAM_MC_QUESTIONS>(Guid.Parse(q.QUESTION_ID)));
            //}

            var questionIds = GroupActual.EXAM_ACTUAL_Qs.Select(o => Guid.Parse(o.QUESTION_ID));
            var xpquery = new DevExpress.Xpo.XPQuery<BI_EXAM.Models.EXAM_MC_QUESTIONS>(session1);
            var r = (from x in xpquery where questionIds.Contains(x.ID) select x);


            ASPxGridView1.DataSource = r.ToList();
            ASPxGridView1.DataBind();

        }


        protected void ASPxGridView1_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (e.RowType != DevExpress.Web.GridViewRowType.Data)
                return;

            var ctrl = ASPxGridView1.FindRowTemplateControl(e.VisibleIndex, "biQuestionImage") as DevExpress.Web.ASPxBinaryImage;
            ctrl.Visible = !(ctrl.Value == null);

        
            
            var q = session1.GetObjectByKey<BI_EXAM.Models.EXAM_MC_QUESTIONS>(ASPxGridView1.GetRowValues(e.VisibleIndex, "ID"));
            var answered = session1.FindObject<BI_EXAM.Models.EXAM_ACTUAL_ANS>(DevExpress.Data.Filtering.CriteriaOperator.Parse("EXAM_ID = ? && EMP_ID = ? && EXAM_QUESTION_ID = ?", GroupActual.EXAM_ID.ID, Session["USER_ID"], q.ID.ToString()));
            
            var rb = ASPxGridView1.FindRowTemplateControl(e.VisibleIndex, "ASPxRadioButtonList1") as DevExpress.Web.ASPxRadioButtonList;
            foreach (var ans in q.MC_ANSWERs.Randomize())
            {
                var item = new DevExpress.Web.ListEditItem(ans.ANSWER_W, ans.ID, ans.ANSWER_IMAGE == null ? null : "data:image;base64," + Convert.ToBase64String(ans.ANSWER_IMAGE));


                if (answered != null && answered.ANSWERED != null && answered.ANSWERED.ToUpper() == ans.ID.ToString().ToUpper())
                    item.Selected = true;
                rb.Items.Add(item);
            }



        }

        protected void ASPxCallbackSubmitAnswer_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            try
            {
                var index = ASPxGridView1.PageIndex;
                var answerId = e.Parameter;

                var examId = GroupActual.EXAM_ID.ID;
                var userId = Session["USER_ID"].ToString();
                var question = session1.GetObjectByKey<BI_EXAM.Models.EXAM_MC_QUESTIONS>(ASPxGridView1.GetRowValues(index, "ID"));

                var ans = session1.FindObject<BI_EXAM.Models.EXAM_ACTUAL_ANS>(DevExpress.Data.Filtering.CriteriaOperator.Parse("EXAM_ID = ? && EMP_ID = ? && EXAM_QUESTION_ID = ?", examId, userId, question.ID.ToString()));



                ans.ANSWERED = answerId;
                ans.POINTS_GAINED = question.ANSWER_ID.ID.ToString() == answerId ? 1 : 0;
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
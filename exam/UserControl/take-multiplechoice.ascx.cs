using BIIS_PORTAL.exam.Data;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam.UserControl
{
    public partial class take_multiplechoice : System.Web.UI.UserControl
    {
     
        public OracleConnection Conn { get; set; }

        public EXAM_ACTUAL_GROUP Group { get; set; }

        public List<EXAM_MC_QUESTIONS> Questionnaires { get; set; }

        public List<EXAM_ACTUAL_ANS> AnsweredQuestionDetails { get; set; }

        public string EmpId { get; set; }

        protected override void OnInit(EventArgs e)
        {
            ASPxGridView1.ClientInstanceName = "grid" + ID;
            base.OnInit(e);
        }





        protected void Page_Load(object sender, EventArgs e)
        {
            // to lower yung question id dahil nag to upper nung nag save
            Group.Questions.ForEach(fe => fe.QUESTION_ID = fe.QUESTION_ID.ToLower());


            Questionnaires = Conn.Query<EXAM_MC_QUESTIONS>("SELECT * FROM EXAM_MC_QUESTIONS WHERE ID IN :IDS", new { IDS = Group.Questions.Select(s => s.QUESTION_ID) }).ToList();


            var answerDetails = Conn.Query<EXAM_MC_ANSWERS>("SELECT * FROM EXAM_MC_ANSWERS WHERE QUESTION_ID IN :IDS", new { IDS = Questionnaires.Select(s => s.ID) }).ToList();


            AnsweredQuestionDetails = Conn.Query<EXAM_ACTUAL_ANS>("SELECT * FROM EXAM_ACTUAL_ANS WHERE QUESTION_ID_ACTUAL IN :IDS", new { IDS = Group.Questions.Select(s => s.ID) }).ToList();

            Questionnaires.ForEach(fe => fe.Answers.AddRange(answerDetails.Where(w => w.QUESTION_ID == fe.ID)));

            var ds = new List<QuestionMC>();

            foreach (var q in Group.Questions)
            {

                var copiedQuestion = Questionnaires.FirstOrDefault(f => f.ID == q.QUESTION_ID);

                ds.Add(new QuestionMC { ID = q.ID, QUESTION_W = copiedQuestion.QUESTION_W, QUESTION_IMAGE = copiedQuestion.QUESTION_IMAGE, QUESTION_DESC = copiedQuestion.QUESTION_DESC, SORT_ORDER = q.POSITION });
            }

            ASPxGridView1.DataSource = ds.OrderBy(o => o.SORT_ORDER).ToList();
            ASPxGridView1.DataBind();

        }

        protected void ASPxGridView1_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (e.RowType != DevExpress.Web.GridViewRowType.Data)
                return;

            var ctrl = ASPxGridView1.FindRowTemplateControl(e.VisibleIndex, "biQuestionImage") as DevExpress.Web.ASPxBinaryImage;
            ctrl.Visible = !(ctrl.Value == null);

            var rb = ASPxGridView1.FindRowTemplateControl(e.VisibleIndex, "ASPxRadioButtonList1") as DevExpress.Web.ASPxRadioButtonList;


            var questionActualId = ASPxGridView1.GetRowValues(e.VisibleIndex, "ID").ToString();

            var questionActual = Group.Questions.Find(f => f.ID == questionActualId);

           var q = Questionnaires.Find(f => f.ID == questionActual.QUESTION_ID);

            var answered = AnsweredQuestionDetails.Find(f => f.QUESTION_ID_ACTUAL == questionActual.ID);

           foreach(var a in q.Answers.Randomize())
            {
                var item = new DevExpress.Web.ListEditItem(a.ANSWER_W, a.ID, a.ANSWER_IMAGE == null ? null : "data:image;base64," + Convert.ToBase64String(a.ANSWER_IMAGE));


                if (answered != null && answered.ANSWERED != null && answered.ANSWERED.ToUpper() == a.ID.ToString().ToUpper())
                    item.Selected = true;

                rb.Items.Add(item);
            }

        }

        protected void ASPxRadioButtonList1_Init(object sender, EventArgs e)
        {
            var rbList = sender as DevExpress.Web.ASPxRadioButtonList;
            var container = rbList.NamingContainer as DevExpress.Web.GridViewDataRowTemplateContainer;

            var qId = ASPxGridView1.GetRowValues(container.VisibleIndex, "ID");

            var evt = "function(s,e) { ASPxCallbackPanelAnswerChanged.PerformCallback('" + qId.ToString() + ";MULTIPLE CHOICE;' +" + "s.GetSelectedItem().value" + "); }";
            rbList.ClientSideEvents.SelectedIndexChanged = evt;
        }
    }

    public class QuestionMC
    {
        public string ID { get; set; }

        public string QUESTION_W { get; set; }

        public byte[] QUESTION_IMAGE { get; set; }

        public string QUESTION_DESC { get; set; }

        public decimal SORT_ORDER { get; set; }

    }
}
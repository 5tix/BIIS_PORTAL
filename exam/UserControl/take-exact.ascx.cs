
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
    public partial class take_exact : System.Web.UI.UserControl
    {

        public EXAM_ACTUAL_GROUP Group { get; set; }

        public List<EXAM_EXACT_QUESTIONS> Questionnaires { get; set; }

        public List<EXAM_ACTUAL_ANS> AnsweredQuestionDetails { get; set; }

        public string EmpId { get; set; }
        public OracleConnection Conn { get; internal set; }

        protected override void OnInit(EventArgs e)
        {
          
            ASPxGridView1.ClientInstanceName = "grid" + ID;
            base.OnInit(e);

        }

      

        protected void Page_Load(object sender, EventArgs e)
        {

            // to lower yung question id dahil nag to upper nung nag save
            Group.Questions.ForEach(fe => fe.QUESTION_ID = fe.QUESTION_ID.ToLower());

            Questionnaires = Conn.Query<EXAM_EXACT_QUESTIONS>("SELECT * FROM EXAM_EXACT_QUESTIONS WHERE ID IN :IDS", new { IDS = Group.Questions.Select(s => s.QUESTION_ID) }).ToList();

            AnsweredQuestionDetails = Conn.Query<EXAM_ACTUAL_ANS>("SELECT * FROM EXAM_ACTUAL_ANS WHERE QUESTION_ID_ACTUAL IN :IDS", new { IDS = Group.Questions.Select(s => s.ID) }).ToList();

   

            var ds = new List<QuestionExact>();

            foreach (var q in Group.Questions)
            {

                var copiedQuestion = Questionnaires.FirstOrDefault(f => f.ID == q.QUESTION_ID);

                ds.Add(new QuestionExact { ID = q.ID, QUESTION_W = copiedQuestion.QUESTION_W, QUESTION_IMAGE = copiedQuestion.QUESTION_IMAGE, QUESTION_DESC = copiedQuestion.QUESTION_DESC, SORT_ORDER = q.POSITION });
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

            var txt = ASPxGridView1.FindRowTemplateControl(e.VisibleIndex, "txtExactAnswer") as DevExpress.Web.ASPxTextBox;

            var questionActualId = ASPxGridView1.GetRowValues(e.VisibleIndex, "ID").ToString();

            var questionActual = Group.Questions.Find(f => f.ID == questionActualId);

            var answered = AnsweredQuestionDetails.Find(f => f.QUESTION_ID_ACTUAL == questionActual.ID);

            
            if (answered != null)
                txt.Value = answered.ANSWERED;

        }



        protected void txtExactAnswer_Init(object sender, EventArgs e)
        {
            var txt = sender as DevExpress.Web.ASPxTextBox;
            var container = txt.NamingContainer as DevExpress.Web.GridViewDataRowTemplateContainer;

            var qId = ASPxGridView1.GetRowValues(container.VisibleIndex, "ID");

            var evt = "function(s,e) { ASPxCallbackPanelAnswerChanged.PerformCallback('" + qId.ToString() + ";EXACT;' +" + "s.GetText()" + "); }";
            txt.ClientSideEvents.TextChanged = evt;
        }
    }

    public class QuestionExact
    {
        public string ID { get; set; }

        public string QUESTION_W { get; set; }

        public byte[] QUESTION_IMAGE { get; set; }

        public string QUESTION_DESC { get; set; }

        public decimal SORT_ORDER { get; set; }

    }
}
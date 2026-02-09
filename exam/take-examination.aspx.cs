using BIIS_PORTAL.exam.Data;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class take_examination : System.Web.UI.Page
    {
        // submitted, noshow, elapsed, leave-elapsed

        public EXAM_EXAMINATION Examination { get; set; }

        public EXAM_ACTUAL_RESULTS AR { get; set; }

        public List<QuestionLegendAnswer> Legends { get; set; } = new List<QuestionLegendAnswer>();

        public string CourseName { get; set; }

        public bool IsViewing { get; set; }

        private string ExamineeId;


        OracleConnection conn;

        protected override void Render(HtmlTextWriter writer)
        {
            base.Render(writer);

            if (conn != null)
            {
                conn.Dispose();
            }
        }

        public decimal TimeRemaining { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_EXAM_CONN"].ConnectionString);


            if (string.IsNullOrEmpty(Request.QueryString["examId"]))
            {
                Response.Redirect("~/exam/my-examination.aspx", true);
                return;
            }

            if (Session["USER_ID"] != null)
            {
                ExamineeId = Session["USER_ID"].ToString();
            }


            if (!IsPostBack)
            {

                if (!string.IsNullOrEmpty(Request.QueryString["empId"]))
                {

                    //override examinee if viewing
                    ExamineeId = Request.QueryString["empId"];
                    ASPxPanelExamMain.Enabled = false;
                    btnSubmit.Visible = false;
                    IsViewing = true;
                    divTimer.Visible = false;
                }

                var examId = Request.QueryString["examId"];

              

               
                conn.Open();


                Examination = conn.QueryFirstOrDefault<EXAM_EXAMINATION>("SELECT * FROM EXAM_EXAMINATION WHERE ID = :ID", new { ID = examId });

                CourseName = conn.QueryFirstOrDefault<string>("SELECT COURSE_NAME FROM EXAM_COURSE WHERE ID = :ID", new { ID = Examination.COURSE_ID });

                if (Examination == null)
                {
                    Response.Redirect("~/exam/my-examination.aspx", true);
                    return;
                }




                Session["EXAM_Q_NUMBER"] = 0;
                Session.Timeout = 185;

                InitializeExamination(conn, examId, ExamineeId);

                if (!string.IsNullOrEmpty(Request.QueryString["empId"]))
                    return;

                TimeRemaining = Examination.TIME_REMAINING;
                if (TimeRemaining <= 0 || AR.STATUS == "SUBMITTED")
                    Response.Redirect("~/exam/my-examination.aspx", true);

                var i = Session["EMP_IMG"];
                ASPxBinaryImagePhoto.Value = i;
            }


            if (Legends == null || Legends.Count == 0)
            {
                Legends = Session["EXAM_LEGENDS"] as List<QuestionLegendAnswer>;
            }




        }


        void InitializeExamination(OracleConnection conn, string examId, string empId)
        {

            AR = conn.QueryFirstOrDefault<EXAM_ACTUAL_RESULTS>("SELECT * FROM EXAM_ACTUAL_RESULTS WHERE EXAM_ID = :EXAM_ID AND EMP_ID = :EMP_ID", new { EXAM_ID = examId, EMP_ID = empId });

            if (AR == null)
            {
                return;
            }


            if (!IsViewing)
            {
                if (!AR.TAKE_DATE.HasValue)
                {
                    conn.Execute("UPDATE EXAM_ACTUAL_RESULTS SET TAKE_DATE = :TAKE_DATE WHERE EXAM_ID = :EXAM_ID AND EMP_ID = :EMP_ID", new { TAKE_DATE = DateTime.Now, EXAM_ID = examId, EMP_ID = ExamineeId });
                }
            }

            var groups = conn.Query<EXAM_ACTUAL_GROUP>("SELECT * FROM EXAM_ACTUAL_GROUP WHERE EXAM_ID = :EXAM_ID AND EMP_ID = :EMP_ID ORDER BY POSITION", new { EXAM_ID = examId, EMP_ID = empId }).ToList();

            var groupInfo = conn.Query<EXAM_Q_GROUP>("SELECT * FROM EXAM_Q_GROUP WHERE ID IN :ids", new { ids = groups.Select(s => s.GROUP_ID) }).ToList();

            groups.ForEach(fe => fe.GroupInfo = groupInfo.Find(f => f.ID == fe.GROUP_ID));


            var questions = conn.Query<EXAM_ACTUAL_Q>("SELECT * FROM EXAM_ACTUAL_Q WHERE GROUP_ID_ACTUAL IN :ids ", new { ids = groups.Select(s => s.ID) }).ToList();

            groups.ForEach(fe => fe.Questions.AddRange(questions.Where(w => w.GROUP_ID_ACTUAL == fe.ID)));


            var answered = conn.Query<EXAM_ACTUAL_ANS>("SELECT * FROM EXAM_ACTUAL_ANS WHERE QUESTION_ID_ACTUAL IN :IDS", new { IDS = questions.Select(s => s.ID) }).ToList();

            foreach (var g in groups)
            {
                foreach (var q in g.Questions.OrderBy(o => o.POSITION))
                {
                    var ans = answered.Find(f => f.QUESTION_ID_ACTUAL == q.ID);
                    Legends.Add(new QuestionLegendAnswer() { ANSWERED = ans.ANSWERED, POINTS_GAINED = ans.POINTS_GAINED, ID = ans.ID });
                }
            }

            Session["EXAM_LEGENDS"] = Legends;


            int UserControlIdCounter = 1;

            foreach (var g in groups)
            {
                if (g.GroupInfo.GROUP_TYPE == "MULTIPLE CHOICE")
                {
                    var ctrl = LoadControl("~/exam/UserControl/take-multiplechoice.ascx") as UserControl.take_multiplechoice;
                    ctrl.ID = "USERCONTROL" + UserControlIdCounter;
                    ctrl.Group = g;
                    ctrl.Conn = conn;
                    ctrl.EmpId = ExamineeId;
                    ASPxPanelExamMain.Controls.Add(ctrl);
                }
                else if (g.GroupInfo.GROUP_TYPE == "EXACT")
                {
                    var ctrl = LoadControl("~/exam/UserControl/take-exact.ascx") as exam.UserControl.take_exact;
                    ctrl.ID = "USERCONTROL" + UserControlIdCounter;
                    ctrl.Group = g;
                    ctrl.Conn = conn;
                    ctrl.EmpId = ExamineeId;
                    ASPxPanelExamMain.Controls.Add(ctrl);
                }
                else if (g.GroupInfo.GROUP_TYPE == "ESSAY")
                {
                    var ctrl = LoadControl("~/exam/UserControl/take-essay.ascx") as exam.UserControl.take_essay;
                    ctrl.ID = "USERCONTROL" + UserControlIdCounter;
                    ctrl.Group = g;
                    ctrl.Conn = conn;
                    ctrl.EmpId = ExamineeId;
                    ASPxPanelExamMain.Controls.Add(ctrl);
                }

                UserControlIdCounter++;

            }
        }

        protected void ASPxCallbackSubmit_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            
            var examId = Request.QueryString["examId"];
            var examinee = Session["USER_ID"];

            conn.Execute("UPDATE EXAM_ACTUAL_RESULTS SET STATUS = 'SUBMITTED', ELAPSED_DATE = :D WHERE EXAM_ID = :EXAMID AND EMP_ID = :EMPID", new { D = DateTime.Now, EXAMID = examId, EMPID = examinee });

            e.Result = examId;
        }



        protected void ASPxCallbackPanelAnswerChanged_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var paramss = e.Parameter.Split(';'); // questionid;grouptype;answerId(answer);

            if (paramss[1] == "MULTIPLE CHOICE")
            {        
                try
                {
                    var answerActual = conn.QueryFirstOrDefault<EXAM_ACTUAL_ANS>("SELECT * FROM EXAM_ACTUAL_ANS WHERE QUESTION_ID_ACTUAL = :QUESTION_ID_ACTUAL", new { QUESTION_ID_ACTUAL = paramss[0] });


                    var question = conn.QueryFirstOrDefault<EXAM_MC_QUESTIONS>("SELECT * FROM EXAM_MC_QUESTIONS WHERE ID = :ID", new { ID = answerActual.EXAM_QUESTION_ID });

                    var l = Legends.FirstOrDefault(f => f.ID == answerActual.ID.ToString());
                    l.ANSWERED = paramss[2];
                    l.POINTS_GAINED = question.ANSWER_ID == paramss[2] ? 1 : 0;


                    var i = conn.Execute("UPDATE EXAM_ACTUAL_ANS SET ANSWERED = :ANS, POINTS_GAINED = :PTS WHERE ID = :ID", new { ANS = l.ANSWERED, PTS = l.POINTS_GAINED, ID = answerActual.ID });

                }
                catch (Exception ex)
                {
                    ASPxCallbackPanelAnswerChanged.JSProperties["cpError"] = ex.Message;
                }


            }
            else if (paramss[1] == "EXACT")
            {

                try
                {
                    var answerActual = conn.QueryFirstOrDefault<EXAM_ACTUAL_ANS>("SELECT * FROM EXAM_ACTUAL_ANS WHERE QUESTION_ID_ACTUAL = :QUESTION_ID_ACTUAL", new { QUESTION_ID_ACTUAL = paramss[0] });


                    var question = conn.QueryFirstOrDefault<EXAM_EXACT_QUESTIONS>("SELECT * FROM EXAM_EXACT_QUESTIONS WHERE ID = :ID", new { ID = answerActual.EXAM_QUESTION_ID });

                    var l = Legends.FirstOrDefault(f => f.ID == answerActual.ID.ToString());
                    l.ANSWERED = paramss[2];
                    l.POINTS_GAINED = question.ANSWER_W == paramss[2].ToUpper() ? 1 : 0;


                    var i = conn.Execute("UPDATE EXAM_ACTUAL_ANS SET ANSWERED = :ANS, POINTS_GAINED = :PTS WHERE ID = :ID", new { ANS = l.ANSWERED, PTS = l.POINTS_GAINED, ID = answerActual.ID });

                   

                }
                catch (Exception ex)
                {
                    ASPxCallbackPanelAnswerChanged.JSProperties["cpError"] = ex.Message;
                }



            }
            else if (paramss[1] == "ESSAY")
            {
                try
                {
                    var answerActual = conn.QueryFirstOrDefault<EXAM_ACTUAL_ANS>("SELECT * FROM EXAM_ACTUAL_ANS WHERE QUESTION_ID_ACTUAL = :QUESTION_ID_ACTUAL", new { QUESTION_ID_ACTUAL = paramss[0] });


                    var question = conn.QueryFirstOrDefault<EXAM_ESSAY_QUESTIONS>("SELECT * FROM EXAM_ESSAY_QUESTIONS WHERE ID = :ID", new { ID = answerActual.EXAM_QUESTION_ID });

                    var l = Legends.FirstOrDefault(f => f.ID == answerActual.ID.ToString());

                    l.ANSWERED = paramss[2].Trim();
                   
                    var i = conn.Execute("UPDATE EXAM_ACTUAL_ANS SET ANSWERED = :ANS, POINTS_GAINED = :PTS WHERE ID = :ID", new { ANS = l.ANSWERED, PTS = 0, ID = answerActual.ID });

                }
                catch (Exception ex)
                {
                    ASPxCallbackPanelAnswerChanged.JSProperties["cpError"] = ex.Message;
                }


            }

            Session["EXAM_LEGENDS"] = Legends;
        }
    }

    public class QuestionLegendAnswer
    {
        public string ID { get; set; }
        public string ANSWERED { get; set; }
        public decimal POINTS_GAINED { get; set; }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class manage_examination : System.Web.UI.Page
    {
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

            if (!IsPostBack)
            {
                Session.Remove("ExamManageExaminationUCControl");
            }
            else
            {
                RestoreManageExaminee();
            }

        }

        void SetSession()
        {
            if (session1 == null)
                session1 = BI_EXAM.Models.XpoHelper.GetNewSession();

            XpoDataSource1.Session = session1;
            XpoDataSource2.Session = session1;
        }

        

        protected void Page_Load(object sender, EventArgs e)
        {

        }
        

        protected void ASPxGridView1_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            var status = ASPxGridView1.GetRowValuesByKeyValue(e.Keys[0], "STATUS");

            if (status != null)
            {
                e.Cancel = true;
                throw new Exception("Changes cannot be made due to status of exam: " + status);
            }
        }



        protected void ASPxGridView1_CustomButtonInitialize(object sender, DevExpress.Web.ASPxGridViewCustomButtonEventArgs e)
        {
            if (e.CellType != DevExpress.Web.GridViewTableCommandCellType.Data)
                return;

            var values = ASPxGridView1.GetRowValues(e.VisibleIndex, "ID", "STATUS") as object[] ?? null;

            var exam = session1.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(Guid.Parse(values[0].ToString()));
            var status = values[1] ?? "";

            if (exam == null)
                return;

            if (e.ButtonID == "btnCustomConfirm")
            {
                if (status.ToString() == "")
                    e.Visible = DevExpress.Utils.DefaultBoolean.True;
            }
            else if (e.ButtonID == "btnCustomFinalize")
            {
                if (status.ToString() == "FOR EXAMINATION")
                    e.Visible = DevExpress.Utils.DefaultBoolean.True;
            }
            else if (e.ButtonID == "btnManualCheck")
            {
                if (status.ToString() == "FOR EXAMINATION")
                    if (exam.HasManualChecking)
                        e.Visible = DevExpress.Utils.DefaultBoolean.True;
            }
            else if (e.ButtonID == "btnViewResult")
            {
                if (status.ToString() == "FINAL" || status.ToString() == "FOR EXAMINATION")
                    e.Visible = DevExpress.Utils.DefaultBoolean.True;
            }
            else if (e.ButtonID == "btnManageExaminees")
            {
                if (string.IsNullOrEmpty(status.ToString()))
                    e.Visible = DevExpress.Utils.DefaultBoolean.True;
            }
            else if (e.ButtonID == "btnManageQuestionaires")
            {
                if (string.IsNullOrEmpty(status.ToString()))
                    e.Visible = DevExpress.Utils.DefaultBoolean.True;
            }


        }

        protected void ASPxGridView1_CustomButtonCallback(object sender, DevExpress.Web.ASPxGridViewCustomButtonCallbackEventArgs e)
        {
            if (e.ButtonID == "btnCustomConfirm")
            {
                var s = ASPxGridView1.GetRowValues(e.VisibleIndex, "ID");
                using (var uow = session1.BeginNestedUnitOfWork())
                {
                    var exam = uow.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(Guid.Parse(s.ToString()));
                    if (exam == null)
                        return;
                    var group = exam.GROUP_QUESTIONs.ToList();

                    if (group.Count < 1)
                    {
                        throw new Exception("Please add questionaires to proceed.");
                    }
                    else
                    {
                        foreach (var g in group)
                        {
                            if (g.GROUP_TYPE == "MULTIPLE CHOICE")
                            {
                                if (g.EXAM_MC_QUESTIONSs.Count() < 1)
                                    throw new Exception("Please add Question to " + g.GROUP_NAME + "(" + g.GROUP_TYPE + ") to proceed.");
                            }
                            else if (g.GROUP_TYPE == "EXACT")
                            {
                                if (g.EXAM_EXACT_QUESTIONSs.Count() < 1)
                                    throw new Exception("Please add Question to " + g.GROUP_NAME + "(" + g.GROUP_TYPE + ") to proceed.");
                            }
                            else if (g.GROUP_TYPE == "ESSAY")
                            {
                                if (g.EXAM_ESSAY_QUESTIONSs.Count() < 1)
                                    throw new Exception("Please add Question to " + g.GROUP_NAME + "(" + g.GROUP_TYPE + ") to proceed.");
                            }
                        }
                    }

                    if (exam.EXAMINEEs.Count() < 1)
                        throw new Exception("Please add examinee/s to proceed.");


                    var actualResult = new DevExpress.Xpo.XPCollection<BI_EXAM.Models.EXAM_ACTUAL_RESULTS>(uow);

                    foreach (var examinee in exam.EXAMINEEs)
                    {
                        actualResult.Add(new BI_EXAM.Models.EXAM_ACTUAL_RESULTS(uow)
                        {
                            EMP_ID = examinee.EMP_ID,
                            EXAM_ID = exam,
                        });


                        var xpCollectionGroup = new DevExpress.Xpo.XPCollection<BI_EXAM.Models.EXAM_ACTUAL_GROUP>(uow, false);

                        var groups = exam.GROUP_QUESTIONs.OrderBy(order => order.SORT_ORDER).ToList();
                        var ordered = groups.Where(w => w.SORT_ORDER != 0).ToList();
                        var random = groups.Where(w => w.SORT_ORDER == 0).Randomize().ToList();

                        int i = 1;
                        foreach (var o in ordered)
                        {
                            xpCollectionGroup.Add(new BI_EXAM.Models.EXAM_ACTUAL_GROUP(uow) { EXAM_ID = exam, EMP_ID = examinee.EMP_ID, GROUP_ID = o, POSITION = i });
                            i++;
                        }

                        foreach (var o in random)
                        {
                            xpCollectionGroup.Add(new BI_EXAM.Models.EXAM_ACTUAL_GROUP(uow) { EXAM_ID = exam, EMP_ID = examinee.EMP_ID, GROUP_ID = o, POSITION = i });
                            i++;
                        }


                        var xpCollectionQuestions = new DevExpress.Xpo.XPCollection<BI_EXAM.Models.EXAM_ACTUAL_Q>(uow, false);
                        foreach (var g in xpCollectionGroup)
                        {
                            var groupQ = groups.Find(f => f.ID == g.GROUP_ID.ID);

                            if (groupQ.GROUP_TYPE == "MULTIPLE CHOICE")
                            {
                                var questions = groupQ.EXAM_MC_QUESTIONSs.OrderBy(order => order.SORT_ORDER).ToList();
                                var qOrdered = questions.Where(w => w.SORT_ORDER != 0).ToList();
                                var qRandom = questions.Where(w => w.SORT_ORDER == 0).Randomize().ToList();

                                int ii = 1;

                                foreach (var o in qOrdered)
                                {
                                    var actualQuestion = new BI_EXAM.Models.EXAM_ACTUAL_Q(uow) { EXAM_ID = exam, EMP_ID = examinee.EMP_ID, QUESTION_ID = o.ID.ToString(), POSITION = ii, GROUP_ID_ACTUAL = g };


                                    var ans = new BI_EXAM.Models.EXAM_ACTUAL_ANS(uow)
                                    {
                                        EXAM_ID = exam,
                                        EMP_ID = examinee.EMP_ID,
                                        EXAM_QUESTION_ID = uow.GetObjectByKey<BI_EXAM.Models.EXAM_MC_QUESTIONS>(Guid.Parse(actualQuestion.QUESTION_ID)).ID.ToString(),
                                        QUESTION_W = o.QUESTION_W,
                                        ANSWERED = null,
                                        QUESTION_WORTH = 1,
                                        ELAPSED_DATE = DateTime.Now,
                                        POINTS_GAINED = 0,
                                        QUESTION_ID_ACTUAL = actualQuestion,
                                    };

                                    actualQuestion.EXAM_ACTUAL_ANSs.Add(ans);

                                    xpCollectionQuestions.Add(actualQuestion);
                                    ii++;
                                }

                                foreach (var o in qRandom)
                                {
                                    var actualQuestion = new BI_EXAM.Models.EXAM_ACTUAL_Q(uow) { EXAM_ID = exam, EMP_ID = examinee.EMP_ID, QUESTION_ID = o.ID.ToString(), POSITION = ii, GROUP_ID_ACTUAL = g };

                                    var ans = new BI_EXAM.Models.EXAM_ACTUAL_ANS(uow)
                                    {
                                        EXAM_ID = exam,
                                        EMP_ID = examinee.EMP_ID,
                                        EXAM_QUESTION_ID = uow.GetObjectByKey<BI_EXAM.Models.EXAM_MC_QUESTIONS>(Guid.Parse(actualQuestion.QUESTION_ID)).ID.ToString(),
                                        QUESTION_W = o.QUESTION_W,
                                        ANSWERED = null,
                                        QUESTION_WORTH = 1,
                                        ELAPSED_DATE = DateTime.Now,
                                        POINTS_GAINED = 0,
                                        QUESTION_ID_ACTUAL = actualQuestion,
                                    };

                                    actualQuestion.EXAM_ACTUAL_ANSs.Add(ans);

                                    xpCollectionQuestions.Add(actualQuestion);
                                    ii++;
                                }
                            }
                            else if (groupQ.GROUP_TYPE == "EXACT")
                            {
                                var questions = groupQ.EXAM_EXACT_QUESTIONSs.OrderBy(order => order.SORT_ORDER).ToList();
                                var qOrdered = questions.Where(w => w.SORT_ORDER != 0).ToList();
                                var qRandom = questions.Where(w => w.SORT_ORDER == 0).Randomize().ToList();

                                int ii = 1;

                                foreach (var o in qOrdered)
                                {
                                    var actualQuestion = new BI_EXAM.Models.EXAM_ACTUAL_Q(uow) { EXAM_ID = exam, EMP_ID = examinee.EMP_ID, QUESTION_ID = o.ID.ToString(), POSITION = ii, GROUP_ID_ACTUAL = g };

                                    var ans = new BI_EXAM.Models.EXAM_ACTUAL_ANS(uow)
                                    {
                                        EXAM_ID = exam,
                                        EMP_ID = examinee.EMP_ID,
                                        EXAM_QUESTION_ID = uow.GetObjectByKey<BI_EXAM.Models.EXAM_EXACT_QUESTIONS>(Guid.Parse(actualQuestion.QUESTION_ID)).ID.ToString(),
                                        QUESTION_W = o.QUESTION_W,
                                        ANSWERED = null,
                                        QUESTION_WORTH = 1,
                                        ELAPSED_DATE = DateTime.Now,
                                        POINTS_GAINED = 0,
                                        QUESTION_ID_ACTUAL = actualQuestion,
                                    };

                                    actualQuestion.EXAM_ACTUAL_ANSs.Add(ans);

                                    xpCollectionQuestions.Add(actualQuestion);
                                    ii++;
                                }

                                foreach (var o in qRandom)
                                {
                                    var actualQuestion = new BI_EXAM.Models.EXAM_ACTUAL_Q(uow) { EXAM_ID = exam, EMP_ID = examinee.EMP_ID, QUESTION_ID = o.ID.ToString(), POSITION = ii, GROUP_ID_ACTUAL = g };

                                    var ans = new BI_EXAM.Models.EXAM_ACTUAL_ANS(uow)
                                    {
                                        EXAM_ID = exam,
                                        EMP_ID = examinee.EMP_ID,
                                        EXAM_QUESTION_ID = uow.GetObjectByKey<BI_EXAM.Models.EXAM_EXACT_QUESTIONS>(Guid.Parse(actualQuestion.QUESTION_ID)).ID.ToString(),
                                        QUESTION_W = o.QUESTION_W,
                                        ANSWERED = null,
                                        QUESTION_WORTH = 1,
                                        ELAPSED_DATE = DateTime.Now,
                                        POINTS_GAINED = 0,
                                        QUESTION_ID_ACTUAL = actualQuestion,
                                    };

                                    actualQuestion.EXAM_ACTUAL_ANSs.Add(ans);

                                    xpCollectionQuestions.Add(actualQuestion);
                                    ii++;
                                }
                            }
                            else if (groupQ.GROUP_TYPE == "ESSAY")
                            {
                                var questions = groupQ.EXAM_ESSAY_QUESTIONSs.OrderBy(order => order.SORT_ORDER).ToList();
                                var qOrdered = questions.Where(w => w.SORT_ORDER != 0).ToList();
                                var qRandom = questions.Where(w => w.SORT_ORDER == 0).Randomize().ToList();

                                int ii = 1;

                                foreach (var o in qOrdered)
                                {
                                    var actualQuestion = new BI_EXAM.Models.EXAM_ACTUAL_Q(uow) { EXAM_ID = exam, EMP_ID = examinee.EMP_ID, QUESTION_ID = o.ID.ToString(), POSITION = ii, GROUP_ID_ACTUAL = g };

                                    var essay = uow.GetObjectByKey<BI_EXAM.Models.EXAM_ESSAY_QUESTIONS>(Guid.Parse(actualQuestion.QUESTION_ID));

                                    var ans = new BI_EXAM.Models.EXAM_ACTUAL_ANS(uow)
                                    {
                                        EXAM_ID = exam,
                                        EMP_ID = examinee.EMP_ID,
                                        EXAM_QUESTION_ID = essay.ID.ToString(),
                                        QUESTION_W = o.QUESTION_W,
                                        ANSWERED = null,
                                        QUESTION_WORTH = essay.POINTS,
                                        ELAPSED_DATE = DateTime.Now,
                                        POINTS_GAINED = 0,
                                        QUESTION_ID_ACTUAL = actualQuestion,
                                    };

                                    actualQuestion.EXAM_ACTUAL_ANSs.Add(ans);

                                    xpCollectionQuestions.Add(actualQuestion);
                                    ii++;
                                }

                                foreach (var o in qRandom)
                                {
                                    var actualQuestion = new BI_EXAM.Models.EXAM_ACTUAL_Q(uow) { EXAM_ID = exam, EMP_ID = examinee.EMP_ID, QUESTION_ID = o.ID.ToString(), POSITION = ii, GROUP_ID_ACTUAL = g };

                                    var essay = uow.GetObjectByKey<BI_EXAM.Models.EXAM_ESSAY_QUESTIONS>(Guid.Parse(actualQuestion.QUESTION_ID));

                                    var ans = new BI_EXAM.Models.EXAM_ACTUAL_ANS(uow)
                                    {
                                        EXAM_ID = exam,
                                        EMP_ID = examinee.EMP_ID,
                                        EXAM_QUESTION_ID = essay.ID.ToString(),
                                        QUESTION_W = o.QUESTION_W,
                                        ANSWERED = null,
                                        QUESTION_WORTH = essay.POINTS,
                                        ELAPSED_DATE = DateTime.Now,
                                        POINTS_GAINED = 0,
                                        QUESTION_ID_ACTUAL = actualQuestion,
                                    };

                                    actualQuestion.EXAM_ACTUAL_ANSs.Add(ans);

                                    xpCollectionQuestions.Add(actualQuestion);
                                    ii++;
                                }
                            }
                        }




                    }

                    exam.STATUS = "FOR EXAMINATION";

                    uow.CommitChanges();

                    ASPxGridView1.DataBind();
                }
            }
            else if (e.ButtonID == "btnCustomFinalize")
            {
                var s = ASPxGridView1.GetRowValues(e.VisibleIndex, "ID");
                var exam = session1.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(Guid.Parse(s.ToString()));
                exam.STATUS = "FINAL";
                exam.Save();
                ASPxGridView1.DataBind();
            }

        }


        protected void ASPxGridView1_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            if (e.Item.Name == "btnDuplicate")
            {
                var key = ASPxGridView1.GetRowValues(ASPxGridView1.FocusedRowIndex, "ID");


                using (var uow = session1.BeginNestedUnitOfWork())
                {
                    var exam = uow.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(Guid.Parse(key.ToString()));
                    var duplicateExam = new BI_EXAM.Models.EXAM_EXAMINATION(uow)
                    {
                        ADMINISTERED_BY = exam.ADMINISTERED_BY,
                        COURSE_ID = exam.COURSE_ID,
                        EXAM_DATE = exam.EXAM_DATE,
                        EXAM_DESC = exam.EXAM_DESC,
                        EXAM_NAME = exam.EXAM_NAME + "(Duplicate)",
                        EXAM_LOCATION = exam.EXAM_LOCATION,
                        MIN_SCORE = exam.MIN_SCORE,
                        PASSING_RATE = exam.PASSING_RATE,
                        REMARKS = exam.REMARKS,
                        SCHED_TIME_END = exam.SCHED_TIME_END,
                        SCHED_TIME_START = exam.SCHED_TIME_START,
                        STATUS = null,
                        
                    };

                    foreach (var g in exam.GROUP_QUESTIONs.ToList())
                    {
                        var newG = new BI_EXAM.Models.EXAM_Q_GROUP(uow)
                        {
                            GROUP_NAME = g.GROUP_NAME,
                            GROUP_DESC = g.GROUP_DESC,
                            GROUP_TYPE = g.GROUP_TYPE,
                            SORT_ORDER = g.SORT_ORDER,
                        };

                        if (newG.GROUP_TYPE == "MULTIPLE CHOICE")
                        {
                            

                            foreach (var q in g.EXAM_MC_QUESTIONSs)
                            {
                                var newQ = new BI_EXAM.Models.EXAM_MC_QUESTIONS(uow)
                                {
                                    CATEGORY_ID = q.CATEGORY_ID,
                                    QUESTION_ID = q.QUESTION_ID,
                                    QUESTION_W = q.QUESTION_W,
                                    QUESTION_DESC = q.QUESTION_DESC,
                                    QUESTION_IMAGE = q.QUESTION_IMAGE,
                                    SORT_ORDER = q.SORT_ORDER,
                                    
                                };

                                foreach(var a in q.MC_ANSWERs)
                                {
                                    var newA = new BI_EXAM.Models.EXAM_MC_ANSWERS(uow)
                                    {
                                        QUESTION_ID = newQ,
                                        ANSWER_ID = a.ANSWER_ID,
                                        ANSWER_W = a.ANSWER_W,
                                        ANSWER_IMAGE = a.ANSWER_IMAGE,
                                        SORT_ORDER = a.SORT_ORDER,
                                       
                                    };

                                    newQ.MC_ANSWERs.Add(newA);

                                    if (q.ANSWER_ID.ANSWER_ID == newA.ANSWER_ID)
                                        newQ.ANSWER_ID = newA;
                                    
                                }

                                newG.EXAM_MC_QUESTIONSs.Add(newQ);
                            }
                        }
                        else if (newG.GROUP_TYPE == "EXACT")
                        {
                            foreach (var q in g.EXAM_EXACT_QUESTIONSs)
                            {
                                var newQ = new BI_EXAM.Models.EXAM_EXACT_QUESTIONS(uow)
                                {
                                    CATEGORY_ID = q.CATEGORY_ID,
                                    QUESTION_ID = q.QUESTION_ID,
                                    QUESTION_W = q.QUESTION_W,
                                    QUESTION_DESC = q.QUESTION_DESC,
                                    QUESTION_IMAGE = q.QUESTION_IMAGE,
                                    SORT_ORDER = q.SORT_ORDER,
                                    ANSWER_W = q.ANSWER_W,
                                };

                                newG.EXAM_EXACT_QUESTIONSs.Add(newQ);
                            }
                        }
                        else if (newG.GROUP_TYPE == "ESSAY")
                        {
                            foreach (var q in g.EXAM_ESSAY_QUESTIONSs)
                            {
                                var newQ = new BI_EXAM.Models.EXAM_ESSAY_QUESTIONS(uow)
                                {
                                    CATEGORY_ID = q.CATEGORY_ID,
                                    QUESTION_ID = q.QUESTION_ID,
                                    QUESTION_W = q.QUESTION_W,
                                    QUESTION_DESC = q.QUESTION_DESC,
                                    QUESTION_IMAGE = q.QUESTION_IMAGE,
                                    SORT_ORDER = q.SORT_ORDER,
                                    POINTS = q.POINTS,
                                };

                                newG.EXAM_ESSAY_QUESTIONSs.Add(newQ);
                            }
                        }

                        duplicateExam.GROUP_QUESTIONs.Add(newG);
                    }


                    uow.CommitChanges();
                    ASPxGridView1.DataBind();
                }





            }
        }


        protected void ASPxCallbackPanelModules_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (e.Parameter == null)
                return;

            Session.Remove("ExamManageExaminationUCControl");
            ASPxCallbackPanelModules.Controls.Clear();

            var p = e.Parameter.Split(';');
            CreateManageExaminees(p[0], Guid.NewGuid().ToString(), ASPxGridView1.GetRowValues(int.Parse(p[1]), "ID").ToString());
        }

        void CreateManageExaminees(string ucType, string ucId, string examId)
        {

            var ucParams = new List<string>();
            if (ucType == "ManageExaminees")
            {
                var uc = LoadControl("~/exam/UserControl/manage-examinees.ascx") as UserControl.manage_examinees;
                uc.ExamId = examId;
                uc.ID = ucId;

                ucParams.Add(ucType);
                ucParams.Add(ucId);
                ucParams.Add(examId);


                ASPxCallbackPanelModules.Controls.Add(uc);
            }
            else if (ucType == "ManageQuestionaires")
            {
                var uc = LoadControl("~/exam/UserControl/manage-questionaires.ascx") as UserControl.manage_questionaires;
                uc.ExamId = examId;
                uc.ID = ucId;


                ucParams.Add(ucType);
                ucParams.Add(ucId);
                ucParams.Add(examId);

                ASPxCallbackPanelModules.Controls.Add(uc);
            }
            else if (ucType == "ManualCheck")
            {
                var uc = LoadControl("~/exam/UserControl/manual-checking.ascx") as UserControl.manual_checking;
                uc.ExamId = examId;
                uc.ID = ucId;


                ucParams.Add(ucType);
                ucParams.Add(ucId);
                ucParams.Add(examId);

                ASPxCallbackPanelModules.Controls.Add(uc);
            }

            Session["ExamManageExaminationUCControl"] = ucParams;
        }

        void RestoreManageExaminee()
        {
            var ucParams = Session["ExamManageExaminationUCControl"] as List<string>;
            if (ucParams != null)
            {
                CreateManageExaminees(ucParams[0], ucParams[1], ucParams[2]);
            }

        }

        protected void ASPxGridView1_CustomErrorText(object sender, DevExpress.Web.ASPxGridViewCustomErrorTextEventArgs e)
        {
            e.ErrorText = "ERROR: " + e.Exception.Message;
        }
    }


    public static class IEnumerableExtensions
    {
        static Random r = new Random(Guid.NewGuid().GetHashCode());
        public static IEnumerable<t> Randomize<t>(this IEnumerable<t> target)
        {
            return target.OrderBy(x => (r.Next()));
        }
    }
}
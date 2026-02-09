using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class manage_exam_add_exact : System.Web.UI.Page
    {
        private DevExpress.Xpo.Session session1;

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
            XpoDataSource2.Session = session1;
            XpoDataSource3.Session = session1;
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ASPxGridView2_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var groupId = Request.QueryString["groupId"];
            var ss = ASPxGridView2.GetSelectedFieldValues("ID", "CATEGORY_ID!Key", "QUESTION_W", "QUESTION_IMAGE", "QUESTION_DESC", "ANSWER_W");
            if (ss.Count < 1)
                return;


            using (var conn = new Oracle.ManagedDataAccess.Client.OracleConnection(System.Configuration.ConfigurationManager.ConnectionStrings["BI_EXAM_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (var trans = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        cmd.Transaction = trans;


                        try
                        {
                            foreach (object[] s in ss)
                            {
                                var newQuestionId = Guid.NewGuid().ToString();

                                if (s[5] == null || string.IsNullOrEmpty(s[5].ToString()))
                                    throw new Exception("Cannot add question with no answer.");

                                cmd.Parameters.Clear();
                                cmd.CommandText = "INSERT INTO EXAM_EXACT_QUESTIONS (ID, GROUP_QUESTION_ID, CATEGORY_ID, QUESTION_ID, QUESTION_W, QUESTION_IMAGE, QUESTION_DESC, ANSWER_W, SORT_ORDER) VALUES (:param1, :param2, :param3, :param4, :param5, :param6, :param7, :param8, :param9 )";

                                cmd.Parameters.Clear();
                                cmd.Parameters.Add(":param1", newQuestionId);
                                cmd.Parameters.Add(":param2", groupId);
                                cmd.Parameters.Add(":param3", s[1].ToString());
                                cmd.Parameters.Add(":param4", s[0].ToString());
                                cmd.Parameters.Add(":param5", s[2]);
                                cmd.Parameters.Add(":param6", s[3]);
                                cmd.Parameters.Add(":param7", s[4]);
                                cmd.Parameters.Add(":param8", s[5]);
                                cmd.Parameters.Add(":param9", Convert.ToDecimal(0));
                                cmd.ExecuteNonQuery();
                                
                            }

                            trans.Commit();

                        }
                        catch (Exception ex)
                        {
                            trans.Rollback();
                        }

                    }
                }
            }
            
            ASPxGridView2.Selection.UnselectAll();
        }
    }
}
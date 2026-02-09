using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using System.Threading.Tasks;

namespace BIIS_PORTAL.ELearning
{

    public partial class CourseInformation : System.Web.UI.Page
    {
        public string requestID;
        private string coursenameID;
        protected bool status;
        protected void Page_Load(object sender, EventArgs e)
        {



        }

        protected void Page_Init(object sender, EventArgs e)
        {

            try
            {
                if ((Request["id"].ToString()) != null)
                {
                    _WEBTITLE.Text = Request["id"].ToString();
                    _SelectingTopicList(Request["id"].ToString());
                    _GridSelecting(Request["id"].ToString());
                    Session["STATUS"] = true;
                    CommentDataBint();
                }
            }
            catch (Exception ex)
            {


            }

        }

        private bool _StatusChecking()
        {
            bool isExisting;
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT EMP_ID FROM LEARNING_EMP_COURSE WHERE (EMP_ID = :EMP_ID AND COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.NVarchar2).Value = "172263";
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.NVarchar2).Value = "1bebaeb8-45d2-4991-abf4-af754449a6af";
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        isExisting = true;
                    }
                    else
                    {
                        isExisting = false;
                    }
                }
            }
            return isExisting;
        }

        private void DocumentViewing()
        {
            var id = Session["CourseTopicParameter"].ToString();
            string embed = "<object data=\"{0}{1}\" type=\"application/pdf\" width=\"850px\" height=\"600px\">";
            embed += "If you are unable to view file, you can download from <a href = \"{0}{1}&download=1\">here</a>";
            embed += " or download <a target = \"_blank\" href = \"http://get.adobe.com/reader/\">Adobe PDF Reader</a> to view the file.";
            embed += "</object>";
            ltEmbed.Text = string.Format(embed, ResolveUrl("HTTPHandler/FileCS.ashx?Id="), id);
        }

        private void _GridSelecting(string TopicName)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = TopicName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        coursenameID = dt.Rows[0]["ID"].ToString();


                    }
                    else
                    {


                    }
                }
            }
        }

        private void BindDataVideoList()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();

                string query = "SELECT ID  FROM LEARNING_FILE WHERE (SUB_TOPIC_ID = :SUB_TOPIC_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("SUB_TOPIC_ID", OracleDbType.NVarchar2).Value = Session["CourseTopicParameter"].ToString();
                    VideoDataList.DataSource = cmd.ExecuteReader();
                    VideoDataList.DataBind();
                    conn.Close();

                }
            }
        }






        private void BindDataDocumentList()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();

                string query = "SELECT ID  FROM LEARNING_FILE WHERE (SUB_TOPIC_ID = :SUB_TOPIC_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("SUB_TOPIC_ID", OracleDbType.NVarchar2).Value = Session["CourseTopicParameter"].ToString();
                    FileDataList.DataSource = cmd.ExecuteReader();
                    FileDataList.DataBind();
                    conn.Close();

                }
            }
        }

        private void DocumentBinding()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();

                string query = "SELECT FILE_BINARY FROM LEARNING_FILE WHERE SUB_TOPIC_ID = :SUB_TOPIC_ID";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("SUB_TOPIC_ID", OracleDbType.NVarchar2).Value = Session["CourseTopicParameter"].ToString();
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);

                    if (dt.Rows.Count > 0)
                    {
                        //viewer.PdfData = (byte[])dt.Rows[0]["FILE_BINARY"];
                    }
                }
            }


        }




        protected void _SubTopicList_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            _SelectingSubTopic(e.Parameter.ToString());
        }


        private void _SelectingSubTopic(string TopicName)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LEARNING_SUB WHERE (TOPIC_NAME = :TOPIC_NAME) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("TOPIC_NAME", OracleDbType.NVarchar2).Value = TopicName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        string TopicNameID = dt.Rows[0]["ID"].ToString();

                        _SubTopicListSQL.SelectCommand = string.Format("SELECT * FROM LEARNING_SUB_TOPIC WHERE (TOPIC_ID = '{0}') ", TopicNameID);
                        _SubTopicList.DataSourceID = "_SubTopicListSQL";
                        _SubTopicList.DataBind();



                    }
                    else
                    {


                    }
                }
            }
        }

        private void _SelectingTopicList(string TopicName)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :COURSE_NAME) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_NAME", OracleDbType.NVarchar2).Value = TopicName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        string TopicNameID = dt.Rows[0]["ID"].ToString();

                        CourseListSQL.SelectCommand = string.Format("SELECT * FROM LEARNING_SUB WHERE (COURSE_ID = '{0}') ", TopicNameID);
                        _TopicList.DataSourceID = "CourseListSQL";
                        _TopicList.DataBind();



                    }
                    else
                    {


                    }
                }
            }
        }

        protected void _CourseTopicCallBack_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

            _ChekingFileFormat(e.Parameter.ToString());

        }

        private void _SelectingVideoCallback()
        {


        }


        private void _ChekingFileFormat(string FileFormat)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LEARNING_SUB_TOPIC WHERE (TOPIC_DESC = :TOPIC_DESC)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("TOPIC_DESC", OracleDbType.NVarchar2).Value = FileFormat;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        string FileExtensionFormatID = dt.Rows[0]["ID"].ToString();
                        Session["CourseTopicParameter"] = FileExtensionFormatID;
                        _SelectingFileFormat(FileExtensionFormatID);
                    }
                    else
                    {


                    }
                }
            }

        }

        private void _SelectingFileFormat(string id)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LEARNING_FILE WHERE (SUB_TOPIC_ID = :ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = id;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        string FileExtensionSelection = dt.Rows[0]["FILE_EXTENSION"].ToString();
                        if ((FileExtensionSelection == ".mp4") || (FileExtensionSelection == ".mp3"))
                        {
                            this.BindDataVideoList();
                        }
                        else
                        {
                            this.DocumentViewing();

                        }

                    }
                    else
                    {


                    }
                }
            }

        }

        protected void _StudentList_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["COURSE_ID"] = coursenameID;
        }

        protected void _StudentList_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "ISONLINE")
            {
                if (e.GetValue("ISONLINE").ToString() == "1")
                {

                    e.Cell.Text = "ONLINE";
                    //e.Cell.BackColor = System.Drawing.Color.OrangeRed;
                }
                else
                {
                    e.Cell.Text = "OFFLINE";
                    //e.Cell.BackColor = System.Drawing.Color.LightGray;
                }
            }
        }

        private void CommentDataBint()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();

                string query = "SELECT * FROM COURSE_COMMENT WHERE (COURSE_ID = :COURSE_ID) ORDER BY UPLOAD_DATE DESC";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = coursenameID;
                    CommentList.DataSource = cmd.ExecuteReader();
                    CommentList.DataBind();
                    conn.Close();

                }
            }
        }

        protected void commentCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                Helper.Status comment = new Helper.Status();
                if ((commentMemo.Text != null) && (commentMemo.Text != ""))
                    comment.InsertComment(coursenameID, Session["EMP_NO"].ToString(),"CTR-ADMIN", commentMemo.Text);
                commentMemo.Text = "";
                CommentDataBint();
            }
            catch (Exception ex) { }

        }

        protected void commentRefresh_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            CommentDataBint();
        }
    }
}
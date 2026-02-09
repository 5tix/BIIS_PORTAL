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
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;

namespace BIIS_PORTAL.ELearning
{
    public partial class CourseinformationUser : System.Web.UI.Page
    {
        private string coursenameID;
        private string CourseIDforQuestion;
        private bool Result;
        public string EmpID;
        public string EmpName;
        private bool CourseFinished;
        private int RadioText;
        public string CourseNametoReport;
        private bool EmailiSExists;
        public string count;
        private string Designation;
        public HttpPostedFileBase[] file { get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {


            try
            {
                if (_FeedBackModal.IsCallback)
                {



                }
                if (CourseFinished)
                {
                    _QuestionPopulatingFromDatabase();
                    _EmailPopulating();
                    _email.Text = Session["EMAIL"].ToString();
                    _suggestion.Text = Session["SUGGESTION"].ToString();

                }
                else
                {
                    _EmailPopulating();
                    _email.Text = Session["EMAIL"].ToString();
                }
            }
            catch (Exception ex) { }


        }

        protected void Page_Init(object sender, EventArgs e)
        {


            try
            {
                if ((Request["id"].ToString()) != null)
                {
                    Helper.IOLearninformation iOCourse = new Helper.IOLearninformation();
                    EmpID = Session["EMP_NO"].ToString();
                    EmpName = Session["FULLNAME"].ToString();
                    if (Session["EMP_DESIGNATION"] == null)
                    {
                        if (Session["EMP_PLANTILLA"] != null)
                            Designation = iOCourse._ifDesignationNotAvailable(Session["EMP_PLANTILLA"].ToString());
                    }
                    else
                    {
                        Designation = Session["EMP_DESIGNATION"].ToString();
                    }
                    //EmpID = "172263";
                    //EmpName = "BOLA , JULIUS JOHN C.";
                    //Designation = "COMPUTER OPERATOR III";


                    _WEBTITLE.Text = Request["id"].ToString();
                    _SelectingTopicList(Request["id"].ToString());
                    _GridSelecting(Request["id"].ToString());
                    _ValidateFinishedCourse();
                    CommentDataBint();
                    CourseNametoReport = Request["id"].ToString();
                    Helper.IOCourseInformation UpdateLoginTime = new Helper.IOCourseInformation();
                    UpdateLoginTime._DateCompare(EmpID, coursenameID);
                    Helper.Status changeStatus = new Helper.Status();
                    changeStatus._OnlineStatus(Session["EMP_NO"].ToString(), coursenameID);
                    var isEnded = UpdateLoginTime._ifCourseEnded(coursenameID, EmpID);
                    if (isEnded)
                        datendedPop.ShowOnPageLoad = true;
                }
            }
            catch (Exception ex)
            {


            }

        }
        private bool _ValidateFinishedCourse()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_FINISHED WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = EmpID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = coursenameID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        CourseFinished = true;
                        modalSubmit.Value = "2";
                        resultlbl.Text = "You Already Submitted a FeedBack on this Course";
                    }
                    else
                    {

                        CourseFinished = false;
                    }
                }
            }
            return CourseFinished;
        }



        private void DocumentViewing()
        {
            var id = Session["CourseTopicParameter"].ToString();
            string embed = "<object data=\"{0}{1}\" type=\"application/pdf\" width=\"780px\" height=\"650px\">";
            embed += "If you are unable to view file, you can download from <a href = \"{0}{1}&download=1\">here</a>";
            embed += " or download <a target = \"_blank\" href = \"http://get.adobe.com/reader/\">Adobe PDF Reader</a> to view the file.";
            embed += "</object>";
            ltEmbed.Text = string.Format(embed, ResolveUrl("HTTPHandler/FileCS.ashx?Id="), id);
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
                        CourseIDforQuestion = dt.Rows[0]["ID"].ToString();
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

            try
            {
                var Count = Convert.ToInt32(itemCount.Value.ToString());
                var IndexCount = Convert.ToInt32(itemCountIndex.Value.ToString());

                if (IndexCount != (Count - 1))
                {
                    modalSubmit.Value = "0";
                }
                _ChekingFileFormat(e.Parameter.ToString());
            }
            catch (Exception ex) { }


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
                }
                else
                {
                    e.Cell.Text = "OFFLINE";
                }
            }
        }

        protected void _QuestionCallBack_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {


            if (CourseFinished)
            {
            }
            else
            {
            }



        }


        private void _EmailPopulating()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM USER_EMAIL WHERE (EMP_ID=:EMP_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = EmpID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        Session["EMAIL"] = dt.Rows[0]["EMAIL"].ToString();
                    }
                    else
                    {


                    }
                }
            }



        }

        private void _QuestionPopulatingFromDatabase()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM USER_FEEDBACK WHERE (COURSE_ID = :COURSE_ID) AND (EMP_ID=:EMP_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = coursenameID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = EmpID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        Session["SUGGESTION"] = dt.Rows[0]["SUGGESTION"].ToString();



                    }
                    else
                    {


                    }
                }
            }


        }



        protected void _ModalCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }

        protected void ResultCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

            try
            {

                txtComplete.Text = "COMPLETE";
                if (_ValidateFinishedCourse())
                {
                    resultlbl.Text = "You Already Submitted a FeedBack on this Course";
                }
                else
                {
                    _UpdatingCourseEMP();
                    resultlbl.Text = "Congratulations! You have successfully completed this course!";
                    CourseFinished = true;
                }
            }
            catch (Exception ex) { ex.ToString(); }

        }

        private void _UpdatingCourseEMP()
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("UPDATE LEARNING_EMP_COURSE SET STATUS = :STATUS WHERE (COURSE_ID = :COURSE_ID) AND (EMP_ID = :EMP_ID) AND ISDELETED = 0 ");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "1";
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = coursenameID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }

            _ValidationCourseCompletion();
        }
        private void _ValidationCourseCompletion()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_FINISHED WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = EmpID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = coursenameID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                    }
                    else
                    {

                        _InsertingCourseCompleted();
                    }
                }
            }
        }


        private async Task _InsertingCourseCompleted()
        {

            var CourseID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_FINISHED (ID,EMP_ID,COURSE_ID ,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:EMP_ID,:COURSE_ID,:UPLOADER_NAME ,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = coursenameID;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
            _Feedback();
            await Task.Run(() => _SendingLocalEmailWithAttachment());
        }

        private void _SendingLocalEmailWithAttachment()
        {
            //Certificate report = new Certificate();
            CourseCertificate report = new CourseCertificate();
            report.Parameters["xrname"].Value = EmpName;
            report.Parameters["xrdesignation"].Value = Designation;
            report.Parameters["xrcoursename"].Value = CourseNametoReport;
            report.Parameters["xrdate"].Value = "This" + " " + (DateTime.Now.ToString("dddd, dd MMMM yyyy"));
            report.Parameters["xrcode"].Value = CertificateInsert();
            MemoryStream mem = new MemoryStream();
            report.ExportToPdf(mem);

            mem.Seek(0, System.IO.SeekOrigin.Begin);
            Attachment att = new Attachment(mem, "Certificate.pdf", "application/pdf");
            MailMessage mail = new MailMessage();

            // Specify other e-mail options.
            mail.Subject = "BI-ELEARNING CERTIFICATE";
            mail.Body = "Certificate of Completion";
            mail.Attachments.Add(att);
            mail.To.Add(new MailAddress(_email.Text, ""));

            // Send the e-mail message via the specified SMTP server.

            using (SmtpClient client = new SmtpClient("smtp.gmail.com", 587))
            {
                mail.From = new MailAddress("immigrationph.elearning@gmail.com", "BI-ELEARNING");
                client.Credentials = new System.Net.NetworkCredential("immigrationph.elearning@gmail.com", "efpfyhgqjumswsaf");
                client.EnableSsl = true;
                client.Send(mail);
            }

        }


        private string CertificateInsert()
        {

            //var CourseCode = "BI" + System.Guid.NewGuid().ToString().Substring(0, 7).ToUpper();
            Helper.IOCourseInformation iOCourseInformation = new Helper.IOCourseInformation();
            var certcode = iOCourseInformation._CertCode(EmpID, CourseNametoReport);
            var certnumber = iOCourseInformation._maxCertCode(CourseNametoReport);
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO USER_CERTIFICATE (ID,COURSE_NAME,EMP_NAME,CERT_DATE,CERTNUMBER,UPLOADER_ID,UPLOADER_NAME,UPLOAD_DATE) VALUES (:ID,:COURSE_NAME,:EMP_NAME,:CERT_DATE,:CERTNUMBER,:UPLOADER_ID,:UPLOADER_NAME,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = certcode;
                    cmd.Parameters.Add(":COURSE_NAME", OracleDbType.Varchar2).Value = CourseNametoReport;
                    //cmd.Parameters.Add(":EMP_NAME", OracleDbType.Varchar2).Value = Session["FULLNAME"].ToString();
                    cmd.Parameters.Add(":EMP_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":CERT_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":CERTNUMBER", OracleDbType.Varchar2).Value = certnumber;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
            return certcode;
        }


        private void _Feedback()
        {
            var CourseID = System.Guid.NewGuid();
            Session["FeedBackID"] = CourseID;
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO USER_FEEDBACK (ID,EMP_ID,COURSE_ID,R1,R2,R3,R4,R5,R6,R7,R8,SUGGESTION,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:EMP_ID,:COURSE_ID,:R1,:R2,:R3,:R4,:R5,:R6,:R7,:R8,:SUGGESTION,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = coursenameID;

                    cmd.Parameters.Add(":R1", OracleDbType.Varchar2).Value = r1.Value;
                    cmd.Parameters.Add(":R2", OracleDbType.Varchar2).Value = r2.Value;
                    cmd.Parameters.Add(":R3", OracleDbType.Varchar2).Value = r3.Value;
                    cmd.Parameters.Add(":R4", OracleDbType.Varchar2).Value = r4.Value;
                    cmd.Parameters.Add(":R5", OracleDbType.Varchar2).Value = r5.Value;
                    cmd.Parameters.Add(":R6", OracleDbType.Varchar2).Value = r6.Value;
                    cmd.Parameters.Add(":R7", OracleDbType.Varchar2).Value = r7.Value;
                    cmd.Parameters.Add(":R8", OracleDbType.Varchar2).Value = r8.Value;

                    cmd.Parameters.Add(":SUGGESTION", OracleDbType.Varchar2).Value = _suggestion.Text;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }

            _SaveEmailAddress();
            //_saveAnswerandQuestion();
        }
        private bool _ValididateEmail()
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM USER_EMAIL WHERE (EMP_ID = :EMP_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = EmpID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        EmailiSExists = true;
                    }
                    else
                    {
                        EmailiSExists = false;

                    }
                }
            }

            return EmailiSExists;
        }

        private void _SaveEmailAddress()
        {
            if (_ValididateEmail())
                return;


            var CourseID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO USER_EMAIL (ID,EMP_ID,EMAIL,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:EMP_ID,:EMAIL,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":EMAIL", OracleDbType.Varchar2).Value = _email.Text;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }

        }

        private void _saveAnswerandQuestion()
        {


        }

        protected void isEndedCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

        }

        protected void isOnlineStatus_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            try
            {
                Helper.Status changeStatus = new Helper.Status();
                changeStatus._OfflineStatus(Session["EMP_NO"].ToString(), coursenameID);
            }
            catch (Exception ex) { }

        }

        protected void commentCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                Helper.Status comment = new Helper.Status();
                if ((commentMemo.Text != null) && (commentMemo.Text != ""))
                    comment.InsertComment(coursenameID, Session["EMP_NO"].ToString(), Session["FULLNAME"].ToString(), commentMemo.Text);
                commentMemo.Text = "";
                CommentDataBint();
            } catch (Exception ex) { }
        }

        protected void commentRefresh_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try { CommentDataBint(); }catch(Exception ex) { }
        }
    }
}
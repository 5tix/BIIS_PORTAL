using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using DevExpress.Web;
using BIIS_PORTAL.ELearning.Helper;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using DevExpress.XtraReports.UI;

namespace BIIS_PORTAL.BI_ELearning
{
    public partial class _ELearning : System.Web.UI.Page
    {
        ILearnMangeLogs logs = new ILearnMangeLogs();
        public string EmpID;
        public string EmpName;
        int numberToString = 0;
        private string SPEAKERID;
        private string DateTO;
        private string DateFrom;
        private string Email;
        private string courseID;
        private string removeEmployeeID;
        private string batchCourseID;
        protected void Page_Load(object sender, EventArgs e)
        {
        }
        protected void Page_Init(object sender, EventArgs e)
        {
            try
            {
                EmpID = Session["EMP_NO"].ToString();
                EmpName = Session["FULLNAME"].ToString();
                //EmpID = "172263";
                //EmpName = "BOLA , JULIUS JOHN C.";

                _RefreshCourseApprovalGrid();
            }
            catch (Exception ex)
            {

            }
        }

        protected void tblsubmit_Click(object sender, EventArgs e)
        {


        }




        protected void btnCourseTopic_Click(object sender, EventArgs e)
        {


        }


        protected void ELearningCourse_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {


        }

        public void SelectingHTML(String fieldName)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (ID = :tbCourseID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("tbCourseID", OracleDbType.NVarchar2).Value = fieldName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        Session["CourseHTMLName"] = dt.Rows[0]["COURSE_NAME"].ToString();
                    }
                    else
                    {


                    }
                }
            }


        }

        protected void _ELearningCourseTopic_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["COURSE_ID"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            Session["CARDVIEW_SESSION"] = (sender as ASPxGridView).GetMasterRowKeyValue();
        }




        protected void btnTopicDesc_Click(object sender, EventArgs e)
        {


        }


        private void _RefreshingGrid()
        {

            if (IsPostBack || IsCallback)
            {
                _ELearning_Main.SelectCommand = string.Format("SELECT * FROM ELEARNING_MAIN ");
                ELearningCourse.DataSourceID = "_ELearning_Main";
                ELearningCourse.DataBind();
            }


        }

        private void _InsertingCourseTopicFile(string CourseTopicID)
        {

            var CourseTopicFile = System.Guid.NewGuid();
            if (Convert.ToInt32(Session["Counter"]) != 0)
            {
                int counterID = Convert.ToInt32(Session["Counter"].ToString());
                for (int loopcount = 1; loopcount <= counterID; loopcount++)
                {
                    //looping for the file
                    using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                    {
                        string sql = string.Format("INSERT INTO LEARNING_FILE (ID, SUB_TOPIC_ID, FILE_BINARY,FILE_EXTENSION,UPLOADER_NAME, UPLOAD_DATE,UPLOADER_ID) VALUES (:ID, :SUB_TOPIC_ID, :FILE_BINARY,:FILE_EXTENSION,:UPLOADER_NAME, :UPLOAD_DATE,:UPLOADER_ID)");

                        con.Open();
                        using (OracleCommand cmd = new OracleCommand(sql, con))
                        {
                            string SessionKey = "SessionKey" + loopcount.ToString();
                            string SessionFileEX = "SessionFileEX" + loopcount.ToString();
                            cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseTopicFile;
                            cmd.Parameters.Add(":SUB_TOPIC_ID", OracleDbType.Varchar2).Value = CourseTopicID;
                            cmd.Parameters.Add(":FILE_BINARY", OracleDbType.Blob).Value = Session[SessionKey];
                            cmd.Parameters.Add(":FILE_EXTENSION", OracleDbType.Varchar2).Value = Session[SessionFileEX];
                            cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                            cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                            cmd.ExecuteNonQuery();
                            con.Close();
                        }

                    }
                }
                Session.Remove("Counter");
                logs.LogLearnManageSub(Session["USER_ID"].ToString(), CourseTopicFile.ToString(), "INSERT", EmpName, EmpID);
            }
            else
            {
                //DO NOTHING
            }


        }

        protected void _ELearningTopicDesc_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["TOPIC_ID"] = (sender as ASPxGridView).GetMasterRowKeyValue();
        }

        protected void btnaddEmpToCourse_Click(object sender, EventArgs e)
        {

        }

        private void _ListBoxEmployeeList()
        {
            string[] empList = HiddenField.Value.ToString().Split(":".ToCharArray());
            if (HiddenField.Value == "")
            {
                EmployeeAddCourse.Value = "1";
            }
            else
            {
                for (int a = 0; a < empList.Length; a++)
                {
                    //_EmpList.Items.Add(empList[i].ToString());
                    _SelectingEmployeeList(empList[a]);
                }
                _EmployeeListCourseName.Text = "";
                _batchCode.Text = "";
                _RefreshingEmployeeGrid();
                logs.LogEmployeeAddToCourse(Session["USER_ID"].ToString(), courseID, "INSERT", empList.Length.ToString(), EmpName, EmpID);
            }

        }

        private void _InsertingEmployeeList(string courseID)
        {
            var EmployeeListID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LEARNING_EMP_COURSE (ID,EMP_ID,FULLNAME,COURSE_ID,STATUS,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE,ISDELETED) VALUES (:ID,:EMP_ID,:FULLNAME,:COURSE_ID,:STATUS,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE,:ISDELETED)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = EmployeeListID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = Session["EMPLOYEE_ID"].ToString();
                    cmd.Parameters.Add(":FULLNAME", OracleDbType.Varchar2).Value = Session["EMPLOYEE_NAME"].ToString();
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ISDELETED", OracleDbType.Varchar2).Value = "0";
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
            EmployeeAddCourse.Value = "2";
        }
        private void _InsertingEmployeeListToNominies(string courseID)
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_NOMINATION_APPROVAL (ID,COURSE_ID,EMP_ID,STATUS,BATCHNUMBER,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:COURSE_ID,:EMP_ID,:STATUS,:BATCHNUMBER,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = Session["EMPLOYEE_ID"].ToString(); ;
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":BATCHNUMBER", OracleDbType.Varchar2).Value = _batchCode.Text;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
            EmployeeAddCourse.Value = "2";

        }

        private void _SelectingEmployeeList(string fullname)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM EMP_INFO WHERE (FULLNAME = :FULLNAME) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("FULLNAME", OracleDbType.NVarchar2).Value = fullname;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        Session["EMPLOYEE_ID"] = dt.Rows[0]["EMP_NO"].ToString();
                        Session["EMPLOYEE_NAME"] = dt.Rows[0]["FULLNAME"].ToString();
                        _SelectingCourseNameID();
                    }
                }
            }
        }
        private void _RefreshingEmployeeGrid()
        {

            _EmployeeInfoSQL.SelectCommand = string.Format("");
            _ElearningGridEmployeeAdd.DataSourceID = "_EmployeeInfoSQL";
            _ElearningGridEmployeeAdd.DataBind();
        }

        protected void _EmployeeListCourseName_TextChanged(object sender, EventArgs e)
        {
            _SelectingEmployeeCourseID();


        }
        private void _SelectingCourseNameID()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = _EmployeeListCourseName.Text;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        courseID = dt.Rows[0]["ID"].ToString();
                        if (_batchCode.Text != "")
                        {
                            _InsertingEmployeeListToNominies(dt.Rows[0]["ID"].ToString());
                        }
                        else
                        {
                            EmployeeAddCourse.Value = "3";

                        }
                        //_InsertingEmployeeList(dt.Rows[0]["ID"].ToString());



                    }
                    else
                    {


                    }
                }
            }
        }

        private void _SelectingEmployeeCourseID()
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = _EmployeeListCourseName.Text;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        string coursenameID = dt.Rows[0]["ID"].ToString();
                        batchCourseID = dt.Rows[0]["ID"].ToString();
                        _EmployeeInfoSQL.SelectCommand = string.Format("SELECT EMP_INFO.USER_ID ,EMP_INFO.FULLNAME, EMP_INFO.EMP_NO , LK_PLANTILLA.PLANTILLA FROM EMP_INFO,LK_PLANTILLA WHERE EMP_INFO.PLANTILLA = LK_PLANTILLA.ID AND NOT EXISTS (SELECT * FROM LEARNING_EMP_COURSE WHERE LEARNING_EMP_COURSE.EMP_ID = EMP_INFO.EMP_NO AND LEARNING_EMP_COURSE.ISDELETED = 0 AND LEARNING_EMP_COURSE.COURSE_ID = '{0}' ) AND NOT EXISTS (SELECT * FROM COURSE_NOMINATION_APPROVAL WHERE COURSE_NOMINATION_APPROVAL.EMP_ID = EMP_INFO.EMP_NO AND COURSE_NOMINATION_APPROVAL.COURSE_ID = '{1}' ) AND EXISTS (SELECT PLANTILLA_ID FROM COURSE_DESIGNATION WHERE PLANTILLA_ID = EMP_INFO.PLANTILLA AND COURSE_ID = '{2}')", coursenameID, coursenameID, coursenameID);
                        _ElearningGridEmployeeAdd.DataSourceID = "_EmployeeInfoSQL";
                        _ElearningGridEmployeeAdd.DataBind();
                    }
                    else
                    {


                    }
                }
            }


        }

        protected void _EmployeeListSearchName_TextChanged(object sender, EventArgs e)
        {
            _SearchEmployeeByCourse();
        }

        private void _SearchEmployeeByCourse()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = _EmployeeListSearchName.Text;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        string coursenameID = dt.Rows[0]["ID"].ToString();
                        removeEmployeeID = dt.Rows[0]["ID"].ToString();
                        _EmployeeSearch.SelectCommand = string.Format("SELECT * FROM LEARNING_EMP_COURSE WHERE ISDELETED = 0 AND (COURSE_ID = '{0}')", coursenameID);
                        _ElearningGridEmployeeSearch.DataSourceID = "_EmployeeSearch";
                        _ElearningGridEmployeeSearch.DataBind();
                    }
                    else
                    {

                        //DO NOTHING HERE
                    }
                }
            }

        }

        protected void _CourseRequest_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            try
            {
                if (e.DataColumn.FieldName == "COURSE_ID")
                {
                    string fieldName = e.GetValue("COURSE_ID").ToString();
                    SelectingHTML(fieldName);
                    e.Cell.Text = Session["CourseHTMLName"].ToString();
                }

                if (e.DataColumn.FieldName == "STATUS")
                {
                    if (e.GetValue("STATUS").ToString() == "0")
                    {

                        e.Cell.Text = "PENDING";
                    }
                    else
                    {
                        e.Cell.Text = "APPROVED";
                    }
                }
            }
            catch (Exception ex) { }



        }

        protected void _CourseApprove_Click(object sender, EventArgs e)
        {


        }


        private void _UpdateCourseApporval(string CourseRequestID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "UPDATE COURSE_REQUEST SET STATUS = :STATUS WHERE (ID = :CourseRequestID)";
                using (var cmd = new OracleCommand(query, conn))
                {

                    cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "1";
                    cmd.Parameters.Add("CourseRequestID", OracleDbType.NVarchar2).Value = CourseRequestID;
                    cmd.ExecuteNonQuery();
                }

            }
            _SelectingCourseRequestID(CourseRequestID);
        }
        private void _SelectingCourseRequestID(string CourseRequestID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_REQUEST WHERE (ID = :CourseRequestID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseRequestID", OracleDbType.NVarchar2).Value = CourseRequestID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        Session["CourseRequestID"] = dt.Rows[0]["COURSE_ID"].ToString();
                        Session["CourseIDRequest"] = dt.Rows[0]["EMP_ID"].ToString();
                        Session["CourseNameRequest"] = dt.Rows[0]["UPLOADER_NAME"].ToString();
                        Session["CourseBatchNumber"] = dt.Rows[0]["BATCHNUMBER"].ToString();
                        Session["CourseEmpDesignation"] = dt.Rows[0]["DESIGNATION"].ToString();

                        _InsertingEmployeeListFromRequest();
                        _InsertingRequestApproval(CourseRequestID);
                    }
                    else
                    {

                    }
                }
            }

        }

        private void _InsertingEmployeeListFromRequest()
        {
            var EmployeeListID = System.Guid.NewGuid();
            IOLearnManage iOLearnManage = new IOLearnManage();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LEARNING_EMP_COURSE (ID,EMP_ID,COURSE_ID,FULLNAME,STATUS,BATCHNUMBER,TRAININGID,DESIGNATION,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE,ISDELETED,ISONLINE) VALUES (:ID,:EMP_ID,:COURSE_ID,:FULLNAME,:STATUS,:BATCHNUMBER,:TRAININGID,:DESIGNATION,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE,:ISDELETED,:ISONLINE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = EmployeeListID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = Session["CourseIDRequest"].ToString();
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = Session["CourseRequestID"].ToString();
                    cmd.Parameters.Add(":FULLNAME", OracleDbType.Varchar2).Value = Session["CourseNameRequest"].ToString();
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "0";


                    cmd.Parameters.Add(":BATCHNUMBER", OracleDbType.Varchar2).Value = Session["CourseBatchNumber"].ToString();
                    cmd.Parameters.Add(":TRAININGID", OracleDbType.Varchar2).Value = iOLearnManage._TrainingID(Session["CourseRequestID"].ToString());
                    cmd.Parameters.Add(":DESIGNATION", OracleDbType.Varchar2).Value = Session["CourseEmpDesignation"].ToString();


                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ISDELETED", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":ISONLINE", OracleDbType.Varchar2).Value = "0";
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }

            _CourseRequestHidden.Value = "2";
        }

        private void _InsertingRequestApproval(string CourseApprovalID)
        {

            var RequestApprovalID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_REQUEST_APPROVED (ID,COURSE_REQUEST,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:COURSE_REQUEST,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = RequestApprovalID;
                    cmd.Parameters.Add(":COURSE_REQUEST", OracleDbType.Varchar2).Value = CourseApprovalID;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = EmpName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }

        }



        private void _RefreshCourseApprovalGrid()
        {
            var status = 0;
            _CourseRequestSQL.SelectCommand = string.Format("SELECT * FROM COURSE_REQUEST WHERE (STATUS = '{0}')", status);
            _CourseRequest.DataSourceID = "_CourseRequestSQL";
            _CourseRequest.DataBind();


        }

        protected void _ELearningTopicDesc_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

            _ElearningFileChecking(e.OldValues["ID"].ToString());

            if (e.OldValues["TOPIC_DESC"].ToString() == e.NewValues["TOPIC_DESC"].ToString())
                return;
            logs.LogLearnManageSubTopic(Session["USER_ID"].ToString(), e.OldValues["ID"].ToString(), "UPDATE", EmpName, EmpID);

        }

        private void _ElearningFileChecking(string TopicID)
        {

            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();
                    string query = "SELECT * FROM LEARNING_FILE WHERE (SUB_TOPIC_ID = :SUB_TOPIC_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        cmd.Parameters.Add("SUB_TOPIC_ID", OracleDbType.NVarchar2).Value = TopicID;
                        OracleDataReader reader = cmd.ExecuteReader();
                        var dt = new DataTable();
                        dt.Load(reader);
                        if (dt.Rows.Count > 0)
                        {
                            _ElearningTopicDescUpdading(TopicID);
                        }
                        else
                        {
                            _InsertingCourseTopicFile(TopicID);
                        }
                    }
                }
            }
            catch (Exception ex) { }


        }



        private void _ElearningTopicDescUpdading(string TopicID)
        {
            try
            {

                if (Convert.ToInt32(Session["Counter"]) != 0)
                {
                    int counterID = Convert.ToInt32(Session["Counter"].ToString());
                    for (int loopcount = 1; loopcount <= counterID; loopcount++)
                    {
                        //looping for the file
                        using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                        {
                            string sql = string.Format("UPDATE LEARNING_FILE SET FILE_BINARY = :FILE_BINARY , FILE_EXTENSION = :FILE_EXTENSION WHERE (SUB_TOPIC_ID = :SUB_TOPIC_ID)");

                            con.Open();
                            using (OracleCommand cmd = new OracleCommand(sql, con))
                            {
                                string SessionKey = "SessionKey" + loopcount.ToString();
                                string SessionFileEX = "SessionFileEX" + loopcount.ToString();
                                cmd.Parameters.Add(":FILE_BINARY", OracleDbType.Blob).Value = Session[SessionKey]; ;
                                cmd.Parameters.Add(":FILE_EXTENSION", OracleDbType.Varchar2).Value = Session[SessionFileEX];
                                cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = TopicID;
                                cmd.ExecuteNonQuery();
                                con.Close();
                            }

                        }
                    }
                    Session.Remove("Counter");

                }
            }
            catch (Exception ex)
            { }
        }


        protected void _CardViewGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["CARDVIEW_ID"] = Session["CARDVIEW_SESSION"].ToString();
        }

        protected void ELearningCourse_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if ((e.OldValues["COURSE_DESC"].ToString() == e.NewValues["COURSE_DESC"].ToString()) && (e.OldValues["COURSE_NAME"].ToString() == e.NewValues["COURSE_NAME"].ToString()))
                return;
            logs.LogLearnManageMain(Session["USER_ID"].ToString(), e.OldValues["ID"].ToString(), "UPDATE", EmpName, EmpID);
        }
        protected void ELearningCourse_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            var editingRowVisibleIndex = ELearningCourse.EditingRowVisibleIndex;
            if (e.Column.FieldName == "SPEAKER")
            {
                //Value = SPEAKERID;

            }
        }

        protected void ELearningCourse_Init(object sender, EventArgs e)
        {

        }

        protected void ELearningCourse_StartRowEditing(object sender, DevExpress.Web.Data.ASPxStartRowEditingEventArgs e)
        {
            SPEAKERID = ELearningCourse.GetRowValuesByKeyValue(e.EditingKeyValue, "ID").ToString();
        }

        protected void ELearningCourse_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e)
        {

        }

        protected void ELearningCourse_InitNewRow(object sender, DevExpress.Web.Data.ASPxDataInitNewRowEventArgs e)
        {
        }

        protected void _CourseRequest_Init(object sender, EventArgs e)
        {
            _RefreshCourseApprovalGrid();
        }

        protected void _EmployeeListCallBackPanel_Callback(object sender, CallbackEventArgsBase e)
        {
            _ListBoxEmployeeList();

        }

        protected void _CourseRequestCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            string[] ApprovalList = HiddenFiledCourseApprove.Value.ToString().Split(",".ToCharArray());
            if (HiddenFiledCourseApprove.Value == "")
            {
                _CourseRequestHidden.Value = "1";
            }
            else
            {
                for (int a = 0; a < ApprovalList.Length; a++)
                {
                    _UpdateCourseApporval(ApprovalList[a].ToString());

                }
            }
        }

        protected void _GridCardRequisite_BeforePerformDataSelect(object sender, EventArgs e)
        {
            IOLearnManage learnManage = new IOLearnManage();
            Session["COURSE_CARD"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            Session["COURSE_CARD_REQUISITE_ID"] = learnManage.GridCardRequisite(Session["COURSE_CARD"].ToString());
        }

        public void SendMailCallBack_Callback(object sender, CallbackEventArgsBase e)
        {
            MassEmail massEmail = new MassEmail();
            IOLearnManage learnManage = new IOLearnManage();
            string[] MasssesEmail = SendMail.Value.ToString().Split(",".ToCharArray());
            MailInfo();
            if (SendMail.Value == "")
            {

            }
            else
            {
                for (int a = 0; a < MasssesEmail.Length; a++)
                {
                    var email = learnManage.UserEmail(MasssesEmail[a]);
                    Task.Run(() => massEmail.SendMassEmail(email, _EmployeeListSearchName.Text, Session["MailCourseDate"].ToString(), Session["MailSpeaker"].ToString(), Session["MailInfo"].ToString()));
                }
                SendMailValid.Value = "1";
            }
            RefreshGridEmp();
            _EmployeeListSearchName.Text = "";
        }
        private void RefreshGridEmp()
        {
            _EmployeeSearch.SelectCommand = string.Format("");
            _ElearningGridEmployeeSearch.DataSourceID = "_EmployeeSearch";
            _ElearningGridEmployeeSearch.DataBind();
        }

        private void MailInfo()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_INFORMATION.SPEAKER ,COURSE_INFORMATION.INFO  FROM ELEARNING_MAIN , COURSE_INFORMATION WHERE (ELEARNING_MAIN.COURSE_NAME = :CourseCode) AND ELEARNING_MAIN.ID = COURSE_INFORMATION.COURSE_ID ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseCode", OracleDbType.NVarchar2).Value = _EmployeeListSearchName.Text;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        Session["MailCourseDate"] = DateTime.Now;
                        Session["MailSpeaker"] = dt.Rows[0]["SPEAKER"].ToString();
                        Session["MailInfo"] = dt.Rows[0]["INFO"].ToString();
                    }
                    else
                    {
                    }
                }
            }
        }
        protected void _ElearningGridEmployeeSearch_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {

            if (e.DataColumn.FieldName == "STATUS")
            {
                if (e.GetValue("STATUS").ToString() == "0")
                {

                    e.Cell.Text = "ONGOING";
                }
                else
                {
                    e.Cell.Text = "FINISHED";
                }

            }

        }

        protected void _ELearningCourseTopic_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if ((e.OldValues["TOPIC_DESC"].ToString() == e.NewValues["TOPIC_DESC"].ToString()) && (e.OldValues["TOPIC_NAME"].ToString() == e.NewValues["TOPIC_NAME"].ToString()))
                return;
            logs.LogLearnManageSub(Session["USER_ID"].ToString(), e.OldValues["ID"].ToString(), "UPDATE", EmpName, EmpID);
        }

        protected void _RemoveEmployee_Callback(object sender, CallbackEventArgsBase e)
        {

            IOLearnManage learnManage = new IOLearnManage();
            string[] removeemp = okay.Value.ToString().Split(",".ToCharArray());
            for (int a = 0; a < removeemp.Length; a++)
            {
                var empID = removeemp[a].ToString();
                learnManage.RemoveEmployee(removeEmployeeID, empID);
            }
            okay.Value = "3";
            RefreshGridEmp();
            _EmployeeListSearchName.Text = "";

        }

        protected void _batchCode_Callback(object sender, CallbackEventArgsBase e)
        {
            var batchID = batchCourseID;
            //var dateshit = DateTime.Now.ToString("DD/MM/YYYY hh:MI:SS");
            //_batchsql.SelectCommand = string.Format("SELECT * FROM COURSE_BATCH WHERE (COURSEID = '{0}')ORDER BY BATCHNUMBER ASC",batchID);
            //_batchCode.DataSourceID = "_batchsql";

            Session["BATCH_COURSE_ID"] = batchID;
            Session["BATCH_COURSE_DATE"] = DateTime.Now;
            _batchCode.DataBind();
        }
    }
}
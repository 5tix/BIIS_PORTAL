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
using System.Drawing;

namespace BIIS_PORTAL.ELearning.Helper
{
    public class IOLearnManage
    {
        private string email;
        private string tempNumber;
        private string CardRequisite;
        public string UserEmail(string empID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT EMAIL FROM USER_EMAIL WHERE (EMP_ID = :EMP_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        email = dt.Rows[0]["Email"].ToString();

                    }
                    else
                    {
                        email = "";
                    }
                }
            }
            return email;
        }

        public string GridCardRequisite(string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_REQUISITE FROM ELEARNING_MAIN WHERE (ID = :CourseCode) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseCode", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        CardRequisite = dt.Rows[0]["COURSE_REQUISITE"].ToString();
                    }
                    else
                    {


                    }
                }
            }
            return CardRequisite;
        }

        public void RemoveEmployee(string coursenameID, string EmpID)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("UPDATE LEARNING_EMP_COURSE SET ISDELETED = :ISDELETED WHERE (COURSE_ID = :COURSE_ID) AND (EMP_ID = :EMP_ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ISDELETED", OracleDbType.Varchar2).Value = "1";
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = coursenameID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = EmpID;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
        }
        public string _CourseIDtoName(string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_NAME FROM ELEARNING_MAIN WHERE (ID = :COURSE_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["COURSE_NAME"].ToString();
                    }
                }
            }
            return "";
        }
        public string _TrainingID(string courseID)
        {
            var course = _CourseIDtoName(courseID).Substring(0, 3);
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COUNT(*) FROM LEARNING_EMP_COURSE WHERE (COURSE_ID = :COURSE_ID) AND ISDELETED = 0";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var maxcert = dt.Rows[0]["COUNT(*)"].ToString();
                        if (maxcert == "0")
                        {
                            int number = 1;
                            tempNumber = $"{number:00}";
                        }
                        else
                        {
                            int number = Convert.ToInt32(maxcert) + 1;
                            tempNumber = $"{number:00}";

                        }
                    }
                    var a = DateTime.Now.Year.ToString().Substring(0, 2);
                    return $"1503-{course.ToUpper() + a}-01-CC{tempNumber}";
                }
            }
        }

        public void _UpdateCourseApporval(string CourseRequestID, string empID, string empName, string Status)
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
            if (Status == "APPROVE")
                _SelectingCourseRequestID(CourseRequestID, empID, empName);
            else
                _InsetingRequestDecline(CourseRequestID, empName, empID);


        }
        private void _SelectingCourseRequestID(string CourseRequestID, string empID, string empName)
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
                        _InsertingEmployeeListFromRequest(dt.Rows[0]["COURSE_ID"].ToString(), dt.Rows[0]["EMP_ID"].ToString(), dt.Rows[0]["UPLOADER_NAME"].ToString(), dt.Rows[0]["BATCHNUMBER"].ToString(), dt.Rows[0]["DESIGNATION"].ToString(), empID, empName);
                    }
                }
            }

        }
        private void _InsertingEmployeeListFromRequest(string courseID, string empID, string empName, string batchnumber, string designation, string eempID, string eempName)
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
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":FULLNAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "0";


                    cmd.Parameters.Add(":BATCHNUMBER", OracleDbType.Varchar2).Value = batchnumber;
                    cmd.Parameters.Add(":TRAININGID", OracleDbType.Varchar2).Value = _TrainingID(courseID);
                    cmd.Parameters.Add(":DESIGNATION", OracleDbType.Varchar2).Value = designation;


                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = eempName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = eempID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ISDELETED", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":ISONLINE", OracleDbType.Varchar2).Value = "0";
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
            _InsertingRequestApproval(courseID, eempName, eempID);
        }
        private void _InsertingRequestApproval(string CourseApprovalID, string empName, string empID)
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
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }

        }
        private void _InsetingRequestDecline(string CourseID, string empName, string empID)
        {
            var RequestApprovalID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_REQUEST_DECLINED (ID,COURSE_REQUEST,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:COURSE_REQUEST,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = RequestApprovalID;
                    cmd.Parameters.Add(":COURSE_REQUEST", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
            _UpdateStatusDeclinedRequest(CourseID);
        }

        private void _UpdateStatusDeclinedRequest(string CourseRequestID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "UPDATE COURSE_REQUEST SET ISDECLINED = :ISDECLINED WHERE (ID = :CourseRequestID)";
                using (var cmd = new OracleCommand(query, conn))
                {

                    cmd.Parameters.Add("ISDECLINED", OracleDbType.NVarchar2).Value = "1";
                    cmd.Parameters.Add("CourseRequestID", OracleDbType.NVarchar2).Value = CourseRequestID;
                    cmd.ExecuteNonQuery();
                }
            }


        }


        public void _InsertingEmployeeListToNominies(string courseID, string empListID, string batchnumber, string empName, string empID)
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_NOMINATION_APPROVAL (ID,COURSE_ID,EMP_ID,STATUS,BATCHNUMBER,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:COURSE_ID,:EMP_ID,:STATUS,:BATCHNUMBER,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empListID;
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":BATCHNUMBER", OracleDbType.Varchar2).Value = batchnumber;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }

        public void RemoveUpdateNominees(string ID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "UPDATE COURSE_NOMINATION_APPROVAL SET STATUS = :STATUS WHERE (ID = :CourseRequestID)";
                using (var cmd = new OracleCommand(query, conn))
                {

                    cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "1";
                    cmd.Parameters.Add("CourseRequestID", OracleDbType.NVarchar2).Value = ID;
                    cmd.ExecuteNonQuery();
                }
            }

        }
        public Tuple<string, string, string, string, string, string> _PopupPopulating(string courseID, string empID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ELEARNING_MAIN.COURSE_NAME ,ELEARNING_MAIN.COURSE_DESC , COURSE_INFORMATION.SPEAKER , COURSE_INFORMATION.INFO, COURSE_BATCH.COURSE_DATE ,COURSE_BATCH.COURSE_DATE_TO FROM ELEARNING_MAIN,COURSE_INFORMATION,LEARNING_EMP_COURSE,COURSE_BATCH WHERE (ELEARNING_MAIN.ID = :COURSE_ID) AND COURSE_INFORMATION.COURSE_ID = ELEARNING_MAIN.ID AND (LEARNING_EMP_COURSE.EMP_ID =:EMP_ID) AND (LEARNING_EMP_COURSE.COURSE_ID = :COURSE_ID) AND COURSE_BATCH.COURSEID = LEARNING_EMP_COURSE.COURSE_ID AND COURSE_BATCH.BATCHNUMBER = LEARNING_EMP_COURSE.BATCHNUMBER";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {


                        return new Tuple<string, string, string, string, string, string>(dt.Rows[0]["COURSE_NAME"].ToString(), dt.Rows[0]["COURSE_DESC"].ToString(), dt.Rows[0]["SPEAKER"].ToString(), dt.Rows[0]["INFO"].ToString(), dt.Rows[0]["COURSE_DATE"].ToString(), dt.Rows[0]["COURSE_DATE_TO"].ToString());
                    }

                }
            }
            return new Tuple<string, string, string, string, string, string>("", "", "", "", "", "");
        }

        public bool NoneDesignation(string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_DESIGNATION WHERE (COURSE_ID = : courseID) AND PLANTILLA = 'NONE'";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseID", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return true;
                    }
                }
            }
            return false;
        }
        public string Plantilla(string plantilla) {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LK_PLANTILLA WHERE (ID = :PLANTILLA)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("PLANTILLA", OracleDbType.NVarchar2).Value = plantilla;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["ID"].ToString();
                    }
                }
            }
            return " ";
        }
        public string Designation(string designation) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LK_PLANTILLA WHERE (ID = :PLANTILLA)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("PLANTILLA", OracleDbType.NVarchar2).Value = designation;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["PLANTILLA"].ToString();
                    }
                }
            }
            return " ";

        }


    }
}
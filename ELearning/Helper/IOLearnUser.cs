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

namespace BIIS_PORTAL.ELearning.Helper
{

    public class IOLearnUser
    {
        public string tempNumber;
        public void InsertCourseInformation(string courseID, string empid, string empname,string designation)
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LEARNING_EMP_COURSE (ID,EMP_ID,COURSE_ID,FULLNAME,STATUS,BATCHNUMBER,TRAININGID,DESIGNATION,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE,ISDELETED,ISONLINE) VALUES (:ID,:EMP_ID,:COURSE_ID,:FULLNAME,:STATUS,:BATCHNUMBER,:TRAININGID,:DESIGNATION,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE,:ISDELETED,:ISONLINE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empid;
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":FULLNAME", OracleDbType.Varchar2).Value = empname;

                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":BATCHNUMBER", OracleDbType.Varchar2).Value = _validBatchnumber(courseID,empid);
                    cmd.Parameters.Add(":TRAININGID", OracleDbType.Varchar2).Value = _TrainingID(courseID); 
                    cmd.Parameters.Add(":DESIGNATION", OracleDbType.Varchar2).Value = designation;
                    
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empname;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empid;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ISDELETED", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":ISONLINE", OracleDbType.Varchar2).Value = "0";

                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
            UpdateCourseApproval(empid, courseID);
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



        public bool InteractivityCheck(string courseID) {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_INFORMATION WHERE (COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        if ((dt.Rows[0]["INTERACTIVITY"].ToString() == "INTERACTIVE") || (dt.Rows[0]["INTERACTIVITY"].ToString() == "1"))  {
                            return true;
                        }
                    }
                }
            }
            return false;
        }

        public string _validBatchnumber(string ID, string empID) {
            var batchnumber = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT BATCHNUMBER FROM COURSE_NOMINATION_APPROVAL WHERE (COURSE_ID = :COURSE_ID) AND (EMP_ID = :EMP_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = ID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        batchnumber = dt.Rows[0]["BATCHNUMBER"].ToString();
                    }
                    else
                    {
                    }
                }
            }
            return batchnumber;
        }

        public void UpdateCourseApproval(string empID, string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "UPDATE COURSE_NOMINATION_APPROVAL SET STATUS = :STATUS WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {

                    cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "1";
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.ExecuteNonQuery();
                }

            }

        }
        public void InsertDeclineInfo(string empID,string empName, string courseID , string reason)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_NOMINATION_DECLINE (ID,COURSEID,EMP_ID,REASON,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:COURSEID,:EMP_ID,:REASON,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSEID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":REASON", OracleDbType.Varchar2).Value = reason;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
        }
        public void InsertDeclineInfoAttchment(string empID, string empName, string courseID, string reason, object file, object filename)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_NOMINATION_DECLINE (ID,COURSEID,EMP_ID,REASON,FILEATTACHMENT,FILLEEX,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:COURSEID,:EMP_ID,:REASON,:FILEATTACHMENT,:FILLEEX,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSEID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":REASON", OracleDbType.Varchar2).Value = reason;
                    cmd.Parameters.Add(":FILEATTACHMENT", OracleDbType.Blob).Value = file;
                    cmd.Parameters.Add(":FILLEEX", OracleDbType.Varchar2).Value = filename.ToString();
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
        }

        public Tuple<string, string,string ,string> _PopupPopulating(string courseID,string batchnumber) {
            var a = "";
            var b = "";
            var c = "";
            var d = ""; 
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ELEARNING_MAIN.COURSE_NAME , COURSE_BATCH.COURSE_DATE , COURSE_INFORMATION.SPEAKER , COURSE_INFORMATION.VENUE FROM ELEARNING_MAIN ,COURSE_BATCH, COURSE_INFORMATION WHERE (ELEARNING_MAIN.ID = :COURSE_ID) AND (COURSE_BATCH.COURSEID = :COURSE_ID) AND (COURSE_BATCH.BATCHNUMBER = :BATCHNUMBER) AND (COURSE_INFORMATION.COURSE_ID = :COURSE_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("BATCHNUMBER", OracleDbType.NVarchar2).Value = batchnumber;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                         a = dt.Rows[0]["COURSE_NAME"].ToString();
                         b = dt.Rows[0]["COURSE_DATE"].ToString();
                         c = dt.Rows[0]["SPEAKER"].ToString();
                         d = dt.Rows[0]["VENUE"].ToString();

                    }

                }
            }
            return new Tuple< string, string, string,string >(a,b,c,d);
        }
        public Tuple<string ,string > _Variables(string apporvalID,string empID) {
            var courseid = "";
            var batchnunmber = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT BATCHNUMBER,COURSE_ID FROM COURSE_NOMINATION_APPROVAL WHERE (COURSE_ID = :COURSE_ID) AND (EMP_ID = :EMP_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = apporvalID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        courseid = dt.Rows[0]["COURSE_ID"].ToString();
                        batchnunmber =  dt.Rows[0]["BATCHNUMBER"].ToString();
                    }

                }
            }
            return new Tuple<string, string>(courseid, batchnunmber);
        }

        public void _updateCancel(string ID, string empID) {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "UPDATE COURSE_REQUEST SET ISCANCELED = :ISCANCELED , STATUS =:STATUS WHERE (ID = :ID) AND (EMP_ID = :EMP_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "1";
                    cmd.Parameters.Add("ISCANCELED", OracleDbType.NVarchar2).Value = "1";
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.ExecuteNonQuery();
                }
            }
        }
        public string _plantilla(string empID) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT EMP_INFO.PLANTILLA , LK_PLANTILLA.PLANTILLA FROM EMP_INFO ,LK_PLANTILlA WHERE (EMP_INFO.EMP_NO = :EMP_ID) AND LK_PLANTILLA.ID = EMP_INFO.PLANTILLA";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["PLANTILLA1"].ToString();
                    }

                }
            }
            return "";
        }

        public string _presentDiv(string empID) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT EMP_INFO.PRESENT_DIV_CLUSTER , DIVISION_CLUSTER.CLUSTER_NAME FROM EMP_INFO ,DIVISION_CLUSTER WHERE (EMP_INFO.EMP_NO = :EMP_ID) AND DIVISION_CLUSTER.ID = EMP_INFO.PRESENT_DIV_CLUSTER";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["CLUSTER_NAME"].ToString();
                    }

                }
            }

            return "";
        }
        public string _presentNature(string empID) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT EMP_INFO.NATURE_APPOINT , LK_NATURE_APPOINT.NATURE_APPOINT FROM EMP_INFO ,LK_NATURE_APPOINT WHERE (EMP_INFO.EMP_NO = :EMP_ID) AND LK_NATURE_APPOINT.ID = EMP_INFO.NATURE_APPOINT";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["NATURE_APPOINT1"].ToString();
                    }

                }
            }
            return "";
        }

    }
}
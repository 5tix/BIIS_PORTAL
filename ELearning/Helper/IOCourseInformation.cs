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


namespace BIIS_PORTAL.ELearning.Helper
{
    public class IOCourseInformation
    {
        private string tempNumber;
        private string _Counting(string count)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COUNT(*) FROM LEARNING_SUB_TOPIC WHERE (TOPIC_ID = :TOPIC_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("TOPIC_ID", OracleDbType.NVarchar2).Value = count;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        count = dt.Rows[0]["COUNT(*)"].ToString();
                    }
                    else
                    {
                    }
                }
            }

            return count;
        }

        public bool _ifCourseEnded(string courseID, string empID)
        {
            var isTrue = false;

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_DATE_TO FROM COURSE_BATCH , LEARNING_EMP_COURSE WHERE (COURSE_BATCH.COURSEID = :COURSEID ) AND COURSE_BATCH.BATCHNUMBER = LEARNING_EMP_COURSE.BATCHNUMBER AND (LEARNING_EMP_COURSE.EMP_ID = :EMP_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSEID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var course_date =  dt.Rows[0]["COURSE_DATE_TO"].ToString();
                        DateTime DateFrom = Convert.ToDateTime(course_date);
                        if (DateFrom < DateTime.Now) {
                            isTrue = true;
                            return true;
                        }
                        else{
                            isTrue = false;
                            return isTrue;
                        }

                    }
                    else
                    {
                    }
                }
            }
            return isTrue;
        }
        public void _UpdateLoginTime(string empID, string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "UPDATE LEARNING_EMP_COURSE SET LOGINTIME = :LOGINTIME WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {

                    cmd.Parameters.Add("LOGINTIME", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.ExecuteNonQuery();
                }

            }

        }
        public void _DateCompare(string empID, string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LEARNING_EMP_COURSE WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        var datecompare = dt.Rows[0]["LOGINTIME"].ToString();
                        if (datecompare == "")
                            _UpdateLoginTime(empID, courseID);

                    }
                    else { }

                }
            }


        }

        public string _CertCode(string empID, string courseName)
        {
            var course = courseName.Substring(0, 3);
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT MAX(CERTNUMBER) FROM USER_CERTIFICATE WHERE (COURSE_NAME = :COURSE_NAME)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_NAME", OracleDbType.NVarchar2).Value = courseName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var maxcert = dt.Rows[0]["MAX(CERTNUMBER)"].ToString();
                        if (maxcert == "")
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
                }
            }
            var cert = $"1503-CTR-{course.ToUpper() + DateTime.Now.Year}-01-{empID}-CC{tempNumber}";
            return cert;
        }

        public string _maxCertCode(string courseName)
        {
            var tempcode = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT MAX(CERTNUMBER) FROM USER_CERTIFICATE WHERE (COURSE_NAME = :COURSE_NAME)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_NAME", OracleDbType.NVarchar2).Value = courseName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var maxcert = dt.Rows[0]["MAX(CERTNUMBER)"].ToString();
                        if (maxcert == "")
                        {
                            int number = 1;
                            tempcode = $"{number:00}";
                        }
                        else
                        {
                            int number = Convert.ToInt32(maxcert) + 1;
                            tempcode = $"{number:00}";

                        }
                    }
                }
            }

            return tempcode;
        }
    }
}
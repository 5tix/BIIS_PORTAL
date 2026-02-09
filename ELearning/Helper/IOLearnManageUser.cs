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

namespace BIIS_PORTAL.ELearning
{

    public class IOLearnManageUser
    {
        public string _CourseCodeID(string courseName)
        {
            var coursename = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :COURSE_NAME)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_NAME", OracleDbType.NVarchar2).Value = courseName;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        coursename = dt.Rows[0]["ID"].ToString();


                    }
                    else
                    {
                        coursename = "";
                    }
                }
            }


            return coursename;
        }

        public string _CourseDate(string courseID, string batchnumber)
        {
            var coursename = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_BATCH WHERE (COURSEID = :COURSE_ID) AND (BATCHNUMBER = : BATCHNUMBER)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("BATCHNUMBER", OracleDbType.NVarchar2).Value = batchnumber;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        coursename = dt.Rows[0]["COURSE_DATE"].ToString();

                    }
                    else
                    {
                        coursename = "";
                    }
                }
            }
            return coursename;
        }

        public string _CourseDateTO(string courseID, string batchnumber)
        {
            var coursename = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_BATCH WHERE (COURSEID = :COURSE_ID) AND (BATCHNUMBER = : BATCHNUMBER)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("BATCHNUMBER", OracleDbType.NVarchar2).Value = batchnumber;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        coursename = dt.Rows[0]["COURSE_DATE_TO"].ToString();

                    }
                    else
                    {
                        coursename = "";
                    }
                }
            }
            return coursename;
        }

        public string _CourseID(string courseName)
        {
            var coursename = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :COURSE_NAME)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_NAME", OracleDbType.NVarchar2).Value = courseName;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        coursename = dt.Rows[0]["ID"].ToString();


                    }
                    else
                    {
                        coursename = "";
                    }
                }
            }
            return coursename;
        }

        public bool _ValidFeedback(string empID, string courseID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM USER_FEEDBACK WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;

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

        public Tuple<string, string, string, string, string, string, string,Tuple<string,string>> _UserFeedBack(string empID, string courseID) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM USER_FEEDBACK WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        return new Tuple<string, string, string, string, string, string, string,Tuple<string,string>>(dt.Rows[0]["R1"].ToString(), dt.Rows[0]["R2"].ToString(), dt.Rows[0]["R3"].ToString(), dt.Rows[0]["R4"].ToString(), dt.Rows[0]["R5"].ToString(), dt.Rows[0]["R6"].ToString(), dt.Rows[0]["R7"].ToString(), new Tuple<string,string>(dt.Rows[0]["R8"].ToString(), dt.Rows[0]["SUGGESTION"].ToString()));

                    }
                }
            }
            return new Tuple<string, string, string, string, string, string, string,Tuple<string,string>>("", "", "", "", "", "", "",new Tuple<string, string>("",""));
        }

        public string _ValuetoPerformance(string value) {

            switch (value) {
                case "1":
                    return "Strongly Disagree";
                    break;
                case "2":
                    return "Disagree";
                    break;
                    
                case "3":
                    return "Neutral";
                    break;
                case "4":
                    return "Agree";
                    break;
                case "5":
                    return "Strongly Agree";
                    break;
                default:
                    break;
            }
            return "";
        }
        public string _Indivual(string value) {

            switch (value)
            {
                case "1":
                    return "Too Short";
                    break;
                case "2":
                    return "Appropriate For the Topic";
                    break;

                case "3":
                    return "Too Long";
                    break;
                default:
                    break;
            }
            return "";
        }


    }
}
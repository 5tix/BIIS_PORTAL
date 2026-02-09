using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ELearning.Helper
{
    public class IOCourseManage
    {
        private string batchNumber;
        public string _batchnumber(string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT MAX(BATCHNUMBER) FROM COURSE_BATCH WHERE (COURSEID = :COURSEID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSEID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        if ((dt.Rows[0]["MAX(BATCHNUMBER)"].ToString() == null) || (dt.Rows[0]["MAX(BATCHNUMBER)"].ToString() == ""))
                        {
                            batchNumber = "00";

                        }
                        else
                        {

                            batchNumber = dt.Rows[0]["MAX(BATCHNUMBER)"].ToString();
                        }
                    }
                    else
                    {
                        batchNumber = "00";
                    }
                }

            }

            return batchNumber;
        }
        public string _CourseID(string coursename)
        {
            var courseID = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ID FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = coursename;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        courseID = dt.Rows[0]["ID"].ToString();
                    }
                }
            }
            return courseID;
        }
        public string _NatureID(string naturename)
        {
            var courseID = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ID FROM LK_NATURE_APPOINT WHERE (NATURE_APPOINT = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = naturename;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        courseID = dt.Rows[0]["ID"].ToString();
                    }
                }
            }
            return courseID;
        }

        public string _PresentID(string presentname)
        {
            var courseID = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ID FROM DIVISION_CLUSTER WHERE (CLUSTER_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = presentname;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        courseID = dt.Rows[0]["ID"].ToString();
                    }
                }
            }
            return courseID;
        }

    }
}
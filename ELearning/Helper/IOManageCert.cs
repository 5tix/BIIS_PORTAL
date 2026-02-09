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

namespace BIIS_PORTAL.ELearning.Helper
{
    public class IOManageCert
    {
        private string CourseID;
        private string CourseNAME;
        private bool isExisting;
        private string assignatoryID;

        public string _CourseNameToID(string coursename)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :COURSE_NAME) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_NAME", OracleDbType.NVarchar2).Value = coursename;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        CourseNAME = dt.Rows[0]["ID"].ToString();
                    }
                    else
                    {

                    }
                }

            }
            return CourseNAME;
        }
        public bool _CheckCertificate(string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_CERTIFICATE WHERE (COURSEID = :COURSEID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSEID", OracleDbType.NVarchar2).Value = courseID;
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

        public string AssinatoryID(string courseID) {
               using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_CERTIFICATE WHERE (COURSEID = :COURSEID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSEID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        assignatoryID = dt.Rows[0]["ASSIGNATORY"].ToString();
                    }
                }
            }

            return assignatoryID;
        }
    }
}
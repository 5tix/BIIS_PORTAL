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
    public class Status
    {
        public void _OfflineStatus(string empID ,string courseID) {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("UPDATE LEARNING_EMP_COURSE SET ISONLINE = :ISONLINE WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ISONLINE", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
        public void _OnlineStatus(string empID , string courseID)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("UPDATE LEARNING_EMP_COURSE SET ISONLINE = :ISONLINE WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ISONLINE", OracleDbType.Varchar2).Value = "1";
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }

        public bool Istillonline() {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ISONLINE FROM LEARNING_EMP_COURSE WHERE ISONLINE = 1";
                using (var cmd = new OracleCommand(query, conn))
                {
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
        public void InsertComment(string courseID ,string empId ,string empName ,string comment) {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_COMMENT (ID,COURSE_ID,EMP_ID,COURSE_COMMENT,UPLOADER_ID,UPLOADER_NAME,UPLOAD_DATE,UPLOAD_TIME) VALUES (:ID,:COURSE_ID,:EMP_ID,:COURSE_COMMENT,:UPLOADER_ID,:UPLOADER_NAME,:UPLOAD_DATE,:UPLOAD_TIME)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empId;
                    cmd.Parameters.Add(":COURSE_COMMENT", OracleDbType.Varchar2).Value = comment;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empId;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":UPLOAD_TIME", OracleDbType.NVarchar2).Value = DateTime.Now.ToString("hh:mm tt");
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
    }
}
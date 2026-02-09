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
    public class ctr_elearnmanage
    {
        public bool _ValidateCourseName(string coursename)
        {
            var isvalid = false;
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_NAME FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = coursename;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        isvalid = true;
                    }
                }

            }
            return isvalid;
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
        public string _ModuleID(string coursename)
        {
            var courseID = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ID FROM LEARNING_SUB WHERE (TOPIC_NAME = :TOPIC_NAME) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("TOPIC_NAME", OracleDbType.NVarchar2).Value = coursename;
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

        public void _FileInserting(string topicID, object file, object fileEx, string empname, string empid) {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LEARNING_FILE (ID, SUB_TOPIC_ID, FILE_BINARY,FILE_EXTENSION,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID, :SUB_TOPIC_ID, :FILE_BINARY,:FILE_EXTENSION,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {

                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":SUB_TOPIC_ID", OracleDbType.Varchar2).Value = topicID;
                    cmd.Parameters.Add(":FILE_BINARY", OracleDbType.Blob).Value = file;
                    cmd.Parameters.Add(":FILE_EXTENSION", OracleDbType.Varchar2).Value = fileEx;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empname;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empid;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }

        public void _LearnFileInserting(string topicID, object file, object fileEx, string empname, string empid)
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO ELEARNING_FILE (ID, COURSE_ID, FILE_BINARY,FILE_EXTENSION,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID, :COURSE_ID, :FILE_BINARY,:FILE_EXTENSION,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {

                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = topicID;
                    cmd.Parameters.Add(":FILE_BINARY", OracleDbType.Blob).Value = file;
                    cmd.Parameters.Add(":FILE_EXTENSION", OracleDbType.Varchar2).Value = fileEx;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empname;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empid;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }



        public bool _validateFileifExisting(string topicID) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LEARNING_FILE WHERE (SUB_TOPIC_ID = :TOPIC_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("TOPIC_ID", OracleDbType.NVarchar2).Value = topicID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return false;
                    }
                    else {
                        return true;
                    }
                }
            }
        }
        public bool _validateLearnFileifExisting(string topicID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_FILE WHERE (COURSE_ID = :COURSE_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = topicID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return false;
                    }
                    else
                    {
                        return true;
                    }
                }
            }
            return false;
        }


        public void _FileUpdating(string topicID, object file, object fileEx)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("UPDATE LEARNING_FILE SET FILE_BINARY = :FILE_BINARY, FILE_EXTENSION = :FILE_EXTENSION WHERE (SUB_TOPIC_ID = :ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {


                    cmd.Parameters.Add(":FILE_BINARY", OracleDbType.Blob).Value = file;
                    cmd.Parameters.Add(":FILE_EXTENSION", OracleDbType.Varchar2).Value = fileEx;
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = topicID;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }

        }

        public void _LearnFileUpdating(string topicID, object file, object fileEx)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("UPDATE ELEARNING_FILE SET FILE_BINARY = :FILE_BINARY, FILE_EXTENSION = :FILE_EXTENSION WHERE (COURSE_ID = :ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {


                    cmd.Parameters.Add(":FILE_BINARY", OracleDbType.Blob).Value = file;
                    cmd.Parameters.Add(":FILE_EXTENSION", OracleDbType.Varchar2).Value = fileEx;
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = topicID;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }

        }

        public void _ValidateEmpID(string fullname, string courseID) {
            var empID = "";
            var empName = "";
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
                        empID = dt.Rows[0]["EMP_NO"].ToString();
                        empName = dt.Rows[0]["FULLNAME"].ToString();
                        _InsertIntoApproval(empID, empName, courseID);
                    }
                }
            }

        }
        public void _InsertIntoApproval(string empID, string empName , string courseID) {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_NOMINATION_APPROVAL (ID,COURSE_ID,EMP_ID,STATUS,BATCHNUMBER,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:COURSE_ID,:EMP_ID,:STATUS,:BATCHNUMBER,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":BATCHNUMBER", OracleDbType.Varchar2).Value = "1";
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }
        }
        public void _LearnInfoFileInserting(string topicID, object file, object fileEx, string empname, string empid)
        {

            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_FILE (ID, COURSE_INFO_ID, FILE_BINARY,FILE_EXTENSION,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID, :COURSE_INFO_ID, :FILE_BINARY,:FILE_EXTENSION,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {

                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSE_INFO_ID", OracleDbType.Varchar2).Value = topicID;
                    cmd.Parameters.Add(":FILE_BINARY", OracleDbType.Blob).Value = file;
                    cmd.Parameters.Add(":FILE_EXTENSION", OracleDbType.Varchar2).Value = fileEx;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empname;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empid;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
        public void _LearninfoFileUpdating(string topicID, object file, object fileEx)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("UPDATE COURSE_FILE SET FILE_BINARY = :FILE_BINARY, FILE_EXTENSION = :FILE_EXTENSION WHERE (COURSE_INFO_ID = :ID)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {


                    cmd.Parameters.Add(":FILE_BINARY", OracleDbType.Blob).Value = file;
                    cmd.Parameters.Add(":FILE_EXTENSION", OracleDbType.Varchar2).Value = fileEx;
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = topicID;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }

        }
        public bool _validateLearninfoFileifExisting(string topicID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_FILE WHERE (COURSE_INFO_ID = :COURSE_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = topicID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return false;
                    }
                    else
                    {
                        return true;
                    }
                }
            }
            return false;
        }


    }
}
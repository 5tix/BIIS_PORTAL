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
    public class ILearnMangeLogs
    {
        public void LogLearnManageMain(string loginID,string LearnID,string action,string user,string userID) {
            var CourseID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LOGS_LEARNMANAGE(ID,LOGINID,LEARNID,ACTION,BY_USER,BY_USERID,BY_DATE) VALUES (:ID,:LOGINID,:LEARNID,:ACTION,:BY_USER,:BY_USERID,:BY_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":LOGINID", OracleDbType.Varchar2).Value = loginID;
                    cmd.Parameters.Add(":LEARNID", OracleDbType.Varchar2).Value = LearnID;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = action;
                    cmd.Parameters.Add(":BY_USER", OracleDbType.Varchar2).Value = user;
                    cmd.Parameters.Add(":BY_USERID", OracleDbType.Varchar2).Value = userID;
                    cmd.Parameters.Add(":BY_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
        public void LogLearnManageSub(string loginID, string LearnID, string action, string user, string userID)
        {
            var CourseID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LOGS_LEARNMANAGESUB(ID,LOGINID,SUBID,ACTION,BY_USER,BY_USERID,BY_DATE) VALUES (:ID,:LOGINID,:SUBID,:ACTION,:BY_USER,:BY_USERID,:BY_DATE)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":LOGINID", OracleDbType.Varchar2).Value = loginID;
                    cmd.Parameters.Add(":SUBID", OracleDbType.Varchar2).Value = LearnID;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = action;
                    cmd.Parameters.Add(":BY_USER", OracleDbType.Varchar2).Value = user;
                    cmd.Parameters.Add(":BY_USERID", OracleDbType.Varchar2).Value = userID;
                    cmd.Parameters.Add(":BY_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
        public void LogLearnManageSubTopic(string loginID, string LearnID, string action, string user, string userID)
        {
            var CourseID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LOGS_LEARNMANAGESUBTOPIC(ID,LOGINID,SUBTOPICID,ACTION,BY_USER,BY_USERID,BY_DATE) VALUES (:ID,:LOGINID,:SUBTOPICID,:ACTION,:BY_USER,:BY_USERID,:BY_DATE)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":LOGINID", OracleDbType.Varchar2).Value = loginID;
                    cmd.Parameters.Add(":SUBTOPICID", OracleDbType.Varchar2).Value = LearnID;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = action;
                    cmd.Parameters.Add(":BY_USER", OracleDbType.Varchar2).Value = user;
                    cmd.Parameters.Add(":BY_USERID", OracleDbType.Varchar2).Value = userID;
                    cmd.Parameters.Add(":BY_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
        public void LogCourseInformation(string loginID, string LearnID, string action, string user, string userID)
        {
            var CourseID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LOGS_COURSEINFORMATION(ID,LOGINID,COURSEID,ACTION,BY_USER,BY_USERID,BY_DATE) VALUES (:ID,:LOGINID,:COURSEID,:ACTION,:BY_USER,:BY_USERID,:BY_DATE)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":LOGINID", OracleDbType.Varchar2).Value = loginID;
                    cmd.Parameters.Add(":COURSEID", OracleDbType.Varchar2).Value = LearnID;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = action;
                    cmd.Parameters.Add(":BY_USER", OracleDbType.Varchar2).Value = user;
                    cmd.Parameters.Add(":BY_USERID", OracleDbType.Varchar2).Value = userID;
                    cmd.Parameters.Add(":BY_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }
        public void LogEmployeeAddToCourse(string loginID, string LearnID, string action,string count, string user, string userID)
        {
            var CourseID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO LOGS_EMPLOYEEADD(ID,LOGINID,COURSEID,ACTION,COUNT,BY_USER,BY_USERID,BY_DATE) VALUES (:ID,:LOGINID,:COURSEID,:ACTION,:COUNT,:BY_USER,:BY_USERID,:BY_DATE)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":LOGINID", OracleDbType.Varchar2).Value = loginID;
                    cmd.Parameters.Add(":COURSEID", OracleDbType.Varchar2).Value = LearnID;
                    cmd.Parameters.Add(":ACTION", OracleDbType.Varchar2).Value = action;
                    cmd.Parameters.Add(":COUNT", OracleDbType.Varchar2).Value = count;
                    cmd.Parameters.Add(":BY_USER", OracleDbType.Varchar2).Value = user;
                    cmd.Parameters.Add(":BY_USERID", OracleDbType.Varchar2).Value = userID;
                    cmd.Parameters.Add(":BY_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }

    }
}
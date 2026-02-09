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


namespace BIIS_PORTAL.ELearning.Helper
{
    public class Emailhandler
    {
        private OracleDataReader reader;
        private string Email;
        public string EmailValidation(string email) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT EMAIL FROM USER_EMAIL WHERE (EMP_ID = :EMP_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = email;
                    reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        Email = dt.Rows[0]["EMAIL"].ToString();

                    }
                }
            }
            return Email;
        }

        public void EmailInsert(string email,string empID, string empName) {
            var CourseID = System.Guid.NewGuid();
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO USER_EMAIL (ID,EMP_ID,EMAIL,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE) VALUES (:ID,:EMP_ID,:EMAIL,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = CourseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":EMAIL", OracleDbType.Varchar2).Value = email;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = empName;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.ExecuteNonQuery();
                    con.Close();
                }
            }
        }

        public void UpdateEmail(string email , string empId) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "UPDATE USER_EMAIL SET EMAIL = :EMAIL WHERE (EMP_ID = :EMP_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {

                    cmd.Parameters.Add("EMAIL", OracleDbType.NVarchar2).Value = email;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empId;
                    cmd.ExecuteNonQuery();
                }

            }


        }
    }
}
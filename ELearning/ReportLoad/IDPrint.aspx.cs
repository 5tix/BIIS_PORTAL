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

namespace BIIS_PORTAL.ELearning.HTTPHandler
{
    public partial class IDPrint : System.Web.UI.Page
    {
        string Fullname;
        string Designation;
        string TrainingID;
        ID summary = new ID();
        protected void Page_Load(object sender, EventArgs e)
        {
            IDDetails();
            using (MemoryStream ms = new MemoryStream())
            {
                summary.ExportToPdf(ms, new PdfExportOptions() { ShowPrintDialogOnOpen = true });
                WriteDocumentToResponse(ms.ToArray(), "pdf", true, "PersonalID.pdf");
            }
        }
        void WriteDocumentToResponse(byte[] documentData, string format, bool isInline, string fileName)
        {
            string contentType;
            string disposition = (isInline) ? "inline" : "attachment";

            Response.Clear();
            Response.ContentType = "application/" + ".pdf";
            Response.AddHeader("Content-Disposition", String.Format("{0}; filename={1}", disposition, fileName));
            Response.BinaryWrite(documentData);
            Response.Flush();
            Response.Close();

        }

        public void IDDetails()
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_ID, EMP_ID, BATCHNUMBER FROM COURSE_NOMINATION_APPROVAL WHERE (COURSE_ID = :ID) AND (EMP_ID = :EMP_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = Request["id"].ToString();
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = Session["EMP_NO"].ToString();
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var courseid = dt.Rows[0]["COURSE_ID"].ToString();
                        var emp_id = dt.Rows[0]["EMP_ID"].ToString();
                        var batchnumber = dt.Rows[0]["BATCHNUMBER"].ToString();
                        EmpName(emp_id);
                        var b = EmpDetails(emp_id, courseid);
                        

                        summary.Parameters["IDName"].Value = EmpName(emp_id);
                        summary.Parameters["IDDesignation"].Value = b.Item1;
                        summary.Parameters["IDTrainingID"].Value = b.Item2;
                        summary.Parameters["IDValid"].Value = _ValidTill(courseid, batchnumber);

                    }
                }
            }
        }

        public string EmpName(string empID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT FULLNAME FROM EMP_INFO WHERE (EMP_NO = :EMP_NO) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = empID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["FULLNAME"].ToString();
                    }
                }
            }
            return "";
        }

        public Tuple<string, string> EmpDetails(string empID, string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT DESIGNATION , TRAININGID FROM LEARNING_EMP_COURSE WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = : COURSE_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        Designation = dt.Rows[0]["DESIGNATION"].ToString();
                        TrainingID = dt.Rows[0]["TRAININGID"].ToString();
                        return new Tuple<string, string>(dt.Rows[0]["DESIGNATION"].ToString(), dt.Rows[0]["TRAININGID"].ToString());
                    }
                }
            }
            return new Tuple<string, string>("", "");
        }

        public string _ValidTill(string courseID, string batchnumber) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_DATE_TO FROM COURSE_BATCH WHERE (COURSEID = :COURSE_ID) AND (BATCHNUMBER = : BATCHNUMBER) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("BATCHNUMBER", OracleDbType.NVarchar2).Value = batchnumber;
                    

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["COURSE_DATE_TO"].ToString();
                    }
                }
            }

            return "";
        }
    }
}
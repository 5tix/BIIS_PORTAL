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
using BIIS_PORTAL.ELearning.Helper;

namespace BIIS_PORTAL.ELearning
{
    public partial class LearngCertificate : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void ResendEmail_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            ResendEmailonClick(e.Parameter.ToString());
        }
        protected void userEmailCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            userEmail.Text = UserEmailFromCallback(e.Parameter.ToString());
        }
        private string UserEmailFromCallback(string ID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT USER_EMAIL.EMAIL FROM USER_EMAIL,USER_CERTIFICATE WHERE (USER_CERTIFICATE.ID = :ID) AND USER_CERTIFICATE.UPLOADER_ID = USER_EMAIL.EMP_ID ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["Email"].ToString();
                    }
                }
            }
            return "";
        }
        private async Task ResendEmailonClick(string ID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM USER_CERTIFICATE WHERE(ID = :ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        if (userEmail.Text != "")
                            await Task.Run(() => SendingPleaseWait(dt.Rows[0]["ID"].ToString(), dt.Rows[0]["COURSE_NAME"].ToString(), dt.Rows[0]["EMP_NAME"].ToString(), dt.Rows[0]["CERT_DATE"].ToString(), ID));
                    }
                }
            }
        }
        private string Designation(string ID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT LEARNING_EMP_COURSE.DESIGNATION FROM LEARNING_EMP_COURSE,USER_CERTIFICATE,ELEARNING_MAIN WHERE (USER_CERTIFICATE.ID = :ID) AND USER_CERTIFICATE.COURSE_NAME = ELEARNING_MAIN.COURSE_NAME AND LEARNING_EMP_COURSE.COURSE_ID = ELEARNING_MAIN.ID AND USER_CERTIFICATE.UPLOADER_ID = LEARNING_EMP_COURSE.EMP_ID AND LEARNING_EMP_COURSE.ISDELETED = 0";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return dt.Rows[0]["DESIGNATION"].ToString();
                    }
                }
            }
            return "";
        }


        private void SendingPleaseWait(string certID, string courseName, string empName, string certDate, string designationID)
        {

            //Certificate report = new Certificate();
            CourseCertificate report = new CourseCertificate();
            report.Parameters["xrname"].Value = empName;
            report.Parameters["xrdesignation"].Value = Designation(designationID);
            report.Parameters["xrcoursename"].Value = courseName;
            report.Parameters["xrdate"].Value = "This" + " " + Convert.ToDateTime(certDate).ToString("dddd, dd MMMM yyyy");
            report.Parameters["xrcode"].Value = certID;
            MemoryStream mem = new MemoryStream();
            report.ExportToPdf(mem);

            mem.Seek(0, System.IO.SeekOrigin.Begin);
            Attachment att = new Attachment(mem, "Certificate.pdf", "application/pdf");
            MailMessage mail = new MailMessage();

            // Specify other e-mail options.
            mail.Subject = "BI-ELEARNING CERTIFICATE";
            mail.Body = "Certificate of Completion";
            mail.Attachments.Add(att);
            mail.To.Add(new MailAddress(userEmail.Text, ""));

            // Send the e-mail message via the specified SMTP server.

            using (SmtpClient client = new SmtpClient("smtp.gmail.com", 587))
            {
                mail.From = new MailAddress("immigrationph.elearning@gmail.com", "BI-ELEARNING");
                client.Credentials = new System.Net.NetworkCredential("immigrationph.elearning@gmail.com", "efpfyhgqjumswsaf");
                client.EnableSsl = true;
                client.Send(mail);
            }
        }
    }
}
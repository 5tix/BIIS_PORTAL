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
using BIIS_PORTAL.ecc_approval.Helper;
using System.Text;
using System.Drawing;
using BIIS_PORTAL.ecc_approval.Approval;
using System.Windows.Forms;
using Dapper;
using Dapper.Oracle;

namespace BIIS_PORTAL.ecc_approval.Helper
{
    public class SendEmail : ConnectionString
    {
        public bool SendEmailTo(string ReferenceID, string fullname,
            string SearchName, string DOB,
            string Age, string Race,
            string Eccdatevalidity,
            string expiry, string icard,
            string icrnumber, string DateTravel,
            string gender, string email, string remarks)
        {

            try
            {
                IEmail EmailParam = new IEmail();
                PrintingCode forPrinting = new PrintingCode();
                ECC_A report = new ECC_A();
                report.Parameters["ProfileID"].Value = forPrinting.SiQuery(ReferenceID, ApplicationID());
                report.Parameters["Printer"].Value = fullname;
                var DateValid = "";
                DateValid = Convert.ToDateTime(Eccdatevalidity).ToString("MMMM dd, yyyy");
                report.Parameters["CDate"].Value = forPrinting.SiQuery(ReferenceID, Processed_Date());
                report.Parameters["DeroDate"].Value = forPrinting.SiQuery(ReferenceID, DeroDate());
                AdvRichTextBox richTextBox = new AdvRichTextBox();
                richTextBox.SetLineSpace(richTextBox, 28);
                richTextBox.Font = new Font("Tahoma", 12, FontStyle.Regular);
                richTextBox.SelectedText = "       This is to certifiy that ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = SearchName;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = $"DOB: {Convert.ToDateTime(DOB).ToString("MMMM dd, yyyy")}";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Age;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = $"{gender}";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", a citizen or subject of ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Race;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = " whose photograph, signature, and thumbprints appear below, about to depart from the Philippines for Temporary/Permanent residence abroad is hereby issued this certificate in accordance with the provision of Section 22(a) of the Philippine Immigration Act of 1940, as amended, allowing his/her departure from this country on or before ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Convert.ToDateTime(DateValid).ToString("dd MMMM yyyy");
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ".";
                richTextBox.Dock = System.Windows.Forms.DockStyle.Fill;
                richTextBox.SelectAll();
                richTextBox.SelectionAlignment = Approval.TextAlign.Justify;
                richTextBox.Select(0, 0);
                report.xrRichText1.Rtf = richTextBox.Rtf;

                if (DateTravel != "")
                    report.Parameters["Travel"].Value = Convert.ToDateTime(DateTravel).ToString("dd MMMM yyyy");
                else
                    report.Parameters["Travel"].Value = "Downgraded to 9A";

                report.Parameters["ADDRESS"].Value = forPrinting.ProfileAddress(ReferenceID);
                report.Parameters["APPLICNO"].Value = EmailParam.ApplicNo(ReferenceID);
                report.Parameters["AppNo"].Value = ReferenceID;
                report.Parameters["EXPIRY"].Value = Convert.ToDateTime(expiry).ToString("dd MMMM yyyy"); ;
                report.Parameters["IC"].Value = forPrinting.SiQuery(forPrinting.SiQuery(ReferenceID, ApplicationID()), SSRN());//SSRN
                report.Parameters["ICARD"].Value = icard;
                report.Parameters["ALLNUMBER"].Value = icrnumber;
                var orinfo = forPrinting.ReceiptInformation(ReferenceID);
                report.Parameters["ORNO"].Value = orinfo.OR_ID;
                report.Parameters["ORDATE"].Value = Convert.ToDateTime(orinfo.OR_DATE);

                report.Parameters["Remarks"].Value = remarks;
                MemoryStream mem = new MemoryStream();
                report.ExportToPdf(mem);

                mem.Seek(0, System.IO.SeekOrigin.Begin);
                Attachment att = new Attachment(mem, "Certificate.pdf", "application/pdf");
                MailMessage mail = new MailMessage();

                // Specify other e-mail options.
                mail.Subject = "Application Released | BI Emigration Clearance Cetificate";
                mail.Body = "EMIGRATION CLEARANCE CERTIFICATE";
                mail.Attachments.Add(att);
                mail.To.Add(new MailAddress(email, ""));

                // Send the e-mail message via the specified SMTP server.
                var provider = EmailCredintials();

                using (SmtpClient client = new SmtpClient("smtp.gmail.com", 587))
                {
                    mail.From = new MailAddress("imigrationph.elearning@gmail.com", "BI-EMIGRATION CLEARANCE CERTIFICATE");
                    client.Credentials = new System.Net.NetworkCredential(provider.EMAIL, provider.PASSWORD);
                    client.EnableSsl = true;
                    client.Send(mail);
                }
                UpdateMailCount(provider.EMAIL);

            }
            catch (Exception ex) { }
   
            return true;
        }

        public bool SendExempMail(string ReferenceID, string fullname,
            string SearchName, string DOB,
            string Age, string Race,
            string Eccdatevalidity,
            string expiry, string icard,
            string icrnumber, string DateTravel,
            string gender, string email, string remarks,string ParentID)
        {
            try
            {
                IEmail EmailParam = new IEmail();
                PrintingCode forPrinting = new PrintingCode();
                ECC_A_Exemp report = new ECC_A_Exemp();
                report.Parameters["ProfileID"].Value = forPrinting.SiQuery(ReferenceID, ApplicationID());
                report.Parameters["PARENTID"].Value = ParentID;
                var ParentInformation = forPrinting.GetParentInformation(ParentID);
                report.Parameters["CheckerName"].Value = fullname;

                var DateValid = "";
                DateValid = Convert.ToDateTime(Eccdatevalidity).ToString("MMMM dd, yyyy");

                AdvRichTextBox richTextBox = new AdvRichTextBox();
                richTextBox.SetLineSpace(richTextBox, 28);
                richTextBox.Font = new Font("Tahoma", 12, FontStyle.Regular);
                richTextBox.SelectedText = "      This exempts ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = SearchName;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = $"DOB: {Convert.ToDateTime(DOB).ToString("MMMM dd, yyyy")}";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Age.ToString();
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = $"{gender}";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", a citizen or subject of ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Race;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = " as photograph, from emigration clearance certificate requirements for the departure on or before ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Convert.ToDateTime(DateValid).ToString("dd MMMM yyyy");
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = " to a TEMPORARY / PERMANENT residence outside the Philippines.";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = $"{Environment.NewLine}";
                richTextBox.SelectedText = "      This exemption does not extend to ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = ParentInformation.FullName;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = " from ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = ParentInformation.Country;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = "who, as photographed, shall be the accompanying Parent / Legal guardian.";
                richTextBox.Dock = DockStyle.Fill;
                richTextBox.SelectAll();
                richTextBox.SelectionAlignment = Approval.TextAlign.Justify;
                richTextBox.Select(0, 0);
                report.ExRichtext.Rtf = richTextBox.Rtf;
                report.Parameters["ADDRESS"].Value = forPrinting.ProfileAddress(ReferenceID);
                report.Parameters["ALLNUMBER"].Value = icrnumber;
                report.Parameters["HeaderTitle"].Value = EmailParam.HeaderTitle(ReferenceID);
                report.Parameters["EccNo"].Value = ReferenceID;
                report.Parameters["CurrentDate"].Value = forPrinting.SiQuery(ReferenceID, Processed_Date());
                report.Parameters["AuthStay"].Value = Convert.ToDateTime(expiry).ToString("dd MMMM yyyy");
                report.Parameters["ICRNo"].Value = icrnumber;
                var orinfo = forPrinting.ReceiptInformation(ReferenceID);
                report.Parameters["ORno"].Value = orinfo.OR_ID;
                report.Parameters["ORDate"].Value = Convert.ToDateTime(orinfo.OR_DATE);
                report.Parameters["ICardNo"].Value = icard;
                report.Parameters["SSRN"].Value = forPrinting.SiQuery(forPrinting.SiQuery(ReferenceID, ApplicationID()), SSRN());//SSRN
                report.Parameters["DeroDate"].Value = forPrinting.SiQuery(ReferenceID, DeroDate());
                report.Parameters["Relation"].Value = forPrinting.SiQuery(ReferenceID, Relation());

                if (DateTravel != "")
                    report.Parameters["Admission"].Value = Convert.ToDateTime(DateTravel).ToString("dd MMMM yyyy");
                else
                    report.Parameters["Admission"].Value = "Downgraded to 9A";

                report.Parameters["Remarks"].Value = remarks;
                MemoryStream mem = new MemoryStream();
                report.ExportToPdf(mem);

                mem.Seek(0, System.IO.SeekOrigin.Begin);
                Attachment att = new Attachment(mem, "Certificate.pdf", "application/pdf");
                MailMessage mail = new MailMessage();

                // Specify other e-mail options.
                mail.Subject = "Application Released | BI Emigration Clearance Cetificate";
                mail.Body = "EMIGRATION CLEARANCE CERTIFICATE";
                mail.Attachments.Add(att);
                mail.To.Add(new MailAddress(email, ""));

                // Send the e-mail message via the specified SMTP server.
                var provider = EmailCredintials();
                using (SmtpClient client = new SmtpClient("smtp.gmail.com", 587))
                {
                    mail.From = new MailAddress("imigrationph.elearning@gmail.com", "BI-EMIGRATION CLEARANCE CERTIFICATE");
                    client.Credentials = new System.Net.NetworkCredential(provider.EMAIL, provider.PASSWORD);
                    client.EnableSsl = true;
                    client.Send(mail);
                }
                UpdateMailCount(provider.EMAIL);
            } catch (Exception ex) { }

            return true;
        }
        public bool SendReviewerEmail(string message, string email) {
            MailMessage mail = new MailMessage();
            // Specify other e-mail options.
            mail.Subject = "BI-EMIGRATION CLEARANCE CERTIFICATE";
            mail.Body = message;
            mail.To.Add(new MailAddress(email, ""));

            // Send the e-mail message via the specified SMTP server.
            var provider = EmailCredintials();
            using (SmtpClient client = new SmtpClient("smtp.gmail.com", 587))
            {
                mail.From = new MailAddress("imigrationph.elearning@gmail.com", "BI-EMIGRATION CLEARANCE CERTIFICATE");
                client.Credentials = new System.Net.NetworkCredential(provider.EMAIL, provider.PASSWORD);
                client.EnableSsl = true;
                client.Send(mail);
            }
            return true;
        }



        (string EMAIL, string PASSWORD) EmailCredintials() {
            using (IDbConnection connection = GetConnection())
            {
                var STATUS = "1";
                string query = "SELECT EMAIL , PASSWORD FROM ECC_EMAIL_PROVIDER WHERE STATUS = :STATUS ";
                return connection.Query<(string, string)>(query, new { STATUS }).FirstOrDefault();
            }
        }

        void UpdateMailCount(string Email)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = "UPDATE ECC_EMAIL_PROVIDER SET EMAIL_SENT = :EMAIL_SENT WHERE STATUS = '1'";
                 connection.Execute(query, new { EMAIL_SENT = Convert.ToString(EmailCount(Email) + 1) });
            }
        }

        int EmailCount(string Email)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = "SELECT EMAIL_SENT FROM ECC_EMAIL_PROVIDER WHERE (EMAIL =:EMAIL) ";
                var parameters = new OracleDynamicParameters();
                parameters.Add("EMAIL", Email, OracleMappingType.NVarchar2);
                return connection.ExecuteScalar<int>(query, parameters);
            }
        }
        ///SEND EMAIL WITH DESIGN
        ///
        public async Task SendEmailtoClient(string ClientName, string Message,string email)
        {
            MailMessage mail = new MailMessage();
            mail.From = new MailAddress("imigrationph.elearning@gmail.com", "BI-EMIGRATION CLEARANCE CERTIFICATE");
            mail.To.Add(new MailAddress(email, ""));
            mail.Subject = "Application Review | BI Emigration Clearance Cetificate";
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>Application Review | Emigration Clearance Certificate</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 24px;'>");
            stringBuilder.Append(@"<b>Application Review | Emigration Clearance Certificate</b>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 30px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Hi {ClientName},</p>");
            stringBuilder.Append($@"<p>{Message}</p>");
            stringBuilder.Append(@"<p>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2020.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            mail.IsBodyHtml = true;
            mail.Body = stringBuilder.ToString();
            var provider = EmailCredintials();
            using (System.Net.Mail.SmtpClient client = new System.Net.Mail.SmtpClient("smtp.gmail.com", 587))
            {
                mail.From = new MailAddress("imigrationph.elearning@gmail.com", "BI-EMIGRATION CLEARANCE CERTIFICATE");
                client.Credentials = new System.Net.NetworkCredential(provider.EMAIL, provider.PASSWORD);
                client.EnableSsl = true;
                client.Send(mail);
            }
            UpdateMailCount(provider.EMAIL);
        }

    }
}
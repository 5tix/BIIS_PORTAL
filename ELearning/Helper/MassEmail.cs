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


namespace BIIS_PORTAL.ELearning.Helper
{
    public class MassEmail
    {
        public bool SendMassEmail(string email, string coursename, string date, string speaker, string note)
        {
            try
            {
                if (email == "")
                    return false;
                Invitation invite = new Invitation();
                invite.Parameters["Course_Name"].Value = coursename;
                invite.Parameters["Course_Date"].Value = date;
                invite.Parameters["Course_Speaker"].Value = speaker;
                invite.Parameters["Course_Note"].Value = note;

                using (SmtpClient client = new SmtpClient("smtp.gmail.com", 587))
                {
                    using (MailMessage message = invite.ExportToMail("BI-IMMIGRATION@DO-NOTREPLY.com",
                    email, "Invitation"))
                    {
                        message.From = new MailAddress("immigrationph.elearning@gmail.com", "BI-ELEARNING");
                        message.Subject = "BI-ELEARNING NOTIFICATION";

                        client.Credentials = new System.Net.NetworkCredential("immigrationph.elearning@gmail.com", "efpfyhgqjumswsaf");
                        client.EnableSsl = true;
                        client.Send(message);

                    }
                }
            } catch (Exception ex) { }
           
            return true;
            }

    }
}
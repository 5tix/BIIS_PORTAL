using Biau.Infrastructure.Repositories;
using DevExpress.Web;
using MailKit.Net.Smtp;
using MimeKit;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_au
{
    public partial class Applications : System.Web.UI.Page
    {
        private readonly ApplicationsRepository _applicationsRepository;
        private readonly ApplicantRequirementsRepository _applicantRequirementsRepository;
        private readonly AccreditationsRepository _accreditationRepository;

        public Applications()
        {
            _applicationsRepository = new ApplicationsRepository();
            _applicantRequirementsRepository = new ApplicantRequirementsRepository();
            _accreditationRepository = new AccreditationsRepository();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            gvApplications.DataSource = await _applicationsRepository.GetAllAsync();
            gvApplications.DataBind();
        }

        protected void gvApplications_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "FULLNAME") return;
            var firstName = Convert.ToString((e.GetListSourceFieldValue("ApplicantPersonalInfo.FIRST_NAME")));
            var middleName = Convert.ToString((e.GetListSourceFieldValue("ApplicantPersonalInfo.MIDDLE_NAME")));
            var lastName = Convert.ToString((e.GetListSourceFieldValue("ApplicantPersonalInfo.LAST_NAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }

        protected void gvApplications_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName != "APP_STATUS_ID") return;

            switch (Convert.ToString(e.CellValue))
            {
                case Oas.Domain.GlobalFields.AppStatus.Approved:
                    e.Cell.ForeColor = Color.Green;
                    break;
                case Oas.Domain.GlobalFields.AppStatus.Cancelled:
                    e.Cell.ForeColor = Color.Red;
                    break;

            }
        }

        protected void gvApplicationsDetailTab2_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var gvMasterDetail = (ASPxGridView)sender;
            var applicationId = Convert.ToString(gvMasterDetail.GetMasterRowKeyValue());
            gvMasterDetail.DataSource = Task.Run(async () => await _applicantRequirementsRepository.GetAllByApplicationIdAsync(applicationId)).Result;
        }

        protected async void gvApplications_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            try
            {
                var id = Convert.ToString(e.NewValues["ID"]);
                var application = await _applicationsRepository.GetByIdAsync(id);
                var accreditation = await _accreditationRepository.GetByApplicationIdAsync(id);
                if (application == null || accreditation == null) return;

                var appStatusId = Convert.ToString(e.NewValues["APP_STATUS_ID"]);
                var docketNo = Convert.ToString(e.NewValues["DOCKET_NO"]);
                var remarks = Convert.ToString(e.NewValues["REMARKS"]);
                application.APP_STATUS_ID = appStatusId;
                application.DOCKET_NO = docketNo;
                application.REMARKS = remarks;
                accreditation.APP_STATUS_ID = appStatusId;
                accreditation.DOCKET_NO = docketNo;
                accreditation.REMARKS = remarks;
                accreditation.STATUS_UPDATED = DateTime.Now;
                await _applicationsRepository.UpdateAsync(application);
                await _accreditationRepository.UpdateAsync(accreditation);
                gvApplications.JSProperties["cpGvApplicationsMessage"] = "Record successfully updated!";
                e.Cancel = true;
                gvApplications.CancelEdit();
                await EmailHelper.SendStatusUpdateEmailNotificationByNameAndEmailAddressAsync(accreditation.LIAISON_OFFICER, application.ApplicantPersonalInfo.EMAIL_ADDRESS);
            }
            catch (Exception exception)
            {
                gvApplications.JSProperties["cpGvApplicationsMessage"] = "Error occurred, please contact system administrator";
                e.Cancel = true;
                gvApplications.CancelEdit();
            }
        }
    }

    public class EmailHelper
    {
        public static async Task SendStatusUpdateEmailNotificationByNameAndEmailAddressAsync(string name, string emailAddress)
        {
            //TODO:  Implement logic to send e-mail for confirmation if that is something you want to do
            var message = new MimeMessage();
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>Status Has Been Updated | BI e-Services</title>");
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
            stringBuilder.Append(@"<b>Status Has Been Updated | BI e-Services</b>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 30px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Hi {name},</p>");
            stringBuilder.Append(@"<p>The status of your application for accreditation has been updated.</p>");
            stringBuilder.Append(@"<p>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration, Republic of the Philippines</strong></p>");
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
            stringBuilder.Append($@"<a href='e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2020.</font></a>");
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
            message.From.Add(new MailboxAddress("donotreply@immigration.gov.ph", "donotreply@immigration.gov.ph"));
            message.To.Add(new MailboxAddress(emailAddress, emailAddress));
            message.Subject = "Status Has Been Updated | BI e-Services";
            message.Body = new TextPart("html")
            {
                Text = stringBuilder.ToString()
            };
            using (var client = new SmtpClient())
            {
                client.ServerCertificateValidationCallback = (s, c, h, e) => true;
                await client.ConnectAsync("smtp.gmail.com", 465);
                await client.AuthenticateAsync("biis@immigration.gov.ph", "Biis123!!!");
                await client.SendAsync(message);
                await client.DisconnectAsync(true);
            }
        }
    }


}
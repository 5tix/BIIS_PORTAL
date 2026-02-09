using BIIS_PORTAL.oas.Repositories;
using MailKit.Net.Smtp;
using MimeKit;
using Oas.Domain.Models;
using System;
using System.Collections.Generic;
using System.Globalization;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Vais2.Domain.Models;
using Vais2.Infrastructure.Repositories;

namespace BIIS_PORTAL.oas
{
    public partial class ManageTransactions : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            gvCancelledTransactions.DataSource = await CancelledTransactionRepository.GetAllAsync();
            gvCancelledTransactions.DataBind();

            if (!IsPostBack)
            {
                deFilterIndividualFrom.Value = DateTime.Now;
                deFilterIndividualTo.Value = DateTime.Now;
                deFilterLiaisonOfficerFrom.Value = DateTime.Now;
                deFilterLiaisonOfficerTo.Value = DateTime.Now;
                gvIndividualTransactions.DataBind();
            }
        }

        protected async void cpCancelTransactions_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                int recordsUpdated = 0;
                string remarks = txtCancelTransactionsRemarks.Text;
                foreach (string officeId in Convert.ToString(tbCancelTransactionsOffice.Value).Split(','))
                {
                    List<Transaction> transactions = await TransactionRepository.GetAllByOfficeIdAndAppointmentDate(officeId, deCancelTransactionsFrom.Date);

                    foreach (Transaction transaction in transactions)
                    {
                        string recipientName = $"{transaction.User.ProfileInformation.FIRSTNAME} {transaction.User.ProfileInformation.LASTNAME}";

                        string currentAppointmentId = transaction.APPOINTMENT_ID;
                        DateTime currentAppointmentDate = transaction.APPOINTMENT_DATE;
                        DateTime appointmentDateTo = deCancelTransactionsTo.Date.AddHours(transaction.APPOINTMENT_DATE.Hour);

                        var cancelledTransaction = new CancelledTransaction
                        {
                            REFERENCE_NO = transaction.REFERENCE_NO,
                            USER_ID = transaction.USER_ID,
                            OFFICE_ID = officeId,
                            SERVICE_ID = transaction.SERVICE_ID,
                            APPOINTMENT_DATE_FROM = currentAppointmentDate,
                            APPOINTMENT_DATE_TO = appointmentDateTo,
                            REMARKS = remarks
                        };

                        var transactionLog = new TransactionLog
                        {
                            TRANSACTION_ID = transaction.TRANSACTION_ID,
                            USER_ID = Convert.ToString(Session["USER_ID"]),
                            USER_FULLNAME = Convert.ToString(Session["FULLNAME"])
                        };

                        Appointment appointment =
                            await AppointmentRepository.GetByServiceIdOfficeIdAppointmentDateAndAccountTypeIdAsync(
                                transaction.SERVICE_ID, officeId, Convert.ToDateTime(appointmentDateTo), transaction.User.ACCOUNT_TYPE_ID);

                        List<ArisRegistration> arisRegistrations =
                            await ArisRegistrationRepository.GetAllByOlTransIdAsync(transaction.TRANSACTION_ID);

                        if (appointment != null)
                        {
                            DateTime appointmentDate = appointment.APPOINTMENT_DATE;
                            transaction.APPOINTMENT_ID = appointment.APPOINTMENT_ID;
                            transaction.APPOINTMENT_DATE = appointmentDate;
                            foreach (ArisRegistration arisRegistration in arisRegistrations)
                            {
                                arisRegistration.APPOINTMENT_DATE = appointmentDate;
                                arisRegistration.MODIFIED_BY = Convert.ToString(Session["USER_ID"]);
                                await ArisRegistrationRepository.UpdateAsync(arisRegistration);
                            }
                            transactionLog.ACTION_TAKEN = $"MOVE TRANSACTION APPOINTMENT DATE OLD VALUE: {currentAppointmentDate} NEW VALUE: {appointmentDateTo}";
                        }
                        else
                        {
                            transaction.STATUS_ID = Oas.Domain.GlobalFields.AppStatus.Cancelled;
                            foreach (ArisRegistration arisRegistration in arisRegistrations)
                            {
                                arisRegistration.STATUS = Oas.Domain.GlobalFields.AppStatus.Cancelled;
                                arisRegistration.MODIFIED_BY = Convert.ToString(Session["USER_ID"]);
                                await ArisRegistrationRepository.UpdateAsync(arisRegistration);
                            }

                            transactionLog.ACTION_TAKEN = $"CANCEL TRANSACTION";
                        }

                        await TransactionRepository.UpdateAsync(transaction);
                        await CancelledTransactionRepository.InsertAsync(cancelledTransaction);
                        await AppointmentRepository.IncrementSlotsByAppointmentIdAsync(currentAppointmentId);
                        await AppointmentRepository.DeleteByAppointmentIdAsync(currentAppointmentId);
                        await TransactionLogRepository.InsertAsync(transactionLog);
                        await SendAppointmentStatusUpdateAsync(transaction.User.UserName, recipientName, remarks, currentAppointmentDate, appointmentDateTo);
                        recordsUpdated++;
                    }
                }

                lblCancelTransactionsMessage.CssClass = "green-text";
                lblCancelTransactionsMessage.Text = $@"{recordsUpdated} transactions successfully updated!";
            }
            catch (Exception exception)
            {
                var errorExceptionLog = new ErrorExceptionLog
                {
                    EMAIL_ADDRESS = Convert.ToString(Session["USER_ID"]),
                    EXCEPTION_MESSAGE = exception.ToString(),
                    ERROR_MESSAGE = exception.Message
                };
                await ErrorExceptionLogRepository.InsertAsync(errorExceptionLog);
                lblCancelTransactionsMessage.CssClass = "red-text";
                lblCancelTransactionsMessage.Text = @"Error occurred, please contact system administrator";
            }

            lblCancelTransactionsMessage.ClientVisible = true;
        }

        private static async Task SendAppointmentStatusUpdateAsync(string recipientEmail, string recipientName, string messageContent, DateTime oldAppointmentDate, DateTime? newAppointmentDate)
        {
            //TODO:  Implement logic to send e-mail for confirmation if that is something you want to do
            var message = new MimeMessage();
            string websiteUrl = await WebsiteUrlRepository.GetActiveUrlAsync();
            List<EmailSender> emailSenders = await EmailSenderRepository.GetAllAsync();
            message.To.Add(new MailboxAddress(recipientEmail, recipientEmail));
            message.Subject = "Appointment Status Update | BI Online Appointment System";

            message.Body = new TextPart("html")
            {
                Text = (newAppointmentDate != null) ? GenerateMoveAppointmentMessage(recipientName, messageContent, websiteUrl, oldAppointmentDate, Convert.ToDateTime(newAppointmentDate)) : GenerateCancelAppointmentMessage(recipientName, messageContent, websiteUrl, oldAppointmentDate)
            };

            foreach (var sender in emailSenders)
            {
                message.From.Add(new MailboxAddress(sender.PLACEHOLDER_NAME, sender.EMAIL_ADDRESS));
                if (await SendEmailAsync(sender, message))
                    break;
            }
        }

        private static string GenerateCancelAppointmentMessage(string recipientName, string message, string websiteUrl, DateTime appointmentDate)
        {
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<!DOCTYPE html>");
            stringBuilder.Append(@"<html>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title></title>");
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
            stringBuilder.Append(@"<b>Your Appointment Has Been Cancelled | BI Online Appointment System</b>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 30px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Hi {recipientName},</p>");
            stringBuilder.Append($@"<p>Your appointment on {appointmentDate.ToString("MMMMM dd yyyy hh:mm tt", CultureInfo.InvariantCulture)}, has been cancelled, due to the following reason:</p><p>{message}</p>");
            stringBuilder.Append(@"<p>You may log in to your account to verify the status of your appointment.</p>");
            stringBuilder.Append(@"<p>Thank you for your understanding.</p>");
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
            stringBuilder.Append($@"<a href='{websiteUrl}'><font color='#fff'>&copy; Bureau of Immigration, Republic of the Philippines.</font></a>");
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
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }

        private static string GenerateMoveAppointmentMessage(string recipientName, string message, string websiteUrl, DateTime oldAppointmentDate, DateTime newAppointmentDate)
        {
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<!DOCTYPE html>");
            stringBuilder.Append(@"<html>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title></title>");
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
            stringBuilder.Append(@"<b>Your Appointment Has Been Moved | BI Online Appointment System</b>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 30px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Hi {recipientName},</p>");
            stringBuilder.Append($@"<p>Your appointment on {oldAppointmentDate.ToString("MMMMM dd yyyy hh:mm tt", CultureInfo.InvariantCulture)}, has been moved to {newAppointmentDate.ToString("MMMMM dd yyyy hh:mm tt", CultureInfo.InvariantCulture)}, due to the following reason:</p><p>{message}</p>");
            stringBuilder.Append(@"<p>You may log in to your account to verify your new scheduled appointment.</p>");
            stringBuilder.Append(@"<p>Thank you for your understanding.</p>");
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
            stringBuilder.Append($@"<a href='{websiteUrl}'><font color='#fff'>&copy; Bureau of Immigration, Republic of the Philippines.</font></a>");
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
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }

        private static async Task<bool> SendEmailAsync(EmailSender emailSender, MimeMessage message)
        {
            try
            {
                using (var client = new SmtpClient())
                {
                    client.ServerCertificateValidationCallback = (s, c, h, e) => true;
                    await client.ConnectAsync(emailSender.HOST_NAME, emailSender.PORT);
                    await client.AuthenticateAsync(emailSender.USERNAME, emailSender.PASSWORD);
                    await client.SendAsync(message);
                    await client.DisconnectAsync(true);
                    return true;
                }
            }
            catch (Exception)
            {
                return false;
            }

        }

        protected void gvCancelledTransactions_CustomUnboundColumnData(object sender, DevExpress.Web.ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "FULLNAME") return;
            string firstName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.FIRSTNAME")));
            string middleName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.MIDDLENAME")));
            string lastName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.LASTNAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }

        protected async void gvIndividualTransactions_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            gvIndividualTransactions.DataBind();
        }

        protected void gvIndividualTransactions_CustomUnboundColumnData(object sender, DevExpress.Web.ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "FULLNAME") return;
            string firstName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.FIRSTNAME")));
            string middleName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.MIDDLENAME")));
            string lastName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.LASTNAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }

        protected void gvLiaisonOfficerTransactions_CustomUnboundColumnData(object sender, DevExpress.Web.ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "FULLNAME") return;
            string firstName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.FIRSTNAME")));
            string middleName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.MIDDLENAME")));
            string lastName = Convert.ToString((e.GetListSourceFieldValue("User.ProfileInformation.LASTNAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }

        protected async void gvLiaisonOfficerTransactions_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            gvLiaisonOfficerTransactions.DataSource = await TransactionRepository.FilterAllByAccountTypeIdServiceIdOfficeIdDateCreatedFromAndDateCreatedToAsync(Oas.Domain.GlobalFields.AccountType.LiaisonOfficer, Convert.ToString(cmbFilterIndividualService.Value), Convert.ToString(cmbFilterIndividualOffice.Value), deFilterIndividualFrom.Date, deFilterIndividualTo.Date);
            gvLiaisonOfficerTransactions.DataBind();
        }

        protected void callbackPrintIndividualTransactions_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["P_ACCOUNT_TYPE_ID"] = Oas.Domain.GlobalFields.AccountType.Individual;
            Session["P_ACCOUNT_TYPE_TITLE"] = "INDIVIDUAL";
            Session["P_SERVICE_ID"] = Convert.ToString(cmbFilterIndividualService.Value);
            Session["P_OFFICE_ID"] = Convert.ToString(cmbFilterIndividualOffice.Value);
            Session["P_CREATED_FROM"] = deFilterIndividualFrom.Date;
            Session["P_CREATED_TO"] = deFilterIndividualTo.Date;
        }

        protected void callbackPrintLiaisonOfficer_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["P_ACCOUNT_TYPE_ID"] = Oas.Domain.GlobalFields.AccountType.LiaisonOfficer;
            Session["P_ACCOUNT_TYPE_TITLE"] = "LIAISON OFFICER";
            Session["P_SERVICE_ID"] = Convert.ToString(cmbFilterLiaisonOfficerService.Value);
            Session["P_OFFICE_ID"] = Convert.ToString(cmbFilterLiaisonOfficerOffice.Value);
            Session["P_CREATED_FROM"] = deFilterLiaisonOfficerFrom.Date;
            Session["P_CREATED_TO"] = deFilterLiaisonOfficerTo.Date;
        }

        protected async void gvIndividualTransactions_DataBinding(object sender, EventArgs e)
        {
            gvIndividualTransactions.DataSource = await TransactionRepository.FilterAllByAccountTypeIdServiceIdOfficeIdDateCreatedFromAndDateCreatedToAsync(Oas.Domain.GlobalFields.AccountType.Individual, Convert.ToString(cmbFilterIndividualService.Value), Convert.ToString(cmbFilterIndividualOffice.Value), deFilterIndividualFrom.Date, deFilterIndividualTo.Date);
        }
    }
}
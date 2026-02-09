using BIIS_PORTAL.oas.Reporting;
using BIIS_PORTAL.oas.Repositories;
using DevExpress.XtraPrinting;
using Oas.Domain.Models;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.oas
{
    public partial class DownloadAppointmentSlip : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_ID"] == null)
                return;

            string transactionId = Request.QueryString["id"];
            Transaction transaction = await TransactionRepository.GetByTransactionIdAsync(transactionId);

            if (transaction == null)
                return;
            using (var stream = new MemoryStream())
            {
                using (var appointmentSlipReport = new Appointment_Slip_Report())
                {
                    var options = new PdfExportOptions
                    {
                        PasswordSecurityOptions =
                        {
                            PermissionsPassword = ConfigurationManager.AppSettings["APPOINTMENT_SLIP_PDF_PASSWORD"],
                            PermissionsOptions =
                            {
                                PrintingPermissions = PrintingPermissions.HighResolution
                            }
                        }
                    };
                    appointmentSlipReport.Parameters["P_REFERENCE_NO"].Value = transaction.REFERENCE_NO;
                    appointmentSlipReport.Parameters["P_FIRST_NAME"].Value = transaction.User.ProfileInformation.FIRSTNAME;
                    appointmentSlipReport.Parameters["P_MIDDLE_NAME"].Value = transaction.User.ProfileInformation.MIDDLENAME;
                    appointmentSlipReport.Parameters["P_LAST_NAME"].Value = transaction.User.ProfileInformation.LASTNAME;
                    appointmentSlipReport.Parameters["P_ACCOUNT_TYPE"].Value = transaction.User.AccountType.ACCOUNT_TYPE_NAME;
                    appointmentSlipReport.Parameters["P_APPOINTMENT_DATE_TIME"].Value = transaction.APPOINTMENT_DATE;
                    appointmentSlipReport.Parameters["P_OFFICE"].Value = transaction.Office.OFFICE_NAME;
                    appointmentSlipReport.Parameters["P_SERVICE"].Value = transaction.Service.SERVICE_NAME;
                    appointmentSlipReport.Parameters["P_SERVICE_LOCATION"].Value = transaction.Service.SERVICE_LOCATION;
                    appointmentSlipReport.Parameters["P_DATE_CREATED"].Value = transaction.DATE_CREATED;
                    await appointmentSlipReport.ExportToPdfAsync(stream, options);
                    byte[] file = stream.ToArray();
                    Response.Clear();
                    Response.ContentType = "application/pdf";
                    Response.AddHeader("content-disposition", $"attachment; filename={DateTime.Now.Ticks} BI Appointment Slip.pdf");
                    Response.AddHeader("content-length", file.Length.ToString());
                    Response.BinaryWrite(file);
                    await Response.FlushAsync();
                    Response.Close();
                }
            }
        }
    }
}
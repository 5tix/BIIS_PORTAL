using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.oas.Repositories;
using Oas.Domain.Models;

namespace BIIS_PORTAL.oas
{
    public partial class WalkInAppointmentApplication : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected async void cpAppointmentApplication_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                var walkInAppointmentsId = Guid.NewGuid().ToString("N").ToUpper();
                var walkInAppointments = new Oas.Domain.Models.WalkInAppointments()
                {
                    ID = walkInAppointmentsId,
                    ACCOUNT_TYPE_ID = Oas.Domain.GlobalFields.AccountType.Individual,
                    OFFICE_ID = Convert.ToString(cmbOffice.Value),
                    SERVICE_ID = Convert.ToString(cmbService.Value),
                    APPOINTMENT_DATE = DateTime.Now.Date.AddHours(teTime.DateTime.Hour).AddMinutes(teTime.DateTime.Minute),
                    FULL_NAME = txtName.Text,
                    GENDER = Convert.ToString(cmbGender.Value),
                    MOBILE_NO = txtMobileNo.Text,
                    EMAIL_ADDRESS = txtEmailAddress.Text,
                    RESIDENTIAL_ADDRESS = txtResidentialAddress.Text
                };

                var walkInAppointmentsLogs = new WalkInAppointmentsLogs
                {
                    WIA_ID = walkInAppointmentsId,
                    USER_ID = Convert.ToString(Session["USER_ID"]),
                    ACTION = Oas.Domain.GlobalFields.WalkInAppointmentsLogsAction.InsertRecord,
                };

                await WalkInAppointmentsRepository.InsertAsync(walkInAppointments);
                await WalkInAppointmentsLogsRepository.InsertAsync(walkInAppointmentsLogs);
                lblMessage.CssClass = "green-text";
                lblMessage.Text = "Application successfully saved!";
            }
            catch (Exception exception)
            {
                lblMessage.CssClass = "red-text";
                lblMessage.Text = "Your request could not be completed. Please try again later!";
            }

            lblMessage.ClientVisible = true;
        }
    }
}
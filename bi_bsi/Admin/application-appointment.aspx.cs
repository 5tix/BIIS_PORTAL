using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.bi_bsi.Report;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Net.Http;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using System.Threading;


namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class application_appointment : System.Web.UI.Page
    {
        static BaseModel _baseModel;
        static ApplicationCode _applicationCode;
        static ApplicationStatusModel _status;
        public application_appointment() {
            _baseModel = new BaseModel();
            _applicationCode = new ApplicationCode();
            _status = new ApplicationStatusModel();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            MainGrid.DataSource = Task.Run(async () => await _baseModel.GetAppointmentInformation(_status.ForPayment, _status.ForPayment)).GetAwaiter().GetResult();
            MainGrid.DataBind();
            //ReleasingAppoinment.DataSource = Task.Run(async () => await _baseModel.GetReleasingAppointmetion(_status.Released, _status.Released)).GetAwaiter().GetResult();
            //ReleasingAppoinment.DataBind();

            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "SYSTEM ERROR";
        }
        protected async void addAppointmentCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try {
                var model = new AppointmentModel
                {
                    SLOTS = Convert.ToInt32(seAddAppointmentSlots.Text)
                };

                var hour = teAddAppointmentTime.DateTime.Hour;
                var minute = teAddAppointmentTime.DateTime.Minute;
                int count = 0;

                for (DateTime startingDat = deAddAppointmentFrom.Date.AddHours(hour).AddMinutes(minute); startingDat.Date <= deAddAppointmentTo.Date; startingDat = startingDat.AddDays(1))
                {

                    if (startingDat.DayOfWeek != DayOfWeek.Saturday && startingDat.DayOfWeek != DayOfWeek.Sunday)
                    {
                        model.APPOINTMENT_DATE = startingDat;
                        await _baseModel.InsertAppointmentAsync(model);
                    }
                }
                lblError.Visible = true;
                lblError.Text = "DATA INSERTED";
            } catch (Exception ex) {
                lblError.Visible = true;
                lblError.Text = "SYSTEM ERROR: CONTACT SYSTEM ADMINISTRATOR";
            }
        }
        //E-SERVICES CALENDAR
        [WebMethod]
        public static string GetAppointments(string ServiceID)
        {
            string OfficeID = "7a76b81f-973b-4066-8186-1c37c5c09e94";
            var js = new JavaScriptSerializer();
            return js.Serialize(_baseModel.GetAppointmentAsync(ServiceID, OfficeID).GetAwaiter().GetResult());
        }
        //LOCAL CALENDAR
        [WebMethod]
        public static string GetReleasingAppointments()
        {
            var js = new JavaScriptSerializer();
            return js.Serialize(_baseModel.GetOfficeAppointmentAsync().GetAwaiter().GetResult());
        }
        protected async void schedCalendarCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var applicationID = e.Parameter.ToString();
            Task.Run(async () => await _applicationCode.UpdateAppointmentInformation(await UpdateAppointement(applicationID, AppointmentID.Value)));
        }
        async Task<UpdateAppointmentModel> UpdateAppointement(string applicationID, string appointmentID)
        {
            var appointment = new UpdateAppointmentModel()
            {
                APP_ID = applicationID,
                APPOINTMENT_DATE = await _baseModel.GetClientUserAppointmentDate(appointmentID),
                APPOINTMENT_ID = appointmentID
            };
            return appointment;
        }
        async Task<UpdateAppointmentModel> UpdateReleasingAppointement(string applicationID)
        {
            var appointmentdate = await _baseModel.GetClientReleasingAppointment(releasingID.Value);
            var appointment = new UpdateAppointmentModel()
            {
                ID = releasingID.Value,
                APP_ID = applicationID,
                APPOINTMENT_DATE = appointmentdate,
                OATH_TAKEN = appointmentdate

            };
            return appointment;
        }
        protected async void releasingCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            var applicationID = e.Parameter.ToString();
            var applicationInfo = await UpdateReleasingAppointement(applicationID);
            await _applicationCode.UpdateReleasingAppointment(applicationInfo);
            Task.Run(() => _applicationCode.SendReleasedUpdateInformation(applicationID));
        }
    }
}
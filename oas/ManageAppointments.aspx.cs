using BIIS_PORTAL.oas.Repositories;
using Google.Apis.Calendar.v3;
using Google.Apis.Services;
using Oas.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.oas
{
    public partial class ManageAppointments : System.Web.UI.Page
    {
        private async Task<List<DateTime>> GetGoogleHolidaysAsync()
        {
            // Initialize Calendar Service Object from Google.Apis.Services namespace;
            var service = new CalendarService(new BaseClientService.Initializer()
            {
                // Input the api key that Google generate.
                ApiKey = "AIzaSyDxPSGdr7JoXSV3KOHTKFubl0xzirK-ysY",
                ApplicationName = "Google Calendar API .NET Quickstart"
            });

            // Input the id of the calendar that you want to display.
            var events = await service.Events.List("en-gb.philippines#holiday@group.v.calendar.google.com").ExecuteAsync();
            var googleHoliday = new List<DateTime>();
            // Printing each event FROM Current Year to 2 Years after.
            foreach (var myEvent in events.Items.OrderBy(o => o.Summary).ToList())
            {
                googleHoliday.Add(Convert.ToDateTime(myEvent.Start.Date));
            }

            return googleHoliday;
        }

        private bool IsValidDay(string includedDay, DateTime appointmentDate)
        {
            switch (includedDay)
            {
                case "MONDAY - FRIDAY":
                    if (appointmentDate.DayOfWeek == DayOfWeek.Saturday || appointmentDate.DayOfWeek == DayOfWeek.Sunday)
                        return false;
                    break;
                case "MONDAY - SATURDAY":
                    if (appointmentDate.DayOfWeek == DayOfWeek.Sunday)
                        return false;
                    break;
                case "SATURDAY":
                    if (appointmentDate.DayOfWeek != DayOfWeek.Saturday)
                        return false;
                    break;
                case "SUNDAY":
                    if (appointmentDate.DayOfWeek != DayOfWeek.Sunday)
                        return false;
                    break;
            }

            return true;
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected async void cpAddAppointment_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                string serviceId = Convert.ToString(cmbAddAppointmentService.Value);
                string accountTypeId = Convert.ToString(cmbAddAppointmentAccountType.Value);
                string includedDay = Convert.ToString(cmbAddAppointmentIncludedDay.Value);
                int noOfSlots = Convert.ToInt32(seAddAppointmentSlots.Value);
                DateTime appointmentDateFrom = Convert.ToDateTime(deAddAppointmentFrom.Value);
                DateTime appointmentDateTo = Convert.ToDateTime(deAddAppointmentTo.Value);
                DateTime businessHourFrom = teAddAppointmentBusinessHourFrom.DateTime;
                DateTime businessHourTo = teAddAppointmentBusinessHourTo.DateTime;
                DateTime timePeriod = teAddAppointmentTimePeriod.DateTime;
                List<DateTime> googleHolidays = await GetGoogleHolidaysAsync();
                int appointmentsAddedCount = 0;

                foreach (string officeId in Convert.ToString(tbAddAppointmentOffice.Value).Split(','))
                {
                    List<Holiday> localHolidays = await HolidayRepository.GetAllByOfficeIdAsync(officeId);

                    List<Appointment> generatedAppointments = (serviceId == string.Empty) ? await AppointmentRepository.GetAllByOfficeIdAccountTypeIdAppointmentDateFromAndAppointmentDateToAsync(officeId, accountTypeId, appointmentDateFrom, appointmentDateTo) : await AppointmentRepository.GetAllByOfficeIdServiceIdAccountTypeIdAppointmentDateFromAndAppointmentDateToAsync(officeId, serviceId, accountTypeId, appointmentDateFrom, appointmentDateTo);

                    for (DateTime currentAppointmentDate = appointmentDateFrom; currentAppointmentDate <= appointmentDateTo; currentAppointmentDate = currentAppointmentDate.AddDays(1))
                    {
                        if (!IsValidDay(includedDay, currentAppointmentDate))
                            continue;

                        bool isGoogleHoliday = googleHolidays.Exists(gh => gh.Date == currentAppointmentDate);
                        bool isLocalHoliday = localHolidays.Exists(lh => lh.HOLIDAY_DATE == currentAppointmentDate);
                        if (isGoogleHoliday || isLocalHoliday)
                            continue;

                        for (DateTime currentAppointmentDateDay = currentAppointmentDate.AddHours(businessHourFrom.Hour).AddMinutes(businessHourFrom.Minute); currentAppointmentDateDay <= currentAppointmentDate.AddHours(businessHourTo.Hour).AddMinutes(businessHourTo.Minute); currentAppointmentDateDay = currentAppointmentDateDay.AddHours(timePeriod.Hour).AddMinutes(timePeriod.Minute))
                        {
                            bool isAlreadyExist = generatedAppointments.Exists(a => a.APPOINTMENT_DATE == currentAppointmentDateDay);

                            if (isAlreadyExist)
                                continue;

                            string appointmentId = Guid.NewGuid().ToString("N").ToUpper();

                            var model = new Appointment
                            {
                                APPOINTMENT_ID = appointmentId,
                                SERVICE_ID = serviceId,
                                ACCOUNT_TYPE_ID = accountTypeId,
                                OFFICE_ID = officeId,
                                SLOTS = noOfSlots,
                                APPOINTMENT_DATE = currentAppointmentDateDay
                            };
                            var appointmentLog = new AppointmentLog
                            {
                                APPOINTMENT_ID = appointmentId,
                                USER_ID = Convert.ToString(Session["USER_ID"]),
                                USER_FULLNAME = Convert.ToString(Session["FULLNAME"]),
                                ACTION_TAKEN = $"CREATED NEW {noOfSlots} SLOTS FOR APPOINTMENT DATE: {currentAppointmentDateDay}"
                            };
                            await AppointmentRepository.InsertAsync(model);
                            await AppointmentLogRepository.InsertAsync(appointmentLog);
                            appointmentsAddedCount++;
                        }
                    }
                }
                lblAddAppointmentMessage.CssClass = "green-text";
                lblAddAppointmentMessage.Text = $@"{appointmentsAddedCount} appointments successfully inserted!";
            }
            catch (Exception exception)
            {
                lblAddAppointmentMessage.CssClass = "red-text";
                lblAddAppointmentMessage.Text = @"Error occurred, please contact system administrator";
            }

            lblAddAppointmentMessage.ClientVisible = true;
        }

        protected async void cpAddSlots_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                string serviceId = Convert.ToString(cmbAddSlotsService.Value);
                string accountTypeId = Convert.ToString(cmbAddSlotsAccountType.Value);
                int noOfSlots = Convert.ToInt32(seAddSlotsNoOfSlots.Value);
                DateTime appointmentFrom = Convert.ToDateTime(deAddSlotsAppointmentFrom.Value);
                DateTime appointmentTo = Convert.ToDateTime(deAddSlotsAppointmentTo.Value);
                DateTime businessHourFrom = teAddSlotsBusinessHourFrom.DateTime;
                DateTime businessHourTo = teAddSlotsBusinessHourTo.DateTime;
                int updatedAppointmentsCount = 0;

                foreach (string officeId in Convert.ToString(tbAddSlotsOffice.Value).Split(','))
                {
                    List<Appointment> generatedAppointments = (serviceId == string.Empty) ? await AppointmentRepository.GetAllByOfficeIdAccountTypeIdAppointmentDateFromAndAppointmentDateToAsync(officeId, accountTypeId, appointmentFrom, appointmentTo) : await AppointmentRepository.GetAllByOfficeIdServiceIdAccountTypeIdAppointmentDateFromAndAppointmentDateToAsync(officeId, serviceId, accountTypeId, appointmentFrom, appointmentTo);

                    foreach (Appointment appointment in generatedAppointments)
                    {
                        DateTime appointmentDate = appointment.APPOINTMENT_DATE;

                        if (appointmentDate < appointmentDate.Date.AddHours(businessHourFrom.Hour).AddMinutes(businessHourFrom.Minute) || appointmentDate > appointmentDate.Date.AddHours(businessHourTo.Hour).AddMinutes(businessHourTo.Minute))
                            continue;

                        appointment.SLOTS += noOfSlots;

                        var appointmentLog = new AppointmentLog
                        {
                            APPOINTMENT_ID = appointment.APPOINTMENT_ID,
                            USER_ID = Convert.ToString(Session["USER_ID"]),
                            USER_FULLNAME = Convert.ToString(Session["FULLNAME"]),
                            ACTION_TAKEN = $"INCREASED {noOfSlots} SLOTS FOR APPOINTMENT DATE: {appointmentDate}"
                        };

                        await AppointmentRepository.UpdateAsync(appointment);
                        await AppointmentLogRepository.InsertAsync(appointmentLog);
                        updatedAppointmentsCount++;
                    }
                    lblAddSlotsMessage.CssClass = "green-text";
                    lblAddSlotsMessage.Text = $@"{updatedAppointmentsCount} appointments successfully updated!";
                }
            }
            catch (Exception exception)
            {
                lblAddSlotsMessage.CssClass = "red-text";
                lblAddSlotsMessage.Text = @"Error occurred, please contact system administrator";
            }

            lblAddSlotsMessage.ClientVisible = true;
        }
    }
}
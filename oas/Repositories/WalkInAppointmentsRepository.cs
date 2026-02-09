using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class WalkInAppointmentsRepository : BaseRepository
    {
        public static async Task InsertAsync(Oas.Domain.Models.WalkInAppointments model)
        {
            await WithConnection(async connection => await connection.ExecuteAsync(
                "INSERT INTO WALK_IN_APPOINTMENTS (ID, ACCOUNT_TYPE_ID, OFFICE_ID, SERVICE_ID, APPOINTMENT_DATE, FULL_NAME, GENDER, MOBILE_NO, EMAIL_ADDRESS, RESIDENTIAL_ADDRESS) VALUES (:ID, :ACCOUNT_TYPE_ID, :OFFICE_ID, :SERVICE_ID, :APPOINTMENT_DATE, UPPER(:FULL_NAME), :GENDER, :MOBILE_NO, :EMAIL_ADDRESS, UPPER(:RESIDENTIAL_ADDRESS))",
                model));
        }

        public static async Task<IEnumerable<Oas.Domain.Models.WalkInAppointments>> GetAllByAppointmentDateFromAndAppointmentDateToAsync(DateTime appointmentDateFrom, DateTime appointmentDateTo)
        {
            return await WithConnection(async connection => await connection.QueryAsync<Oas.Domain.Models.WalkInAppointments>(
                "SELECT * FROM WALK_IN_APPOINTMENTS WHERE TRUNC(APPOINTMENT_DATE) >= TRUNC(:APPOINTMENT_DATE_FROM) AND TRUNC(APPOINTMENT_DATE) <= TRUNC(:APPOINTMENT_DATE_TO)",
                new { APPOINTMENT_DATE_FROM = appointmentDateFrom, APPOINTMENT_DATE_TO = appointmentDateTo }));
        }
    }
}
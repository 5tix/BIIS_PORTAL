using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class AppointmentRepository : BaseRepository
    {
        public static async Task IncrementSlotsByAppointmentIdAsync(string appointmentId)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "UPDATE APPOINTMENTS SET SLOTS = SLOTS + 1 WHERE APPOINTMENT_ID = :APPOINTMENT_ID",
                    new { APPOINTMENT_ID = appointmentId }));
        }

        public static async Task DeleteByAppointmentIdAsync(string appointmentId)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "UPDATE APPOINTMENTS SET IS_DELETED = 1 WHERE APPOINTMENT_ID = :APPOINTMENT_ID",
                    new { APPOINTMENT_ID = appointmentId }));
        }

        public static async Task UpdateAsync(Oas.Domain.Models.Appointment model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "UPDATE APPOINTMENTS SET SLOTS = :SLOTS WHERE APPOINTMENT_ID = :APPOINTMENT_ID", model));
        }

        public static async Task InsertAsync(Oas.Domain.Models.Appointment model)
        {
            await WithConnection(async connection => await connection.ExecuteAsync("INSERT INTO APPOINTMENTS (APPOINTMENT_ID, SERVICE_ID, OFFICE_ID, SLOTS, APPOINTMENT_DATE, ACCOUNT_TYPE_ID) VALUES (:APPOINTMENT_ID, :SERVICE_ID, :OFFICE_ID, :SLOTS, :APPOINTMENT_DATE, :ACCOUNT_TYPE_ID)", model));
        }

        public static async Task<Oas.Domain.Models.Appointment> GetByServiceIdOfficeIdAppointmentDateAndAccountTypeIdAsync(
            string serviceId, string officeId, DateTime appointmentDate, string accountTypeId)
        {
            return await WithConnection(async connection => await connection.QueryFirstOrDefaultAsync<Oas.Domain.Models.Appointment>(
                "SELECT * FROM APPOINTMENTS WHERE SERVICE_ID = :SERVICE_ID AND OFFICE_ID = :OFFICE_ID AND APPOINTMENT_DATE = :APPOINTMENT_DATE AND ACCOUNT_TYPE_ID = :ACCOUNT_TYPE_ID",
                new
                {
                    SERVICE_ID = serviceId,
                    OFFICE_ID = officeId,
                    APPOINTMENT_DATE = appointmentDate,
                    ACCOUNT_TYPE_ID = accountTypeId
                }));
        }

        public static async Task<List<Oas.Domain.Models.Appointment>> GetAllByOfficeIdServiceIdAccountTypeIdAppointmentDateFromAndAppointmentDateToAsync(string officeId, string serviceId, string accountTypeId, DateTime appointmentDateFrom, DateTime appointmentDateTo)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Appointment> appointments = await connection.QueryAsync<Oas.Domain.Models.Appointment>(
                    "SELECT A.*, A.APPOINTMENT_DATE AS APPOINTMENT_DATE_STR FROM APPOINTMENTS A WHERE A.OFFICE_ID = :OFFICE_ID AND A.SERVICE_ID = :SERVICE_ID AND TRUNC(A.APPOINTMENT_DATE) >= TRUNC(:APPOINTMENT_DATE_FROM) AND TRUNC(A.APPOINTMENT_DATE) <= TRUNC(:APPOINTMENT_DATE_TO) AND A.ACCOUNT_TYPE_ID = :ACCOUNT_TYPE_ID AND A.IS_DELETED = 0", new { OFFICE_ID = officeId, SERVICE_ID = serviceId, ACCOUNT_TYPE_ID = accountTypeId, APPOINTMENT_DATE_FROM = appointmentDateFrom, APPOINTMENT_DATE_TO = appointmentDateTo });
                return appointments.ToList();
            });
        }

        public static async Task<List<Oas.Domain.Models.Appointment>> GetAllByOfficeIdAccountTypeIdAppointmentDateFromAndAppointmentDateToAsync(string officeId, string accountTypeId, DateTime appointmentDateFrom, DateTime appointmentDateTo)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Appointment> appointments = await connection.QueryAsync<Oas.Domain.Models.Appointment>(
                    "SELECT A.*, A.APPOINTMENT_DATE AS APPOINTMENT_DATE_STR FROM APPOINTMENTS A WHERE A.OFFICE_ID = :OFFICE_ID AND SERVICE_ID IS NULL AND TRUNC(A.APPOINTMENT_DATE) >= TRUNC(:APPOINTMENT_DATE_FROM) AND TRUNC(A.APPOINTMENT_DATE) <= TRUNC(:APPOINTMENT_DATE_TO) AND A.ACCOUNT_TYPE_ID = :ACCOUNT_TYPE_ID AND A.IS_DELETED = 0", new { OFFICE_ID = officeId, ACCOUNT_TYPE_ID = accountTypeId, APPOINTMENT_DATE_FROM = appointmentDateFrom, APPOINTMENT_DATE_TO = appointmentDateTo });
                return appointments.ToList();
            });
        }

        public static async Task<List<Oas.Domain.Models.Appointment>> GetAllByOfficeIdAndAccountTypeIdAsync(string officeId, string accountTypeId)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Appointment> appointments = await connection.QueryAsync<Oas.Domain.Models.Appointment>("SELECT A.*, A.APPOINTMENT_DATE AS APPOINTMENT_DATE_STR FROM APPOINTMENTS A WHERE A.OFFICE_ID = :OFFICE_ID AND A.SERVICE_ID IS NULL AND TRUNC(A.APPOINTMENT_DATE) >= TRUNC(SYSDATE) AND A.ACCOUNT_TYPE_ID = :ACCOUNT_TYPE_ID AND A.IS_DELETED = 0", new { OFFICE_ID = officeId, ACCOUNT_TYPE_ID = accountTypeId });
                return appointments.ToList();
            });
        }

        public static async Task<List<Oas.Domain.Models.Appointment>> GetAllByOfficeIdServiceIdAndAccountTypeIdAsync(string officeId, string serviceId, string accountTypeId)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Appointment> appointments = await connection.QueryAsync<Oas.Domain.Models.Appointment>(
                    "SELECT A.*, A.APPOINTMENT_DATE AS APPOINTMENT_DATE_STR FROM APPOINTMENTS A WHERE A.OFFICE_ID = :OFFICE_ID AND A.SERVICE_ID = :SERVICE_ID AND TRUNC(A.APPOINTMENT_DATE) >= TRUNC(SYSDATE) AND A.ACCOUNT_TYPE_ID = :ACCOUNT_TYPE_ID AND A.IS_DELETED = 0", new { OFFICE_ID = officeId, SERVICE_ID = serviceId, ACCOUNT_TYPE_ID = accountTypeId });
                return appointments.ToList();
            });
        }
    }
}
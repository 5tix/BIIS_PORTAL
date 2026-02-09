using Dapper;
using Oas.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class AppointmentLogRepository : BaseRepository
    {
        public static async Task InsertAsync(AppointmentLog model)
        {
            await WithConnection(async connection => await connection.ExecuteAsync("INSERT INTO APPOINTMENTS_LOGS (APPOINTMENT_ID, USER_ID, USER_FULLNAME, ACTION_TAKEN) VALUES (:APPOINTMENT_ID, :USER_ID, :USER_FULLNAME, UPPER(:ACTION_TAKEN))", model));
        }
    }
}
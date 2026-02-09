using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class WalkInAppointmentsLogsRepository : BaseRepository
    {
        public static async Task InsertAsync(Oas.Domain.Models.WalkInAppointmentsLogs model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "INSERT INTO WALK_IN_APPOINTMENTS_LOGS (WIA_ID, USER_ID, ACTION) VALUES (:WIA_ID, :USER_ID, :ACTION)",
                    model));
        }
    }
}
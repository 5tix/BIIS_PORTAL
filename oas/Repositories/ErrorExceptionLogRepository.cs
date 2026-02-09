using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class ErrorExceptionLogRepository : BaseRepository
    {
        public static async Task InsertAsync(Oas.Domain.Models.ErrorExceptionLog model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "INSERT INTO ERROR_EXCEPTION_LOGS (EMAIL_ADDRESS, EXCEPTION_MESSAGE, ERROR_MESSAGE) VALUES (:EMAIL_ADDRESS, UPPER(:EXCEPTION_MESSAGE), UPPER(:ERROR_MESSAGE))",
                    model));
        }
    }
}
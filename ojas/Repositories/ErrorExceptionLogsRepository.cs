using BI_Ojas.Models.Models;
using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.ojas.Repositories
{
    public class ErrorExceptionLogsRepository : BaseRepository
    {
        public static async Task<int> InsertAsync(ErrorExceptionLogs model)
        {
            return await WithConnectionAsync(async connection =>
                await connection.ExecuteAsync(
                    "INSERT INTO ERROR_EXCEPTION_LOGS (EXCEPTION_STRING, EXCEPTION_MESSAGE, CREATED_BY, CREATED_AT) VALUES (:EXCEPTION_STRING, :EXCEPTION_MESSAGE, :CREATED_BY, :CREATED_AT)",
                    model));
        }
    }
}
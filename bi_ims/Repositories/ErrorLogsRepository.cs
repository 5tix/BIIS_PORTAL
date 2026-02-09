using System.Threading.Tasks;
using BIIS_PORTAL.bi_ims.Models;
using Dapper;

namespace BIIS_PORTAL.bi_ims.Repositories
{
    public class ErrorLogsRepository : BaseRepository
    {
        public static async Task InsertAsync(ErrorLogs model)
        {
            await WithConnectionAsync(async connection => await connection.ExecuteAsync("INSERT INTO ERROR_LOGS (EXCEPTION_STRING, EXCEPTION_MESSAGE, CREATED_AT) VALUES (:EXCEPTION_STRING, :EXCEPTION_MESSAGE, :CREATED_AT)", model));
        }
    }
}
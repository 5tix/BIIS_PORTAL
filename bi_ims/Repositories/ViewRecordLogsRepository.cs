using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using BIIS_PORTAL.bi_ims.Models;
using Dapper;

namespace BIIS_PORTAL.bi_ims.Repositories
{
    public class ViewRecordLogsRepository : BaseRepository
    {
        public static async Task InsertAsync(ViewRecordLogs model)
        {
            await WithConnectionAsync(async connection => await connection.ExecuteAsync("INSERT INTO VIEW_RECORD_LOGS (ISSUANCE_ID, USER_ID, FULLNAME, ACTION, DATE_CREATED) VALUES (:ISSUANCE_ID, :USER_ID, :FULLNAME, :ACTION, :DATE_CREATED)", model));
        }

        public static async Task<IEnumerable<ViewRecordLogs>> GetAllAsync(string issuanceId)
        {
            return await WithConnectionAsync(async connection =>
                await connection.QueryAsync<ViewRecordLogs>(
                    "SELECT * FROM VIEW_RECORD_LOGS WHERE ISSUANCE_ID = :ISSUANCE_ID AND IS_DELETED = 0",
                    new { ISSUANCE_ID = issuanceId }));
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using BIIS_PORTAL.bi_ims.Models;
using Dapper;

namespace BIIS_PORTAL.bi_ims.Repositories
{
    public class ModifyRecordLogsRepository : BaseRepository
    {
        public static async Task InsertAsync(ModifyRecordLogs model)
        {
            await WithConnectionAsync(async connection => await connection.ExecuteAsync(
                "INSERT INTO MODIFY_RECORD_LOGS (ISSUANCE_ID, USER_ID, FULLNAME, ACTION, OLD_VALUES, NEW_VALUES, DATE_CREATED) VALUES (:ISSUANCE_ID, :USER_ID, :FULLNAME, :ACTION, :OLD_VALUES, :NEW_VALUES, :DATE_CREATED)",
                model));
        }
    }
}
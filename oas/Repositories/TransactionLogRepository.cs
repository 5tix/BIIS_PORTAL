using Dapper;
using Oas.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class TransactionLogRepository : BaseRepository
    {
        public static async Task InsertAsync(TransactionLog model)
        {
            await WithConnection(async connection => await connection.ExecuteAsync("INSERT INTO TRANSACTIONS_LOGS (TRANSACTION_ID, USER_ID, USER_FULLNAME, ACTION_TAKEN) VALUES (:TRANSACTION_ID, :USER_ID, :USER_FULLNAME, UPPER(:ACTION_TAKEN))", model));
        }
    }
}
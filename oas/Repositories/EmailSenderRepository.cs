using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class EmailSenderRepository : BaseRepository
    {
        public static async Task<List<Oas.Domain.Models.EmailSender>> GetAllAsync()
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.EmailSender> emailSenders = await connection.QueryAsync<Oas.Domain.Models.EmailSender>("SELECT * FROM EMAIL_SENDER WHERE IS_DELETED = 0 ORDER BY PRIORITY");
                return emailSenders.ToList();
            });
        }
    }
}
using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class WebsiteUrlRepository : BaseRepository
    {
        public static async Task<string> GetActiveUrlAsync()
        {
            return await WithConnection(async connection =>
                await connection.ExecuteScalarAsync<string>("SELECT URL FROM WEBSITE_URL WHERE IS_ACTIVE = 1"));
        }
    }
}
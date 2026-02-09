using BI_Ojas.Models.Models;
using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.ojas.Repositories
{
    public class OjaFileRepository : BaseRepository
    {
        public static async Task<OjaFile> GetAsync(string id)
        {
            return await WithConnectionAsync(async connection =>
                await connection.QueryFirstOrDefaultAsync<OjaFile>(
                    "SELECT * FROM OJA_FILE WHERE ID = :ID", new { ID = id }));
        }


        public static async Task<List<OjaFile>> GetAllByApplicIdAsync(string applicId)
        {
            return await WithConnectionAsync(async connection =>
            {
                IEnumerable<OjaFile> ojaFileLists = await connection.QueryAsync<OjaFile>(
                    "SELECT * FROM OJA_FILE WHERE APPLIC_ID = :APPLIC_ID AND DELETED_AT IS NULL", new { APPLIC_ID = applicId });
                return ojaFileLists.ToList();
            });
        }
    }
}
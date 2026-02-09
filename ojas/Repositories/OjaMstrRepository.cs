using BI_Ojas.Models.Models;
using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.ojas.Repositories
{
    public class OjaMstrRepository : BaseRepository
    {
        public static async Task<List<BIIS_PORTAL.ojas.Models.OjaMstr>> GetAllByWhereInApplicIdsAndRequirementAsync(string[] applicIds, string requirement)
        {
            return await WithConnectionAsync(async connection =>
            {
                IEnumerable<BIIS_PORTAL.ojas.Models.OjaMstr> ojaMasterList = await connection.QueryAsync<BIIS_PORTAL.ojas.Models.OjaMstr, OjaFile, BIIS_PORTAL.ojas.Models.OjaMstr>(
                    "SELECT * FROM OJA_MSTR A INNER JOIN OJA_FILE B ON A.APPLIC_ID = B.APPLIC_ID WHERE A.APPLIC_ID IN :APPLIC_ID AND A.DELETED_AT IS NULL AND B.NAME = :NAME",
                    (ojaMstr, ojaFile) =>
                    {
                        ojaMstr.OjaFile = ojaFile;
                        return ojaMstr;
                    }, new { APPLIC_ID = applicIds, NAME = requirement }, splitOn: "APPLIC_ID,ID");
                return ojaMasterList.ToList();
            });
        }

        public static async Task<List<BIIS_PORTAL.ojas.Models.OjaMstr>> GetAllAsync()
        {
            return await WithConnectionAsync(async connection =>
            {
                IEnumerable<BIIS_PORTAL.ojas.Models.OjaMstr> ojaMasterList = await connection.QueryAsync<BIIS_PORTAL.ojas.Models.OjaMstr, LkPhProvince, LkPhCityMun, BIIS_PORTAL.ojas.Models.OjaMstr>("SELECT * FROM OJA_MSTR A INNER JOIN LK_PH_PROVINCE B ON A.PLACE_OF_BIRTH_PROVCODE = B.PROVCODE INNER JOIN LK_PH_CITY_MUN C ON A.PLACE_OF_BIRTH_CITYMUNCODE = C.CITYMUNCODE WHERE A.DELETED_AT IS NULL",
                    (ojaMstr, lkPhProvince, lkPhCityMun) =>
                    {
                        ojaMstr.LkPhProvince = lkPhProvince;
                        ojaMstr.LkPhCityMun = lkPhCityMun;
                        return ojaMstr;
                    }, splitOn: "APPLIC_ID,ID,ID");
                return ojaMasterList.ToList();
            });
        }

        public static async Task<BIIS_PORTAL.ojas.Models.OjaMstr> GetAsync(string id)
        {
            return await WithConnectionAsync(async connection => await connection.QueryFirstOrDefaultAsync<BIIS_PORTAL.ojas.Models.OjaMstr>(
                "SELECT * FROM OJA_MSTR WHERE APPLIC_ID = :APPLIC_ID", new { APPLIC_ID = id }));
        }
    }
}
using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class OfficeRepository : BaseRepository
    {
        public static async Task DeleteByOfficeIdAsync(string officeId)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync("UPDATE OFFICES SET IS_DELETED = 1 WHERE OFFICE_ID = :OFFICE_ID",
                    new { OFFICE_ID = officeId }));
        }

        public static async Task InsertAsync(Oas.Domain.Models.Office model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "INSERT INTO OFFICES (LOCATION_CODE, OFFICE_NAME, ADDRESS, MAX_BUSINESS_DAYS) VALUES (UPPER(:LOCATION_CODE), UPPER(:OFFICE_NAME), UPPER(:ADDRESS), :MAX_BUSINESS_DAYS)", model));
        }

        public static async Task UpdateAsync(Oas.Domain.Models.Office model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "UPDATE OFFICES SET LOCATION_CODE = UPPER(:LOCATION_CODE), OFFICE_NAME = UPPER(:OFFICE_NAME), ADDRESS = UPPER(:ADDRESS) WHERE OFFICE_ID = :OFFICE_ID",
                    model));
        }

        public static async Task<Oas.Domain.Models.Office> GetByOfficeIdAsync(string officeId)
        {
            return await WithConnection(async connection =>
                await connection.QuerySingleOrDefaultAsync<Oas.Domain.Models.Office>("SELECT * FROM OFFICES WHERE OFFICE_ID = :OFFICE_ID",
                    new { OFFICE_ID = officeId }));
        }

        public static async Task<List<Oas.Domain.Models.Office>> GetAllAsync()
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Office> offices =
                    await connection.QueryAsync<Oas.Domain.Models.Office>(
                        "SELECT * FROM OFFICES WHERE IS_DELETED = 0 ORDER BY OFFICE_NAME");
                return offices.ToList();
            });
        }
    }
}
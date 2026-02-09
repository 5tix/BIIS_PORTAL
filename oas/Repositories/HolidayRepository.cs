using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class HolidayRepository : BaseRepository
    {
        public static async Task<List<Oas.Domain.Models.Holiday>> GetAllByOfficeIdAsync(string officeId)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Holiday> holidays =
                    await connection.QueryAsync<Oas.Domain.Models.Holiday>("SELECT * FROM HOLIDAYS WHERE OFFICE_ID = :OFFICE_ID AND IS_DELETED = 0", new { OFFICE_ID = officeId });
                return holidays.ToList();
            });
        }
    }
}
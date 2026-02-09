using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class ServiceRepository : BaseRepository
    {
        public static async Task DeleteByServiceIdAsync(string serviceId)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync("UPDATE SERVICES SET IS_DELETED = 1 WHERE SERVICE_ID = :SERVICE_ID",
                    new { SERVICE_ID = serviceId }));
        }

        public static async Task InsertAsync(Oas.Domain.Models.Service model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "INSERT INTO SERVICES (APPLIC_CODE, SERVICE_NAME, SERVICE_LOCATION) VALUES (UPPER(:APPLIC_CODE), UPPER(:SERVICE_NAME), UPPER(:SERVICE_LOCATION))",
                    model));
        }

        public static async Task UpdateAsync(Oas.Domain.Models.Service model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "UPDATE SERVICES SET APPLIC_CODE = UPPER(:APPLIC_CODE), SERVICE_NAME = UPPER(:SERVICE_NAME), SERVICE_LOCATION = UPPER(:SERVICE_LOCATION) WHERE SERVICE_ID = :SERVICE_ID",
                    model));
        }

        public static async Task<Oas.Domain.Models.Service> GetByServiceIdAsync(string serviceId)
        {
            return await WithConnection(async connection =>
                await connection.QuerySingleOrDefaultAsync<Oas.Domain.Models.Service>("SELECT * FROM SERVICES WHERE SERVICE_ID = :SERVICE_ID",
                    new { SERVICE_ID = serviceId }));
        }


        public static async Task<List<Oas.Domain.Models.Service>> GetAllAsync()
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Service> services =
                    await connection.QueryAsync<Oas.Domain.Models.Service>(
                        "SELECT * FROM SERVICES WHERE IS_DELETED = 0 ORDER BY SERVICE_NAME");
                return services.ToList();
            });
        }

        public static async Task<List<Oas.Domain.Models.Service>> GetAllNotExistsByOfficeIdAsync(string officeId)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Service> services = await connection.QueryAsync<Oas.Domain.Models.Service>(
                    "SELECT * FROM SERVICES WHERE NOT EXISTS (SELECT * FROM OFFICE_SERVICES WHERE SERVICES.SERVICE_ID = OFFICE_SERVICES.SERVICE_ID AND OFFICE_SERVICES.OFFICE_ID = :OFFICE_ID AND OFFICE_SERVICES.ACCOUNT_TYPE_ID = 'B1CA787A913C4D42B9BC732CC6F994ED')",
                    new { OFFICE_ID = officeId });
                return services.ToList();
            });
        }

        public static async Task<List<Oas.Domain.Models.Service>> GetAllByOfficeIdAsync(string officeId)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Service> services =
                    await connection.QueryAsync<Oas.Domain.Models.Service>(
                        "SELECT * FROM SERVICES A INNER JOIN OFFICE_SERVICES B ON A.SERVICE_ID = B.SERVICE_ID WHERE B.OFFICE_ID = :OFFICE_ID AND A.IS_DELETED = 0 ORDER BY A.SERVICE_NAME", new { OFFICE_ID = officeId });
                return services.ToList();
            });
        }
    }
}
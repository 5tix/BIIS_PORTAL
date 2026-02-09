using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class OfficeServiceRepository : BaseRepository
    {
        public static async Task<Oas.Domain.Models.OfficeService> GetByOfficeIdServiceIdAndAccountTypeIdAsync(string officeId, string serviceId, string accountTypeId)
        {
            return await WithConnection(async connection => await connection.QuerySingleOrDefaultAsync<Oas.Domain.Models.OfficeService>(
                "SELECT * FROM OFFICE_SERVICES WHERE OFFICE_ID = :OFFICE_ID AND SERVICE_ID = :SERVICE_ID AND ACCOUNT_TYPE_ID = :ACCOUNT_TYPE_ID",
                new { OFFICE_ID = officeId, SERVICE_ID = serviceId, ACCOUNT_TYPE_ID = accountTypeId }));
        }

        public static async Task DeleteByIdAsync(string id)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync("DELETE FROM OFFICE_SERVICES WHERE ID = :ID", new { ID = id }));
        }

        public static async Task<List<Oas.Domain.Models.OfficeService>> GetAllByOfficeIdAsync(string officeId)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.OfficeService> officeServices =
                    await connection.QueryAsync<Oas.Domain.Models.OfficeService, Oas.Domain.Models.Office, Oas.Domain.Models.Service, Oas.Domain.Models.AccountType, Oas.Domain.Models.OfficeService>("SELECT * FROM OFFICE_SERVICES A INNER JOIN OFFICES B ON A.OFFICE_ID = B.OFFICE_ID INNER JOIN SERVICES C ON A.SERVICE_ID = C.SERVICE_ID INNER JOIN ACCOUNT_TYPE D ON A.ACCOUNT_TYPE_ID = D.ACCOUNT_TYPE_ID WHERE A.OFFICE_ID = :OFFICE_ID AND B.IS_DELETED = 0 AND C.IS_DELETED = 0 AND D.IS_DELETED = 0",
                        (officeService, office, service, accountType) =>
                        {
                            officeService.Office = office;
                            officeService.Service = service;
                            officeService.AccountType = accountType;
                            return officeService;
                        }, new { OFFICE_ID = officeId }, splitOn: "OFFICE_ID,SERVICE_ID,ACCOUNT_TYPE_ID");
                return officeServices.ToList();
            });
        }

        public static async Task BulkInsertAsync(List<Oas.Domain.Models.OfficeService> model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "INSERT INTO OFFICE_SERVICES (OFFICE_ID, SERVICE_ID, ACCOUNT_TYPE_ID, HAS_SPECIFIC_SLOTS) VALUES (:OFFICE_ID, :SERVICE_ID, :ACCOUNT_TYPE_ID, :HAS_SPECIFIC_SLOTS)",
                    model));
        }

        public static async Task<bool> IsRecordExistAsync(Oas.Domain.Models.OfficeService model)
        {
            return await WithConnection(async connection => await connection.ExecuteScalarAsync<bool>(
                "SELECT COUNT(1) FROM OFFICE_SERVICES WHERE OFFICE_ID = :OFFICE_ID AND SERVICE_ID = :SERVICE_ID AND ACCOUNT_TYPE_ID = :ACCOUNT_TYPE_ID AND HAS_SPECIFIC_SLOTS = :HAS_SPECIFIC_SLOTS",
                model));
        }
    }
}
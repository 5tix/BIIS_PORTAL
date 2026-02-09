using Dapper;
using Oas.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class CancelledTransactionRepository : BaseRepository
    {
        public static async Task InsertAsync(Oas.Domain.Models.CancelledTransaction model)
        {
            await WithConnection(async connection => await connection.ExecuteAsync("INSERT INTO CANCELLED_TRANSACTIONS (REFERENCE_NO, USER_ID, OFFICE_ID, SERVICE_ID, APPOINTMENT_DATE_FROM, APPOINTMENT_DATE_TO, REMARKS) VALUES (:REFERENCE_NO, :USER_ID, :OFFICE_ID, :SERVICE_ID, :APPOINTMENT_DATE_FROM, :APPOINTMENT_DATE_TO, UPPER(:REMARKS))", model));
        }

        public static async Task<List<Oas.Domain.Models.CancelledTransaction>> GetAllAsync()
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.CancelledTransaction> cancelledTransactions = await connection.QueryAsync<Oas.Domain.Models.CancelledTransaction, Oas.Domain.Models.User, Oas.Domain.Models.AccountType, Oas.Domain.Models.ProfileInformation, Oas.Domain.Models.Office, Oas.Domain.Models.Service, Oas.Domain.Models.CancelledTransaction>("SELECT * FROM CANCELLED_TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN ACCOUNT_TYPE C ON B.ACCOUNT_TYPE_ID = C.ACCOUNT_TYPE_ID INNER JOIN PROFILE_INFORMATION D ON B.ID = D.USER_ID INNER JOIN OFFICES E ON A.OFFICE_ID = E.OFFICE_ID INNER JOIN SERVICES F ON A.SERVICE_ID = F.SERVICE_ID", (cancelledAppointment, user, accountType, profileInformation, office, service) =>
                {
                    cancelledAppointment.User = user;
                    cancelledAppointment.User.AccountType = accountType;
                    cancelledAppointment.User.ProfileInformation = profileInformation;
                    cancelledAppointment.Office = office;
                    cancelledAppointment.Service = service;
                    return cancelledAppointment;
                }, splitOn: "ID,ACCOUNT_TYPE_ID,PROFILE_ID,OFFICE_ID,SERVICE_ID");
                return cancelledTransactions.ToList();
            });
        }
    }
}
using Dapper;
using Dapper.Oracle;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class TransactionRepository : BaseRepository
    {
        public static async Task UpdateAsync(Oas.Domain.Models.Transaction model)
        {
            await WithConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("APPOINTMENT_ID", model.APPOINTMENT_ID, OracleMappingType.Varchar2);
                parameters.Add("APPOINTMENT_DATE", model.APPOINTMENT_DATE, OracleMappingType.Date);
                parameters.Add("STATUS_ID", model.STATUS_ID, OracleMappingType.Varchar2);
                parameters.Add("IS_ADMITTED", model.IS_ADMITTED, OracleMappingType.Byte);
                parameters.Add("TRANSACTION_ID", model.TRANSACTION_ID, OracleMappingType.Varchar2);
                return await connection.ExecuteAsync("UPDATE TRANSACTIONS SET APPOINTMENT_ID = :APPOINTMENT_ID, APPOINTMENT_DATE = :APPOINTMENT_DATE, STATUS_ID = :STATUS_ID, IS_ADMITTED = :IS_ADMITTED WHERE TRANSACTION_ID = :TRANSACTION_ID", parameters);
            });
        }

        public static async Task<Oas.Domain.Models.Transaction> GetByTransactionIdAsync(string transactionId)
        {
            return await WithConnection(async connection =>
            {
                var result =
                    await connection
                        .QueryAsync<Oas.Domain.Models.Transaction, Oas.Domain.Models.User, Oas.Domain.Models.AccountType, Oas.Domain.Models.ProfileInformation, Oas.Domain.Models.Office, Oas.Domain.Models.Service, Oas.Domain.Models.Transaction>(
                            "SELECT A.*, A.APPOINTMENT_DATE APPOINTMENT_DATE_STR, A.DATE_CREATED DATE_CREATED_STR, B.*, C.*, D.*, E.*, F.* FROM TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN ACCOUNT_TYPE C ON B.ACCOUNT_TYPE_ID = C.ACCOUNT_TYPE_ID INNER JOIN PROFILE_INFORMATION D ON B.ID = D.USER_ID INNER JOIN OFFICES E ON A.OFFICE_ID = E.OFFICE_ID INNER JOIN SERVICES F ON A.SERVICE_ID = F.SERVICE_ID WHERE A.TRANSACTION_ID = :TRANSACTION_ID",
                            (transaction, user, accountType, profileInformation, office, service) =>
                            {
                                transaction.User = user;
                                transaction.User.AccountType = accountType;
                                transaction.User.ProfileInformation = profileInformation;
                                transaction.Office = office;
                                transaction.Service = service;
                                return transaction;
                            }, new { TRANSACTION_ID = transactionId }, splitOn: "ID,ACCOUNT_TYPE_ID,PROFILE_ID,OFFICE_ID,SERVICE_ID");

                return result.SingleOrDefault();
            });
        }

        public static async Task<Oas.Domain.Models.Transaction> GetByReferenceNoAsync(string referenceNo)
        {
            return await WithConnection(async connection =>
            {
                var result =
                    await connection
                        .QueryAsync<Oas.Domain.Models.Transaction, Oas.Domain.Models.User, Oas.Domain.Models.AccountType, Oas.Domain.Models.ProfileInformation, Oas.Domain.Models.Office, Oas.Domain.Models.Service, Oas.Domain.Models.Transaction>(
                            "SELECT A.*, A.APPOINTMENT_DATE APPOINTMENT_DATE_STR, B.*, C.*, D.*, E.*, F.* FROM TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN ACCOUNT_TYPE C ON B.ACCOUNT_TYPE_ID = C.ACCOUNT_TYPE_ID INNER JOIN PROFILE_INFORMATION D ON B.ID = D.USER_ID INNER JOIN OFFICES E ON A.OFFICE_ID = E.OFFICE_ID INNER JOIN SERVICES F ON A.SERVICE_ID = F.SERVICE_ID WHERE A.REFERENCE_NO = :REFERENCE_NO",
                            (transaction, user, accountType, profileInformation, office, service) =>
                            {
                                transaction.User = user;
                                transaction.User.AccountType = accountType;
                                transaction.User.ProfileInformation = profileInformation;
                                transaction.Office = office;
                                transaction.Service = service;
                                return transaction;
                            }, new { REFERENCE_NO = referenceNo }, splitOn: "ID,ACCOUNT_TYPE_ID,PROFILE_ID,OFFICE_ID,SERVICE_ID");
                return result.SingleOrDefault();
            });
        }

        public static async Task<List<Oas.Domain.Models.Transaction>> GetAllAsync()
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Transaction> transactions =
                    await connection
                        .QueryAsync<Oas.Domain.Models.Transaction, Oas.Domain.Models.User, Oas.Domain.Models.ProfileInformation, Oas.Domain.Models.Service, Oas.Domain.Models.Office, Oas.Domain.Models.AppStatus, Oas.Domain.Models.Transaction>("SELECT * FROM TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN PROFILE_INFORMATION C ON A.USER_ID = C.USER_ID INNER JOIN SERVICES D ON A.SERVICE_ID = D.SERVICE_ID INNER JOIN OFFICES E ON A.OFFICE_ID = E.OFFICE_ID INNER JOIN APP_STATUS F ON A.STATUS_ID = F.ID",
                            (transaction, user, profileInformation, service, office, appStatus) =>
                            {
                                transaction.User = user;
                                transaction.User.ProfileInformation = profileInformation;
                                transaction.Service = service;
                                transaction.Office = office;
                                transaction.AppStatus = appStatus;
                                return transaction;
                            }, splitOn: "ID,PROFILE_ID,SERVICE_ID,OFFICE_ID,ID");
                return transactions.ToList();
            });
        }

        public static async Task<List<Oas.Domain.Models.Transaction>> GetAllByUserIdAsync(string userId)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Transaction> transactions =
                    await connection.QueryAsync<Oas.Domain.Models.Transaction, Oas.Domain.Models.Office, Oas.Domain.Models.Service, Oas.Domain.Models.AppStatus, Oas.Domain.Models.Transaction>(
                        "SELECT * FROM TRANSACTIONS A INNER JOIN OFFICES B ON A.OFFICE_ID = B.OFFICE_ID INNER JOIN SERVICES C ON A.SERVICE_ID = C.SERVICE_ID INNER JOIN APP_STATUS D ON A.STATUS_ID = D.ID WHERE A.USER_ID = :USER_ID",
                        (transaction, office, service, appStatus) =>
                        {
                            transaction.Office = office;
                            transaction.Service = service;
                            transaction.AppStatus = appStatus;
                            return transaction;
                        }, new { USER_ID = userId }, splitOn: "OFFICE_ID,SERVICE_ID,ID");
                return transactions.ToList();
            });
        }

        public static async Task<List<Oas.Domain.Models.Transaction>> FilterAllByAccountTypeIdServiceIdOfficeIdDateCreatedFromAndDateCreatedToAsync(string accountTypeId, string serviceId, string officeId, DateTime dateCreatedFrom, DateTime dateCreatedTo)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Transaction> transactions =
                    await connection
                        .QueryAsync<Oas.Domain.Models.Transaction, Oas.Domain.Models.User, Oas.Domain.Models.ProfileInformation, Oas.Domain.Models.Service, Oas.Domain.Models.Office, Oas.Domain.Models.AppStatus, Oas.Domain.Models.Transaction>("SELECT * FROM TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN PROFILE_INFORMATION C ON A.USER_ID = C.USER_ID INNER JOIN SERVICES D ON A.SERVICE_ID = D.SERVICE_ID INNER JOIN OFFICES E ON A.OFFICE_ID = E.OFFICE_ID INNER JOIN APP_STATUS F ON A.STATUS_ID = F.ID WHERE B.ACCOUNT_TYPE_ID = :ACCOUNT_TYPE_ID AND A.SERVICE_ID LIKE :SERVICE_ID AND A.OFFICE_ID LIKE :OFFICE_ID AND A.DATE_CREATED BETWEEN :DATE_CREATED_FROM AND :DATE_CREATED_TO AND A.STATUS_ID != :CANCELLED",
                            (transaction, user, profileInformation, service, office, appStatus) =>
                            {
                                transaction.User = user;
                                transaction.User.ProfileInformation = profileInformation;
                                transaction.Service = service;
                                transaction.Office = office;
                                transaction.AppStatus = appStatus;
                                return transaction;
                            }, new { ACCOUNT_TYPE_ID = accountTypeId, SERVICE_ID = $"%{serviceId}%", OFFICE_ID = $"%{officeId}%", DATE_CREATED_FROM = dateCreatedFrom, DATE_CREATED_TO = dateCreatedTo, CANCELLED = Oas.Domain.GlobalFields.AppStatus.Cancelled }, splitOn: "ID,PROFILE_ID,SERVICE_ID,OFFICE_ID,ID");
                return transactions.ToList();
            });
        }

        public static async Task<IEnumerable<Oas.Domain.Models.Transaction>> GetAllByAppointmentDateFromAndAppointmentDateToAsync(DateTime appointmentDateFrom, DateTime appointmentDateTo)
        {
            return await WithConnection(async connection =>
                await connection.QueryAsync<Oas.Domain.Models.Transaction, Oas.Domain.Models.User, Oas.Domain.Models.ProfileInformation, Oas.Domain.Models.Transaction>(
                    "SELECT * FROM TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN PROFILE_INFORMATION C ON A.USER_ID = C.USER_ID WHERE A.STATUS_ID != '0' AND A.IS_DELETED = 0 AND TRUNC(A.APPOINTMENT_DATE) >= TRUNC(:APPOINTMENT_DATE_FROM) AND TRUNC(A.APPOINTMENT_DATE) <= TRUNC(:APPOINTMENT_DATE_TO)",
                    (transaction, user, profileInformation) =>
                    {
                        transaction.User = user;
                        transaction.User.ProfileInformation = profileInformation;
                        return transaction;
                    }, new { APPOINTMENT_DATE_FROM = appointmentDateFrom, APPOINTMENT_DATE_TO = appointmentDateTo }, splitOn: "ID,PROFILE_ID"));
        }

        public static async Task<List<Oas.Domain.Models.Transaction>> GetAllByOfficeIdAndAppointmentDate(string officeId, DateTime appointmentDate)
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.Transaction> transactions = await connection.QueryAsync<Oas.Domain.Models.Transaction, Oas.Domain.Models.User, Oas.Domain.Models.ProfileInformation, Oas.Domain.Models.Transaction>(
                    "SELECT * FROM TRANSACTIONS A INNER JOIN USERS B ON A.USER_ID = B.ID INNER JOIN PROFILE_INFORMATION C ON B.ID = C.USER_ID WHERE A.OFFICE_ID = :OFFICE_ID AND TRUNC(A.APPOINTMENT_DATE) = :APPOINTMENT_DATE AND A.STATUS_ID != :CANCELLED AND A.STATUS_ID != :INACTIVE AND A.STATUS_ID != :FOR_RELEASING AND A.IS_DELETED = 0",
                    (transaction, user, profileInformation) =>
                    {
                        transaction.User = user;
                        transaction.User.ProfileInformation = profileInformation;
                        return transaction;
                    }, new { OFFICE_ID = officeId, APPOINTMENT_DATE = appointmentDate, CANCELLED = Oas.Domain.GlobalFields.AppStatus.Cancelled, INACTIVE = Oas.Domain.GlobalFields.AppStatus.Inactive, FOR_RELEASING = Oas.Domain.GlobalFields.AppStatus.ForReleasing }, splitOn: "ID,PROFILE_ID");
                return transactions.ToList();
            });
        }
    }
}
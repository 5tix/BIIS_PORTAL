using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Threading.Tasks;
using Dapper;
using Dapper.Oracle;
using Oracle.ManagedDataAccess.Client;
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Helper;
using System.Data;
using BIIS_PORTAL.bi_bsi.Model;

namespace BIIS_PORTAL.bi_bsi.Services
{
    public class RecordsService : Transaction, IRecordsCommand
    {
        private static ApplicationStatusModel status;
        private static ServiceModel service;

        public RecordsService()
        {
            status = new ApplicationStatusModel();
            service = new ServiceModel();
        }
        public async Task<IEnumerable<APIRecordsModel>> GetRecordsInformationAsync(string primaryStatus, string optionalStatus = null)
        {
            return await dbConnection.QueryAsync<APIRecordsModel>(sql: "SELECT APPLICATIONS.ID ,APPLICATIONS.TRANSACTION_CODE, APPLICATIONS.REFERENCE_NO , " +
                "APPLICATION_STATUS.STATUS_DESC , APPLICATIONS.REMARKS , SERVICES.SERVICE_NAME ,APPLICATIONS.SERVICE_ID , APPLICATIONS.DATE_CREATED ,PRINCIPALS.FIRST_NAME , " +
                "PRINCIPALS.MIDDLE_NAME ,PRINCIPALS.LAST_NAME FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID " +
                "INNER JOIN PRINCIPALS ON PRINCIPALS.APPLICATION_ID =  APPLICATIONS.ID INNER JOIN SERVICES ON APPLICATIONS.SERVICE_ID = SERVICES.SERVICE_ID " +
                "WHERE APPLICATIONS.IS_DELETED = '0' AND ((APPLICATIONS.APP_STATUS_ID = :PRIMARYSTATUS) OR (APPLICATIONS.APP_STATUS_ID = :OPTIONALSTATUS)) " +
                "AND (APPLICATIONS.SERVICE_ID = :SERVICE_ID) ORDER BY APPLICATIONS.APP_STATUS_ID ASC , APPLICATIONS.DATE_CREATED DESC", 
                param: new { PRIMARYSTATUS = primaryStatus, OPTIONALSTATUS = optionalStatus, SERVICE_ID = service.Issuance });
        }
        public void Dispose()
        {
            throw new NotImplementedException();
        }
    }
}
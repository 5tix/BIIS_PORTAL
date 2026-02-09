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
    public class IssuanceService : Transaction , IIssuanceCommand
    {
        private static ApplicationStatusModel status;
        private static ServiceModel service = new ServiceModel();

        public IssuanceService() {
            status = new ApplicationStatusModel();
        }
        public async Task<IEnumerable<IssuanceModel>> GetIssuanceInformationAsync(string status, string status1)
        {
            return await dbConnection.QueryAsync<IssuanceModel>(sql: "SELECT APPLICATIONS.ID ,APPLICATIONS.TRANSACTION_CODE, APPLICATIONS.REFERENCE_NO , APPLICATION_STATUS.STATUS_DESC , APPLICATIONS.REMARKS , SERVICES.SERVICE_NAME ,APPLICATIONS.SERVICE_ID , APPLICATIONS.DATE_CREATED FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID INNER JOIN SERVICES ON APPLICATIONS.SERVICE_ID = SERVICES.SERVICE_ID  WHERE APPLICATIONS.IS_DELETED = '0' AND ((APPLICATIONS.APP_STATUS_ID = :ESTATUS) OR (APPLICATIONS.APP_STATUS_ID = :CSTATUS)) AND (APPLICATIONS.SERVICE_ID = :SERVICE_ID) ORDER BY APPLICATIONS.DATE_CREATED DESC", param: new {ESTATUS = status, CSTATUS = status1, SERVICE_ID = service.Issuance });
        }
        public async Task<IEnumerable<IssuanceInformationModel>> GetIssuanceRecordsAsync(string applicationID) {

            return await dbConnection.QueryAsync<IssuanceInformationModel>(sql: "SELECT PRINCIPALS.FIRST_NAME , PRINCIPALS.MIDDLE_NAME ,PRINCIPALS.LAST_NAME, ISSUANCE_INFO.STATUS FROM PRINCIPALS INNER JOIN ISSUANCE_INFO ON PRINCIPALS.APPLICATION_ID = ISSUANCE_INFO.APPLICATION_ID WHERE (PRINCIPALS.APPLICATION_ID = :ID)", param: new { ID = applicationID });
        }
        public async Task<IEnumerable<IssuanceInformationModel>> GetRecordsInformation(string recordsID) {
            return await dbConnection.QueryAsync<IssuanceInformationModel>(sql: "SELECT ISSUANCE_INFO.* , APPLICATION_STATUS.STATUS_DESC FROM ISSUANCE_INFO INNER JOIN APPLICATION_STATUS ON ISSUANCE_INFO.STATUS = APPLICATION_STATUS.ID WHERE (APPLICATION_ID = :ID)", param: new { ID = recordsID });
        }
        public async Task<IEnumerable<IssuanceFileModel>> GetRecordsAttachment(string recordsID)
        {
            return await dbConnection.QueryAsync<IssuanceFileModel>(sql: "SELECT * FROM ISSUANCE_ATTACHMENT WHERE (APPLICATION_ID = :ID) ORDER BY DATE_CREATED DESC", param: new { ID = recordsID });
        }
        public void Dispose()
        {
            throw new NotImplementedException();
        }
    }
}
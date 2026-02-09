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
    public class EvaluationService : Transaction, IEvaluationCommand
    {
        public class UpdateImageClass
        {
            public string ID { get; set; }
            public byte[] FILE_BLOB { get; set; }
        }
        public enum DependentStatus
        {
            PENDING = 200,
            APPROVED = 201,
            RECOGNITION = 202
        }
        public void Dispose()
        {
            throw new NotImplementedException();
        }

        public async Task<UpdateImageClass> GetCurrentLatestImage(string imageID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<UpdateImageClass>("SELECT ID,FILE_BLOB FROM (SELECT ID, FILE_BLOB FROM PRINCIPAL_REQUIREMENTS " +
                "WHERE (REQUIREMENT_NAME = 'PICTURE' OR REQUIREMENT_NAME = 'COMPLIANCE PICTURE') " +
                "AND (APPLICATION_ID = :ID) ORDER BY DATE_CREATED DESC) WHERE RowNum <= 1", new { ID = imageID });
        }
        public async Task<int> UpdateLatestImage(UpdateImageClass updateClass)
        {
            return await dbConnection.ExecuteAsync("UPDATE PRINCIPAL_REQUIREMENTS SET FILE_BLOB = :FILE_BLOB WHERE (ID = :ID)", updateClass);
        }
        public async Task<IEnumerable<DocumentModel>> GetDocumentImageInformation(string applicationID)
        {
            return await dbConnection.QueryAsync<DocumentModel>(sql: "SELECT ID, FILE_BLOB , DATE_CREATED , REQUIREMENT_NAME FROM PRINCIPAL_REQUIREMENTS " +
                "WHERE (REQUIREMENT_NAME = 'PICTURE' OR REQUIREMENT_NAME = 'COMPLIANCE PICTURE') " +
                "AND (APPLICATION_ID = :ID) ORDER BY DATE_CREATED DESC", new { ID = applicationID });
        }
        public async Task<IEnumerable<DependentModel>> GetDependentInformation(string dependentID)
        {
            return await dbConnection.QueryAsync<DependentModel>("SELECT DEPENDENTS.*, COUNTRIES.SHORT_NAME , APPLICATION_STATUS.STATUS_DESC FROM DEPENDENTS " +
                "INNER JOIN COUNTRIES ON COUNTRIES.COUNTRY_ID = DEPENDENTS.CITIZENSHIP_ID INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = DEPENDENTS.STATUS WHERE (DEPENDENTS.ID = :ID)", new { ID = dependentID });
        }
        public async Task<UpdateImageClass> GetCurrentDependentLatestImage(string dependentID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<UpdateImageClass>("SELECT ID,FILE_BLOB FROM (SELECT ID, FILE_BLOB FROM DEPENDENT_REQUIREMENTS " +
                "WHERE (REQUIREMENT_NAME = 'PICTURE' OR REQUIREMENT_NAME = 'COMPLIANCE PICTURE') AND (DEPENDENT_ID = :ID) ORDER BY DATE_CREATED DESC) WHERE RowNum <= 1", new { ID = dependentID });
        }
        public async Task<int> UpdateLatestImageDependent(UpdateImageClass updateclass)
        {
            return await dbConnection.ExecuteAsync("UPDATE DEPENDENT_REQUIREMENTS SET FILE_BLOB = :FILE_BLOB WHERE (ID = :ID)", updateclass);
        }
        public async Task<IEnumerable<DocumentModel>> GetDocumentImageDependentInformation(string applicationID)
        {
            return await dbConnection.QueryAsync<DocumentModel>(sql: "SELECT ID, FILE_BLOB , DATE_CREATED , REQUIREMENT_NAME FROM DEPENDENT_REQUIREMENTS " +
                "WHERE (REQUIREMENT_NAME = 'PICTURE' OR REQUIREMENT_NAME = 'COMPLIANCE PICTURE') AND (DEPENDENT_ID = :ID) ORDER BY DATE_CREATED DESC", new { ID = applicationID });
        }
        public async Task<int> UpdateDependentInformation(DependentModel dependentModel)
        {
            return await dbConnection.ExecuteAsync(sql: "UPDATE DEPENDENTS SET FIRST_NAME = :FIRST_NAME , MIDDLE_NAME = :MIDDLE_NAME , LAST_NAME = :LAST_NAME ," +
                "DOB = :DOB , GENDER = :GENDER , CIVIL_STATUS = :CIVIL_STATUS , CITIZENSHIP_ID = :CITIZENSHIP_ID , BIRTH_PLACE = :BIRTH_PLACE ," +
                "RESIDENTIAL_ADDRESS = :RESIDENTIAL_ADDRESS ,PASSPORT_NO = :PASSPORT_NO, PASSPORT_ISSUANCE_DATE = :PASSPORT_ISSUANCE_DATE , " +
                "PASSPORT_ISSUANCE_PLACE = :PASSPORT_ISSUANCE_PLACE , FATHER_NAME = :FATHER_NAME , MOTHER_NAME = :MOTHER_NAME WHERE (ID = :ID)", param: dependentModel);
        }
        public async Task<int> UpdateDependentStatus(DependentStatus dependentStatus, string ID)
        {
            return await dbConnection.ExecuteAsync("UPDATE DEPENDENTS SET STATUS = :STATUS WHERE (ID = :ID)", new { STATUS = dependentStatus, ID = ID });
        }
        public async Task<int> DependentApprovedAcount(string ID = null)
        {
            return await dbConnection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM DEPENDENTS WHERE STATUS = '201'");
        }
        public async Task<IEnumerable<CashApplicationModel>> GetDependentApplicID(string applicationID)
        {
            return await dbConnection.QueryAsync<CashApplicationModel>(sql: "SELECT CASH_CODE FROM DEPENDENTS WHERE (APPLICATION_ID = :ID) AND STATUS != '202'", param: new { ID = applicationID });
        }
        public async Task<IEnumerable<CashApplicationModel>> GetCashCodeApplicID(string applicationID)
        {
            return await dbConnection.QueryAsync<CashApplicationModel>(sql: "SELECT CASH_CODE FROM PRINCIPALS WHERE (APPLICATION_ID = :APPLICATION_ID) UNION SELECT CASH_CODE FROM DEPENDENTS WHERE (APPLICATION_ID = :APPLICATION_ID) AND STATUS != '202'", new { APPLICATION_ID = applicationID });
        }
    }
}
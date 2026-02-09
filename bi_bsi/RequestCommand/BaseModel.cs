using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.IHandler;
using Z.Dapper.Plus;
using System.Net.Http;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using System.Net.NetworkInformation;

namespace BIIS_PORTAL.bi_bsi.RequestCommand
{
    public class BaseModel : Transaction
    {
        private static ApplicationCode _ApplicationCode;

        public BaseModel()
        {
            _ApplicationCode = new ApplicationCode();
        }

        public async Task<IEnumerable<ApplicationModel>> GetTransactionInformation(string Status, string Status2)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(ApplicationMain(), new { IS_DELETED = 0, ESTATUS = Status, CSTATUS = Status2 });
        }
        public async Task<IEnumerable<EmailModel>> GetEmailProviderAsync()
        {
            return await dbConnection.QueryAsync<EmailModel>(sql: "SELECT * FROM EMAIL_PROVIDER");
        }
        public async Task<IEnumerable<ApplicationModel>> GetTransactionForFileReceivingAsync(string Status)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(sql: "SELECT APPLICATIONS.ID, APPLICATIONS.TRANSACTION_CODE,APPLICATIONS.REFERENCE_NO, APPLICATION_STATUS.STATUS_DESC, SERVICES.SERVICE_NAME,APPLICATIONS.SERVICE_ID, APPLICATIONS.DATE_CREATED , FILE_INFO.DOCKET_NO, PRINCIPALS.FIRST_NAME , PRINCIPALS.MIDDLE_NAME ,PRINCIPALS.LAST_NAME FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID INNER JOIN SERVICES ON APPLICATIONS.SERVICE_ID = SERVICES.SERVICE_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = APPLICATIONS.ID INNER JOIN PRINCIPALS ON PRINCIPALS.APPLICATION_ID = APPLICATIONS.ID WHERE APPLICATIONS.IS_DELETED = 0  AND (APPLICATIONS.APP_STATUS_ID = :STATUS) AND FILE_INFO.ORDER_DRAFT IS NULL ORDER BY APPLICATIONS.DATE_CREATED DESC", new { STATUS = Status });
        }
        public async Task<IEnumerable<ApplicationModel>> GetTransactionForOathTaking(string Status)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(sql: "SELECT APPLICATIONS.ID, APPLICATIONS.TRANSACTION_CODE,APPLICATIONS.REFERENCE_NO, APPLICATION_STATUS.STATUS_DESC, APPLICATIONS.REMARKS, SERVICES.SERVICE_NAME,APPLICATIONS.SERVICE_ID, APPLICATIONS.DATE_CREATED, PRINCIPALS.FIRST_NAME , PRINCIPALS.MIDDLE_NAME ,PRINCIPALS.LAST_NAME, FILE_INFO.DOCKET_NO  FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID INNER JOIN SERVICES ON APPLICATIONS.SERVICE_ID = SERVICES.SERVICE_ID LEFT JOIN OFFICE_TRANSACTIONS ON APPLICATIONS.ID = OFFICE_TRANSACTIONS.APP_ID INNER JOIN PRINCIPALS ON APPLICATIONS.ID = PRINCIPALS.APPLICATION_ID LEFT JOIN FILE_INFO ON APPLICATIONS.ID = FILE_INFO.APP_ID  WHERE APPLICATIONS.IS_DELETED = 0  AND (APPLICATIONS.APP_STATUS_ID = :STATUS) AND OFFICE_TRANSACTIONS.APP_ID IS NULL ORDER BY APPLICATIONS.DATE_CREATED DESC", new { STATUS = Status });
        }
        public async Task<IEnumerable<ApplicationModel>> GetTransactionForReleasing(string Status)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(sql: "SELECT APPLICATIONS.ID, APPLICATIONS.TRANSACTION_CODE,APPLICATIONS.REFERENCE_NO, APPLICATION_STATUS.STATUS_DESC, APPLICATIONS.REMARKS, SERVICES.SERVICE_NAME,APPLICATIONS.SERVICE_ID, APPLICATIONS.DATE_CREATED, PRINCIPALS.FIRST_NAME , PRINCIPALS.MIDDLE_NAME ,PRINCIPALS.LAST_NAME, FILE_INFO.DOCKET_NO    FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID INNER JOIN SERVICES ON APPLICATIONS.SERVICE_ID = SERVICES.SERVICE_ID LEFT JOIN OFFICE_TRANSACTIONS ON APPLICATIONS.ID = OFFICE_TRANSACTIONS.APP_ID INNER JOIN PRINCIPALS ON APPLICATIONS.ID = PRINCIPALS.APPLICATION_ID LEFT JOIN FILE_INFO ON APPLICATIONS.ID = FILE_INFO.APP_ID WHERE APPLICATIONS.IS_DELETED = 0  AND (APPLICATIONS.APP_STATUS_ID = :STATUS) AND OFFICE_TRANSACTIONS.APP_ID IS NOT NULL ORDER BY APPLICATIONS.DATE_CREATED DESC", new { STATUS = Status });
        }
        public async Task<IEnumerable<ApplicationModel>> GetAllTransactionInformation()
        {
            return await dbConnection.QueryAsync<ApplicationModel>(AllApplication());
        }
        public async Task<IEnumerable<ApplicationModel>> GetFormalTransactionInformation(string Status)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(GetFormatlInformationApplication(), new { STATUS = Status });
        }
        public async Task<IEnumerable<ApplicationModel>> GetAllFormalInformationAsync()
        {
            return await dbConnection.QueryAsync<ApplicationModel>(GetAllFormalInformation());
        }
        public async Task<IEnumerable<ApplicationModel>> GetAppointmentInformation(string Status, string Status2)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(sql: GetAppointmentInformationQ(), param: new { IS_DELETED = 0, ESTATUS = Status, CSTATUS = Status2 });
        }
        public async Task<IEnumerable<ApplicationModel>> GetReleasingAppointment(string Status)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(sql: "SELECT APPLICATIONS.ID , APPLICATIONS.REFERENCE_NO , APPLICATION_STATUS.STATUS_DESC , APPLICATIONS.REMARKS , SERVICES.SERVICE_NAME ,APPLICATIONS.SERVICE_ID , APPLICATIONS.DATE_CREATED , OFFICE_TRANSACTIONS.APPOINTMENT_DATE FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID INNER JOIN SERVICES ON APPLICATIONS.SERVICE_ID = SERVICES.SERVICE_ID LEFT JOIN OFFICE_TRANSACTIONS ON APPLICATIONS.ID = OFFICE_TRANSACTIONS.APP_ID WHERE (APPLICATIONS.IS_DELETED = 0) AND (APPLICATIONS.APP_STATUS_ID = :STATUS) AND OFFICE_TRANSACTIONS.APP_ID IS NOT NULL", new { STATUS = Status });
        }
        public async Task<IEnumerable<ApplicationModel>> GetComlianceTransactionInformation(string Status, string Status2, string Status3, string Status4, string Status5)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(ApplicationCompliance(), new { IS_DELETED = 0, ASTATUS = Status, BSTATUS = Status2, CSTATUS = Status3, DSTATUS = Status4, COMSTATUS = Status5 });
        }
        public async Task<IEnumerable<ApplicationModel>> GetFileDocketNumberInformation(string Status)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(FIleDocketInformation(), new { STATUS = Status });
        }
        public async Task<IEnumerable<PrincipalModel>> GetPrincipalInformation(string PrincipalID)
        {
            return await dbConnection.QueryAsync<PrincipalModel>(PrincipalInformation(), new { APPLICANT_ID = PrincipalID });
        }
        public async Task<IEnumerable<DependentModel>> GetDependentInformation(string DependentID)
        {
            return await dbConnection.QueryAsync<DependentModel>(@DependentInformation(), new { PRINCIPAL_ID = DependentID });
        }
        public async Task<IEnumerable<DependentModel>> GetDependentInformationAsync(string ApplicationID)
        {
            return await dbConnection.QueryAsync<DependentModel>(sql: "SELECT * FROM DEPENDENTS WHERE (ID = :ID)", new { ID = ApplicationID });
        }
        public async Task<IEnumerable<DocumentModel>> GetDocumentInformation(string PrincipalFIleID)
        {
            return await dbConnection.QueryAsync<DocumentModel>(DocumentInformation(), new { PRINCIPAL_ID = PrincipalFIleID, REQUIREMENT_NAME = "COMPLIANCE" });
        }
        public async Task<IEnumerable<DocumentModel>> GetDocumentCompliedInformation(string PrincipalFIleID)
        {
            return await dbConnection.QueryAsync<DocumentModel>(DocumentCompliedInformation(), new { PRINCIPAL_ID = PrincipalFIleID });
        }
        public async Task<IEnumerable<DocumentModel>> GetDependentDocumentInformation(string DependentDocumentID)
        {
            return await dbConnection.QueryAsync<DocumentModel>(DocumentInformationDependent(), new { DEPENDENT_ID = DependentDocumentID, REQUIREMENT_NAME = "COMPLIANCE" });
        }
        public async Task<IEnumerable<DocumentModel>> GetDependentDocumentInformationCompliance(string DependentDocumentID)
        {
            return await dbConnection.QueryAsync<DocumentModel>(DocumentInformationDependentCompliance(), new { DEPENDENT_ID = DependentDocumentID });
        }
        public async Task<IEnumerable<ApplicationModel>> GetApplicationInformation(string ID)
        {
            return await dbConnection.QueryAsync<ApplicationModel>(ApplicationInformation(), new { ID = ID });
        }
        public async Task<IEnumerable<ApplicationActionModel>> GetApplicationAction(string ReferenceNO = "", int xcount = 10)
        {
            var query = string.Format("SELECT *  FROM (SELECT APP_ACTION.* , APPLICATIONS.REFERENCE_NO, BI_ASIS.EMP_INFO.FULLNAME FROM APP_ACTION INNER JOIN APPLICATIONS ON APP_ACTION.APP_ID = APPLICATIONS.ID INNER JOIN BI_ASIS.EMP_INFO ON BI_ASIS.EMP_INFO.USER_ID = APP_ACTION.USER_ID WHERE  APPLICATIONS.REFERENCE_NO LIKE '%{0}%' ORDER BY ACT_DATE DESC) WHERE ROWNUM <= {1}", ReferenceNO, xcount);
            return await dbConnection.QueryAsync<ApplicationActionModel>(query);
        }
        public async Task<IEnumerable<ItemFeeModel>> GetPrincipalFeeInformation()
        {
            return await dbConnection.QueryAsync<ItemFeeModel>("SELECT ITEM_FEE.ID, ITEM_FEE.ITEM_DESC , ITEM_FEE.ACCD, ITEM_FEE.FEE,ITEM_FEE.QTY FROM PRINCIPAL_FEE INNER JOIN ITEM_FEE ON PRINCIPAL_FEE.ITEM_ID = ITEM_FEE.ID");
        }
        public async Task<IEnumerable<ItemFeeModel>> GetIssuanceFeeInformation()
        {
            return await dbConnection.QueryAsync<ItemFeeModel>("SELECT ITEM_FEE.ID, ITEM_FEE.ITEM_DESC , ITEM_FEE.ACCD, ITEM_FEE.FEE,ITEM_FEE.QTY FROM ISSUANCE_FEE INNER JOIN ITEM_FEE ON ISSUANCE_FEE.ITEM_ID = ITEM_FEE.ID");
        }
        public async Task<IEnumerable<ItemFeeModel>> GetPaymentFeeInformation(string ID)
        {
            return await dbConnection.QueryAsync<ItemFeeModel>("SELECT ITEM_FEE.ID, ITEM_FEE.ITEM_DESC , ITEM_FEE.ACCD, ITEM_FEE.FEE,ITEM_FEE.QTY FROM APP_FEE INNER JOIN ITEM_FEE ON APP_FEE.ITEM_ID = ITEM_FEE.ID WHERE APP_FEE.APPLIC_ID = :ID", new { ID = ID });
        }
        public async Task<PrincipalModel> GetPrincipalBasicInformationAsync(string APPLIC_ID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<PrincipalModel>("SELECT * FROM PRINCIPALS WHERE (CASH_CODE = :CASH_CODE)", new { CASH_CODE = APPLIC_ID });
        }
        public async Task<PrincipalModel> GetDependentlBasicInformationAsync(string APPLIC_ID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<PrincipalModel>("SELECT * FROM DEPENDENTS WHERE (CASH_CODE = :CASH_CODE)", new { CASH_CODE = APPLIC_ID });
        }
        public async Task<PrincipalModel> GetDependentBasicInformationForOpsAsync(string APPLIC_ID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<PrincipalModel>("SELECT * FROM DEPENDENTS WHERE (CASH_CODE = :CASH_CODE)", new { CASH_CODE = APPLIC_ID });
        }
        public async Task<List<ItemFeeModel>> GetDependentFeeInformation()
        {
            return dbConnection.Query<ItemFeeModel>(GetDependentFee()).ToList();
        }
        public async Task<List<DependentModel>> GetDependentListInformation(string ApplicationID)
        {
            string query = "SELECT DEPENDENTS.ID FROM DEPENDENTS INNER JOIN PRINCIPALS ON PRINCIPALS.ID = DEPENDENTS.PRINCIPAL_ID INNER JOIN APPLICATIONS ON APPLICATIONS.ID = PRINCIPALS.APPLICATION_ID WHERE (APPLICATIONS.ID = :ID) AND DEPENDENTS.STATUS = '201'";
            return dbConnection.Query<DependentModel>(query, new { ID = ApplicationID }).ToList();
        }
        public EmailModel GetEmailProviderInformation()
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = GetEmailProvider();
                return connection.Query<EmailModel>(query, new { STATUS = "1" }).FirstOrDefault();
            }
        }
        public async Task<List<ItemFeeModel>> SelectTempBD()
        {
            using (IDbConnection connection = GetConnection())
                return connection.Query<ItemFeeModel>("SELECT * FROM ITEM_FEE").ToList();
        }
        public async Task InsertBulkApplicationFee(List<AppFeeModel> model)
        {
            await DapperConnection(async connection =>
            {
                return await connection.ExecuteAsync("INSERT INTO APP_FEE(APP_ID,ITEM_ID,APPLIC_ID,QTY) VALUES (:APP_ID ,:ITEM_ID,:APPLIC_ID,:QTY)", model);
            });
        }

        public async Task InsetFileInformation(FileInformationModel model)
        {
            using (IDbConnection connection = GetConnection())
            {
                model.DOCKET_NO = await _ApplicationCode.DocketNumber();
                model.CRR_NO = await _ApplicationCode.GetCrrNumber(model.APP_ID, model.DOCKET_NO);
                await connection.ExecuteAsync("INSERT INTO FILE_INFO(APP_ID ,CRR_NO,DOCKET_NO,BY_UID,BY_NAME) VALUES (:APP_ID,:CRR_NO ,:DOCKET_NO,:BY_UID,:BY_NAME)", model);
            }
        }
        public async Task<int> InsertApplicationAction(ApplicationActionModel model)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteAsync("INSERT INTO APP_ACTION(APP_ID ,IP_ADDRESS,USER_ID,ACT_TAKEN) VALUES (:APP_ID ,:IP_ADDRESS,:USER_ID,:ACT_TAKEN)", model);
            });
        }
        public async Task<int> InsertApplicationTransaction(UpdateAppointmentModel model)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteAsync("INSERT INTO OFFICE_TRANSACTIONS(APP_ID ,APPOINTMENT_DATE) VALUES (:APP_ID ,:APPOINTMENT_DATE)", model);
            });
        }
        public async Task<IEnumerable<OnlineAppointmentModel>> GetAppointmentAsync(string ServiceID, string OfficeID)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("OFFICE_ID", OfficeID, OracleMappingType.Varchar2);
                parameters.Add("SERVICE_ID", ServiceID, OracleMappingType.Varchar2);
                return await connection.QueryAsync<OnlineAppointmentModel>("SELECT APPOINTMENTS.*, APPOINTMENTS.APPOINTMENT_DATE AS APPOINTMENT_DATE_STR FROM BI_ESERVICES.APPOINTMENTS WHERE OFFICE_ID = :OFFICE_ID AND SERVICE_ID = :SERVICE_ID AND TRUNC(APPOINTMENT_DATE) >= TRUNC(SYSDATE) AND ACCOUNT_TYPE_ID = 'A4CF2D4D4AD948D6B6833CE7E1D9A0CC' AND IS_DELETED = 0 ORDER BY APPOINTMENT_DATE", parameters);
            });
        }
        public async Task<IEnumerable<AppointmentModel>> GetOfficeAppointmentAsync()
        {
            return await DapperConnection(async connection =>
            {
                return await connection.QueryAsync<AppointmentModel>("SELECT OFFICE_APPOINTMENTS.*, APPOINTMENT_DATE AS APPOINTMENT_DATE_STR FROM OFFICE_APPOINTMENTS WHERE TRUNC(APPOINTMENT_DATE) >= TRUNC(SYSDATE) AND IS_DELETED = 0 ORDER BY APPOINTMENT_DATE");
            });
        }
        public async Task<List<TimeLockModel>> GetTimeLockAsync()
        {
            using (IDbConnection connection = GetConnection())
                return connection.Query<TimeLockModel>("SELECT APP_LOCK.*, APPLICATIONS.TRANSACTION_CODE FROM APP_LOCK INNER JOIN APPLICATIONS ON APPLICATIONS.ID = APP_LOCK.APP_ID WHERE (APP_LOCK.IS_DELETED = 0) ORDER BY APP_LOCK.TIME_LOCK DESC").ToList();
        }
        public async Task<string> GetClientUserIDAsync(string EMAIL)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("USERNAME", EMAIL, OracleMappingType.Varchar2);
                return await connection.ExecuteScalarAsync<string>("SELECT ID FROM BI_ESERVICES.USERS WHERE (USERNAME = :USERNAME)", parameters);
            });
        }
        public async Task<DateTime> GetClientUserAppointmentDate(string ID)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ID, OracleMappingType.Varchar2);
                return await connection.ExecuteScalarAsync<DateTime>("SELECT APPOINTMENT_DATE FROM BI_ESERVICES.APPOINTMENTS WHERE (APPOINTMENT_ID = :ID)", parameters);
            });
        }
        public async Task<DateTime> GetClientReleasingAppointment(string ID)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ID, OracleMappingType.Varchar2);
                return await connection.ExecuteScalarAsync<DateTime>("SELECT APPOINTMENT_DATE FROM OFFICE_APPOINTMENTS WHERE (ID = :ID)", parameters);
            });
        }
        public async Task<DateTime> GetClientOfficeAppointmentDate(string ID)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ID, OracleMappingType.Varchar2);
                return await connection.ExecuteScalarAsync<DateTime>("SELECT APPOINTMENT_DATE FROM OFFICE_APPOINTMENTS WHERE (ID = :ID)", parameters);
            });
        }
        public async Task<TimeLockModel> GetEvaluatorAppLock(string ID)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ID, OracleMappingType.Varchar2);
                return await connection.QuerySingleOrDefaultAsync<TimeLockModel>("SELECT APP_ID , BY_NAME , TIME_LOCK FROM APP_LOCK WHERE (APP_ID = :ID) AND IS_DELETED = 0", parameters);
            });
        }
        public async Task<int> UpdateEvaluatorApplock(string ID)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ID, OracleMappingType.Varchar2);
                return await connection.ExecuteAsync("UPDATE APP_LOCK SET IS_DELETED = 1 WHERE (APP_ID = :ID)", parameters);
            });
        }
        public async Task<int> OverrideEvaluationTime(string ID)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteAsync("UPDATE APP_LOCK SET IS_DELETED = 1 WHERE (ID = :ID)", new { ID = ID });
            });
        }
        public async Task<DateTime> GetClientPreferedDate(string ID)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ID, OracleMappingType.Varchar2);
                return await connection.ExecuteScalarAsync<DateTime>("SELECT APPOINTMENT_DATE FROM BI_ESERVICES.TRANSACTIONS WHERE (REFERENCE_NO = (SELECT REFERENCE_NO FROM BIBSI_DB.APPLICATIONS WHERE (ID = :ID))) AND (STATUS_ID ='3' OR STATUS_ID ='4' OR STATUS_ID != '99')", parameters);
            });
        }
        public async Task<DateTime> GetLastUpdatedDate(string ID)
        {
            return await DapperConnection(async connection =>
            {
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ID, OracleMappingType.Varchar2);
                return await connection.ExecuteScalarAsync<DateTime>("SELECT ACT_DATE FROM APP_ACTION WHERE (APP_ID = :ID) ORDER BY ACT_DATE DESC", parameters);
            });
        }
        public async Task<int> InsertAppointmentAsync(AppointmentModel model)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteAsync("INSERT INTO OFFICE_APPOINTMENTS(SLOTS, APPOINTMENT_DATE) VALUES (:SLOTS , :APPOINTMENT_DATE)", model);
            });
        }
        public async Task<int> InsertAppointmentListAsync(List<AppointmentModel> model)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteAsync("INSERT INTO OFFICE_APPOINTMENTS(SLOTS, APPOINTMENT_DATE) VALUES (:SLOTS , :APPOINTMENT_DATE)", model);
            });
        }
        public async Task<int> InsertTimeLockInformationAsync(TimeLockModel model)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteAsync("INSERT INTO APP_LOCK(APP_ID, TIME_LOCK, BY_NAME, BY_UID) VALUES (:APP_ID, :TIME_LOCK, :BY_NAME, :BY_UID)", model);
            });
        }
        public async Task<IEnumerable<CashApplicationModel>> GetCashApplicationID(string ApplicationID)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.QueryAsync<CashApplicationModel>("SELECT CASH_CODE FROM PRINCIPALS WHERE (APPLICATION_ID = :APPLICATION_ID) UNION SELECT CASH_CODE FROM DEPENDENTS WHERE (APPLICATION_ID = :APPLICATION_ID) AND STATUS != '202'", new { APPLICATION_ID = ApplicationID });
            });
        }
        public async Task<IEnumerable<UpdateApplicationPaymentModel>> UpdateApplicationPaymentAsync()
        {
            return await DapperConnection(async connection =>
            {
                return await connection.QueryAsync<UpdateApplicationPaymentModel>("SELECT PRINCIPALS.CASH_CODE , APPLICATIONS.REFERENCE_NO FROM PRINCIPALS INNER JOIN APPLICATIONS ON PRINCIPALS.APPLICATION_ID = APPLICATIONS.ID WHERE APPLICATIONS.APP_STATUS_ID = '5' UNION SELECT DEPENDENTS.CASH_CODE , APPLICATIONS.REFERENCE_NO FROM DEPENDENTS INNER JOIN APPLICATIONS ON DEPENDENTS.APPLICATION_ID = APPLICATIONS.ID WHERE APPLICATIONS.APP_STATUS_ID = '5' ");
            });
        }
        public async Task<IEnumerable<ExportListModel>> GetClientsNameInformationAsync(string ApplicationID)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.QueryAsync<ExportListModel>("SELECT ID, FIRST_NAME , MIDDLE_NAME , LAST_NAME FROM PRINCIPALS WHERE (APPLICATION_ID = :APPLICATION_ID) UNION SELECT ID, FIRST_NAME , MIDDLE_NAME , LAST_NAME FROM DEPENDENTS WHERE (APPLICATION_ID = :APPLICATION_ID)", new { APPLICATION_ID = ApplicationID });
            });
        }

        public async Task<IEnumerable<CashApplicationModel>> GetDependentCashApplicationID(string ApplicationID)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.QueryAsync<CashApplicationModel>("SELECT CASH_CODE FROM DEPENDENTS WHERE (APPLICATION_ID = :APPLICATION_ID) AND STATUS !='202'", new { APPLICATION_ID = ApplicationID });
            });
        }
        public async Task<IEnumerable<ApplicationLogs>> GetApplicationView(string ApplicationID)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.QueryAsync<ApplicationLogs>(sql: "SELECT * FROM APP_LOGS WHERE (APP_ID = :APP_ID) ORDER BY BY_DATE DESC", param: new { APP_ID = ApplicationID });
            });
        }

        public async Task<int> GetIfTimeisValid(string ApplicationID, string UserID)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM APP_LOCK WHERE (APP_ID = :APP_ID) AND (BY_UID = :BY_UID) AND IS_DELETED = 0", new { APP_ID = ApplicationID, BY_UID = UserID });
            });
        }
        public async Task<int> isPrincipalorDependentAsync(string ApplicationID)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM PRINCIPALS WHERE (ID = :ID)", new { ID = ApplicationID });
            });
        }
        public async Task<byte[]> GetImageProfileAsync(string ID)
        {
            return await DapperConnection(async connection =>
            {
                return await connection.ExecuteScalarAsync<byte[]>("SELECT FILE_BLOB FROM (SELECT FILE_BLOB FROM PRINCIPAL_REQUIREMENTS WHERE (REQUIREMENT_NAME = 'PICTURE' OR REQUIREMENT_NAME = 'COMPLIANCE PICTURE') AND (APPLICATION_ID = :ID) ORDER BY DATE_CREATED DESC) WHERE RowNum <= 1", new { ID = ID });
            });
        }
        public async Task<MultipleQueryModel> ExportModelMultiQueryAsync(string personID, string ApplicationID)
        {
            var sql = "BEGIN OPEN :ResultA FOR SELECT APPLICATIONS.ID, APPLICATIONS.TRANSACTION_CODE, APPLICATIONS.REFERENCE_NO , APPLICATIONS.REMARKS , APPLICATIONS.DATE_CREATED , APPLICATION_STATUS.STATUS_DESC , APP_DETAILS.APP_NOTE , APP_DETAILS.EVALUATED_BY ,APP_DETAILS.REVIEWED_BY, APP_DETAILS.APPROVED_BY,SERVICES.SERVICE_NAME , APPOINTMENTS.APPOINTMENT_DATE FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID INNER JOIN APP_DETAILS ON APP_DETAILS.APP_ID = APPLICATIONS.ID INNER JOIN SERVICES ON SERVICES.SERVICE_ID = APPLICATIONS.SERVICE_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = APPLICATIONS.ID LEFT JOIN APPOINTMENTS ON APPOINTMENTS.APP_ID = APPLICATIONS.ID WHERE (APPLICATIONS.ID = :APP_ID);" +
                      "OPEN :ResultP FOR SELECT PRINCIPALS.ID , PRINCIPALS.APPLICATION_ID , PRINCIPALS.FIRST_NAME , PRINCIPALS.MIDDLE_NAME , PRINCIPALS.LAST_NAME , PRINCIPALS.ALIAS , PRINCIPALS.DOB , PRINCIPALS.GENDER ,PRINCIPALS.EMAIL_ADDRESS , PRINCIPALS.MOBILE_NO , PRINCIPALS.ADDRESS ,PRINCIPALS.FATHER_NAME ,PRINCIPALS.MOTHER_NAME , PRINCIPALS.BIRTH_PLACE ,PRINCIPALS.PASSPORT_NO , PRINCIPALS.PASSPORT_ISSUANCE_DATE , COUNTRIES.COUNTRY_NAME , FILE_INFO.CRR_NO , FILE_INFO.DOCKET_NO FROM PRINCIPALS LEFT JOIN COUNTRIES ON PRINCIPALS.PASSPORT_ISSUANCE_PLACE = COUNTRIES.COUNTRY_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = PRINCIPALS.APPLICATION_ID WHERE (PRINCIPALS.ID = :ID);" +
                      "END;";

            var dynParams = new OracleDynamicParametersCustom();
            dynParams.Add(":ResultA", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ResultP", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":APP_ID", OracleDbType.NVarchar2, ParameterDirection.Input, ApplicationID);
            dynParams.Add(":ID", OracleDbType.NVarchar2, ParameterDirection.Input, personID);

            using (IDbConnection connection = GetConnection())
            {
                var Multiple = new MultipleQueryModel();
                using (var multi = await connection.QueryMultipleAsync(sql, param: dynParams))
                {
                    var AppModelTask = multi.ReadAsync<ApplicationModel>();
                    var PriModelTask = multi.ReadAsync<ApplicationModel>();

                    var result = await Task.WhenAll(AppModelTask, PriModelTask);
                    Multiple.ApplicationInformation = result[0];
                    Multiple.PrincipalInformation = result[1];
                }
                return Multiple;
            }
        }
        public async Task<IEnumerable<ICardInformationModel>> GetApplicationAsync(PrincipalModel info)
        {
            var dataGrid = new List<ICardInformationModel>();

            if (!await PingAsync())
                return dataGrid;

            using (var client = new HttpClient())
            {
                client.BaseAddress = new Uri("http://172.15.0.128/icard-api/annual/search_name?");
                client.DefaultRequestHeaders.Accept.Clear();
                client.DefaultRequestHeaders.Accept.Add(new MediaTypeWithQualityHeaderValue("application/json"));
                var responce = await client.GetAsync(client.BaseAddress + info.AsJson);
                try
                {
                    if (responce.IsSuccessStatusCode)
                    {
                        var readResult = await responce.Content.ReadAsStringAsync();
                        var datalist = JsonConvert.DeserializeObject<ICardInformationModel>(readResult);
                        dataGrid.Add(datalist);
                        return dataGrid;
                    }
                }
                catch (Exception ex)
                {

                }
                return dataGrid;
            }
        }
        public async Task<bool> PingAsync()
        {
            var hostUrl = "172.15.0.128";
            Ping ping = new Ping();
            PingReply result = await ping.SendPingAsync(hostUrl);
            return result.Status == IPStatus.Success;
        }
        public async Task<MultipleQueryModel> GetMultipleAsyncInformation(string ID)
        {
            var sql = "BEGIN OPEN :ResultA FOR SELECT APPLICATIONS.ID, APPLICATIONS.TRANSACTION_CODE, APPLICATIONS.REFERENCE_NO , APPLICATIONS.REMARKS , APPLICATION_STATUS.STATUS_DESC ,APP_DETAILS.APP_NOTE , APP_DETAILS.EVALUATED_BY ,APP_DETAILS.REVIEWED_BY,APP_DETAILS.RECOMMENDED_BY, APP_DETAILS.APPROVED_BY,SERVICES.SERVICE_NAME , SERVICES.SERVICE_ID, FILE_INFO.DOCKET_NO , APPOINTMENTS.APPOINTMENT_DATE , OFFICE_TRANSACTIONS.APPOINTMENT_DATE AS OFFICE_APPOINTMENT_DATE FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID INNER JOIN APP_DETAILS ON APP_DETAILS.APP_ID = APPLICATIONS.ID INNER JOIN SERVICES ON SERVICES.SERVICE_ID = APPLICATIONS.SERVICE_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = APPLICATIONS.ID LEFT JOIN APPOINTMENTS ON APPOINTMENTS.APP_ID = APPLICATIONS.ID LEFT JOIN OFFICE_TRANSACTIONS ON OFFICE_TRANSACTIONS.APP_ID = APPLICATIONS.ID WHERE (APPLICATIONS.ID = :ID);" +
                            "OPEN :ResultP FOR SELECT PRINCIPALS.ID , PRINCIPALS.APPLICATION_ID , PRINCIPALS.FIRST_NAME , PRINCIPALS.MIDDLE_NAME , PRINCIPALS.LAST_NAME , PRINCIPALS.ALIAS , PRINCIPALS.DOB , PRINCIPALS.GENDER ,PRINCIPALS.EMAIL_ADDRESS , PRINCIPALS.MOBILE_NO , PRINCIPALS.ADDRESS ,PRINCIPALS.FATHER_NAME ,PRINCIPALS.MOTHER_NAME , PRINCIPALS.BIRTH_PLACE ,PRINCIPALS.PASSPORT_NO , PRINCIPALS.PASSPORT_ISSUANCE_DATE , COUNTRIES.COUNTRY_NAME , FILE_INFO.CRR_NO , FILE_INFO.DOCKET_NO FROM PRINCIPALS LEFT JOIN COUNTRIES ON PRINCIPALS.PASSPORT_ISSUANCE_PLACE = COUNTRIES.COUNTRY_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = PRINCIPALS.APPLICATION_ID WHERE (PRINCIPALS.APPLICATION_ID = :ID);" +
                      "END;";

            var dynParams = new OracleDynamicParametersCustom();
            dynParams.Add(":ResultA", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ResultP", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ID", OracleDbType.NVarchar2, ParameterDirection.Input, ID);

            using (IDbConnection connection = GetConnection())
            {
                var Multiple = new MultipleQueryModel();
                using (var multi = await connection.QueryMultipleAsync(sql, param: dynParams))
                {
                    var AppModelTask = multi.ReadAsync<ApplicationModel>();
                    var PriModelTask = multi.ReadAsync<ApplicationModel>();

                    var result = await Task.WhenAll(AppModelTask, PriModelTask);
                    Multiple.ApplicationInformation = result[0];
                    Multiple.PrincipalInformation = result[1];
                }
                return Multiple;
            }
        }
        public async Task<MultipleQueryModel> GetMultipleIssuanceAsyncInformation(string ID)
        {

            var sql = "BEGIN OPEN :ResultA FOR SELECT APPLICATIONS.ID, APPLICATIONS.TRANSACTION_CODE, APPLICATIONS.REFERENCE_NO , APPLICATIONS.REMARKS , APPLICATION_STATUS.STATUS_DESC ,APP_DETAILS.APP_NOTE , APP_DETAILS.EVALUATED_BY ,APP_DETAILS.REVIEWED_BY,APP_DETAILS.RECOMMENDED_BY, APP_DETAILS.APPROVED_BY,SERVICES.SERVICE_NAME , SERVICES.SERVICE_ID, FILE_INFO.DOCKET_NO , APPOINTMENTS.APPOINTMENT_DATE , OFFICE_TRANSACTIONS.APPOINTMENT_DATE AS OFFICE_APPOINTMENT_DATE FROM APPLICATIONS INNER JOIN APPLICATION_STATUS ON APPLICATION_STATUS.ID = APPLICATIONS.APP_STATUS_ID INNER JOIN APP_DETAILS ON APP_DETAILS.APP_ID = APPLICATIONS.ID INNER JOIN SERVICES ON SERVICES.SERVICE_ID = APPLICATIONS.SERVICE_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = APPLICATIONS.ID LEFT JOIN APPOINTMENTS ON APPOINTMENTS.APP_ID = APPLICATIONS.ID LEFT JOIN OFFICE_TRANSACTIONS ON OFFICE_TRANSACTIONS.APP_ID = APPLICATIONS.ID WHERE (APPLICATIONS.ID = :ID);" +
                            "OPEN :ResultP FOR SELECT PRINCIPALS.ID , PRINCIPALS.APPLICATION_ID , PRINCIPALS.FIRST_NAME , PRINCIPALS.MIDDLE_NAME , PRINCIPALS.LAST_NAME , PRINCIPALS.ALIAS , PRINCIPALS.DOB , PRINCIPALS.GENDER ,PRINCIPALS.EMAIL_ADDRESS , PRINCIPALS.MOBILE_NO , PRINCIPALS.ADDRESS ,PRINCIPALS.FATHER_NAME ,PRINCIPALS.MOTHER_NAME , PRINCIPALS.BIRTH_PLACE ,PRINCIPALS.PASSPORT_NO , PRINCIPALS.PASSPORT_ISSUANCE_DATE , COUNTRIES.COUNTRY_NAME , FILE_INFO.CRR_NO , FILE_INFO.DOCKET_NO , ISSUANCE.DATE_ORDER , ISSUANCE.DATE_OATH FROM PRINCIPALS LEFT JOIN COUNTRIES ON PRINCIPALS.PASSPORT_ISSUANCE_PLACE = COUNTRIES.COUNTRY_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = PRINCIPALS.APPLICATION_ID INNER JOIN ISSUANCE ON ISSUANCE.APPLICATION_ID = PRINCIPALS.APPLICATION_ID  WHERE (PRINCIPALS.APPLICATION_ID = :ID) ;" +
                      "END;";

            var dynParams = new OracleDynamicParametersCustom();
            dynParams.Add(":ResultA", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ResultP", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ID", OracleDbType.NVarchar2, ParameterDirection.Input, ID);

            using (IDbConnection connection = GetConnection())
            {
                var Multiple = new MultipleQueryModel();
                using (var multi = await connection.QueryMultipleAsync(sql, param: dynParams))
                {
                    var AppModelTask = multi.ReadAsync<IssuanceModel>();
                    var PriModelTask = multi.ReadAsync<IssuanceModel>();

                    var result = await Task.WhenAll(AppModelTask, PriModelTask);
                    Multiple.IssuanceApplicationInformation = result[0];
                    Multiple.IssuanceClientInformation = result[1];
                }
                return Multiple;
            }
        }
        public async Task<MultipleQueryModel> GetEditInformationAsync(string ID)
        {
            var sql = "BEGIN OPEN :ResultP FOR SELECT PRINCIPALS.ID , PRINCIPALS.APPLICATION_ID , PRINCIPALS.FIRST_NAME , PRINCIPALS.MIDDLE_NAME , PRINCIPALS.LAST_NAME , PRINCIPALS.ALIAS , PRINCIPALS.DOB , PRINCIPALS.GENDER ,PRINCIPALS.EMAIL_ADDRESS , PRINCIPALS.MOBILE_NO , PRINCIPALS.ADDRESS ,PRINCIPALS.FATHER_NAME ,PRINCIPALS.MOTHER_NAME , PRINCIPALS.BIRTH_PLACE ,PRINCIPALS.PASSPORT_NO , PRINCIPALS.PASSPORT_ISSUANCE_DATE , COUNTRIES.COUNTRY_NAME , FILE_INFO.CRR_NO , FILE_INFO.DOCKET_NO FROM PRINCIPALS LEFT JOIN COUNTRIES ON PRINCIPALS.PASSPORT_ISSUANCE_PLACE = COUNTRIES.COUNTRY_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = PRINCIPALS.APPLICATION_ID WHERE (PRINCIPALS.ID = :ID);" +
                            "OPEN :ResultD FOR SELECT DEPENDENTS.ID , DEPENDENTS.APPLICATION_ID , DEPENDENTS.FIRST_NAME , DEPENDENTS.MIDDLE_NAME , DEPENDENTS.LAST_NAME , DEPENDENTS.DOB , DEPENDENTS.GENDER ,DEPENDENTS.BIRTH_PLACE ,DEPENDENTS.PASSPORT_NO , DEPENDENTS.PASSPORT_ISSUANCE_DATE , COUNTRIES.COUNTRY_NAME , FILE_INFO.CRR_NO , FILE_INFO.DOCKET_NO FROM DEPENDENTS LEFT JOIN COUNTRIES ON DEPENDENTS.PASSPORT_ISSUANCE_PLACE = COUNTRIES.COUNTRY_ID LEFT JOIN FILE_INFO ON FILE_INFO.APP_ID = DEPENDENTS.APPLICATION_ID WHERE (DEPENDENTS.ID = :ID);" +
                      "END;";

            var dynParams = new OracleDynamicParametersCustom();
            dynParams.Add(":ResultP", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ResultD", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ID", OracleDbType.NVarchar2, ParameterDirection.Input, ID);

            using (IDbConnection connection = GetConnection())
            {
                var Multiple = new MultipleQueryModel();
                using (var multi = await connection.QueryMultipleAsync(sql, param: dynParams))
                {
                    var principalModel = multi.ReadAsync<ApplicationModel>();
                    var dependentModel = multi.ReadAsync<ApplicationModel>();

                    var result = await Task.WhenAll(principalModel, dependentModel);
                    Multiple.PrincipalInformation = result[0].Count() > 0 ? result[0] : result[1];
                }
                return Multiple;
            }
        }

        public async Task<MultipleQueryModel> GetTransactionInformation(string ID)
        {
            var sql = "BEGIN OPEN :ResultA FOR SELECT CASH_CODE FROM DEPENDENTS WHERE (ID = :ID);" +
                            "OPEN :ResultP FOR SELECT CASH_CODE FROM PRINCIPALS WHERE (ID = :ID);" +
                      "END;";

            var dynParams = new OracleDynamicParametersCustom();
            dynParams.Add(":ResultA", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ResultP", OracleDbType.RefCursor, ParameterDirection.Output);
            dynParams.Add(":ID", OracleDbType.NVarchar2, ParameterDirection.Input, ID);

            using (IDbConnection connection = GetConnection())
            {
                var Multiple = new MultipleQueryModel();
                using (var multi = await connection.QueryMultipleAsync(sql, param: dynParams))
                {
                    var Dependent = multi.ReadAsync<CashApplicationModel>();
                    var Principal = multi.ReadAsync<CashApplicationModel>();

                    var result = await Task.WhenAll(Dependent, Principal);

                    Multiple.TransactionCodeInformation = result[0].Count() > 0 ? result[0] : result[1];
                }
                return Multiple;
            }
        }
        public async Task UpdateTransactionCode(string ID, string oldID)
        {
            int xcount = 0;
            using (IDbConnection connection = GetConnection())
                xcount = await connection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM PRINCIPALS WHERE (CASH_CODE = :ID)", new { ID = oldID });

            using (IDbConnection connection = GetConnection())
                if (xcount > 0)
                    await connection.ExecuteAsync("UPDATE PRINCIPALS SET CASH_CODE = :oldID WHERE (CASH_CODE = :ID)", new { oldID = ID, ID = oldID });
                else
                    await connection.ExecuteAsync("UPDATE DEPENDENTS SET CASH_CODE = :oldID WHERE (CASH_CODE = :ID)", new { oldID = ID, ID = oldID });

            using (IDbConnection connection = GetConnection())
                await connection.ExecuteAsync("UPDATE APP_FEE SET APPLIC_ID = :oldID WHERE (APPLIC_ID = :ID)", new { oldID = ID, ID = oldID });
        }
        public async Task UpdatePaymentInformation(string ID)
        {
            using (IDbConnection connection = GetConnection())
            {
                connection.Open();
                using (var trans = connection.BeginTransaction())
                {
                    try
                    {
                        await connection.ExecuteAsync("UPDATE APPLICATIONS SET APP_STATUS_ID = '6' WHERE ID = (SELECT APPLICATION_ID FROM PRINCIPALS WHERE (CASH_CODE = :ID))", new { ID = ID });

                        await connection.ExecuteAsync("UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = '6' WHERE REFERENCE_NO = (SELECT REFERENCE_NO FROM APPLICATIONS INNER JOIN PRINCIPALS ON PRINCIPALS.APPLICATION_ID = APPLICATIONS.ID WHERE (PRINCIPALS.CASH_CODE = :ID)) AND STATUS_ID != '99'", new { ID = ID });

                        await Task.Run(() => trans.Commit());
                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();
                        trans.Dispose();
                    }
                }
            }
        }

        public async Task UpdatePersonalInformation(PrincipalModel model)
        {
            int xcount = 0;
            using (IDbConnection connection = GetConnection())
                xcount = await connection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM PRINCIPALS WHERE (ID = :ID)", new { ID = model.ID });


            using (IDbConnection connection = GetConnection())
                if (xcount > 0)
                    await connection.ExecuteAsync(sql: @"UPDATE PRINCIPALS SET FIRST_NAME = :FIRST_NAME, MIDDLE_NAME = :MIDDLE_NAME, LAST_NAME = :LAST_NAME, DOB = :DOB, GENDER = :GENDER, EMAIL_ADDRESS = :EMAIL_ADDRESS, " +
                            " MOBILE_NO = :MOBILE_NO , ADDRESS = :ADDRESS , BIRTH_PLACE = :BIRTH_PLACE , FATHER_NAME = :FATHER_NAME ,MOTHER_NAME = :MOTHER_NAME ,PASSPORT_NO = :PASSPORT_NO ," +
                            " PASSPORT_ISSUANCE_DATE = :PASSPORT_ISSUANCE_DATE ," +
                            " PASSPORT_ISSUANCE_PLACE = :PASSPORT_ISSUANCE_PLACE WHERE (ID = :ID)", param: model);
                else
                    await connection.ExecuteAsync(sql: @"UPDATE DEPENDENTS SET FIRST_NAME = :FIRST_NAME, MIDDLE_NAME = :MIDDLE_NAME, LAST_NAME = :LAST_NAME, DOB = :DOB, GENDER = :GENDER," +
                            " BIRTH_PLACE = :BIRTH_PLACE , FATHER_NAME = :FATHER_NAME ,MOTHER_NAME = :MOTHER_NAME ,PASSPORT_NO = :PASSPORT_NO ," +
                            " PASSPORT_ISSUANCE_DATE = :PASSPORT_ISSUANCE_DATE ," +
                            " PASSPORT_ISSUANCE_PLACE = :PASSPORT_ISSUANCE_PLACE WHERE (ID = :ID)", param: model);
        }
        public async Task<string> GetCashCode(string ApplicationID)
        {
            using (IDbConnection connection = GetConnection())
                return await connection.ExecuteScalarAsync<string>(sql: "SELECT CASH_CODE FROM PRINCIPALS WHERE (ID = :ID)", param: new { ID = ApplicationID });
        }

        public async Task<IEnumerable<Fee>> GetFeeAsync(string CashCode)
        {
            using (IDbConnection connection = GetVimbsConnections())
                return await connection.QueryAsync<Fee>(sql: "SELECT APPLIC_ID, EORNO AS ORNUMBERS, EORDATE FROM OREXPR WHERE APPLIC_ID = :ID UNION SELECT APPLIC_ID, MORNO, MORDATE FROM ORMISC WHERE APPLIC_ID = :ID", param: new { ID = CashCode });
        }

        public async Task<IEnumerable<CashApplicationModel>> GetOpsFeeAsync(string CashCode)
        {
            using (IDbConnection connection = GetVimbsConnections())
                return await connection.QueryAsync<CashApplicationModel>(sql: "SELECT APPLIC_ID, EOPSNO AS OPSNUMBERS, EOPSDATE FROM OPSEXPR WHERE APPLIC_ID = :ID UNION SELECT APPLIC_ID, MOPSNO, MOPSDATE FROM OPSMISC WHERE APPLIC_ID = :ID", param: new { ID = CashCode });
        }

        public async Task<IEnumerable<PrincipalModel>> GetPrentsinfoModel(string ApplicationID)
        {
            using (IDbConnection connection = GetConnection())
                return await connection.QueryAsync<PrincipalModel>(sql: @"SELECT PRINCIPALS.FATHER_NAME, PRINCIPALS.MOTHER_NAME, ""F"".COUNTRY_NAME AS FATHERS, ""M"".COUNTRY_NAME AS MOTHERS FROM PRINCIPALS LEFT JOIN COUNTRIES ""F"" ON PRINCIPALS.FATHER_CITIZENSHIP_ID = ""F"".COUNTRY_ID LEFT JOIN COUNTRIES ""M"" ON PRINCIPALS.MOTHER_CITIZENSHIP_ID = ""M"".COUNTRY_ID WHERE (PRINCIPALS.ID = :ID) ", param: new { ID = ApplicationID });
        }


        public async Task<string> GetApplicatinID(string ClientID)
        {
            using (IDbConnection connection = GetConnection())
                return await connection.ExecuteScalarAsync<string>(sql: "SELECT APPLICATION_ID FROM PRINCIPALS WHERE (ID = :ID)", param: new { ID = ClientID });
        }
        public async Task<int> CheckApplicationPayment(string CashCode)
        {
            using (IDbConnection connection = GetVimbsConnections())
                return await connection.ExecuteScalarAsync<int>(sql: "SELECT COUNT(APPLIC_ID) FROM APPLIC_MSTR WHERE (APPLIC_ID = :ID) AND STATUS_CODE = '051'", param: new { ID = CashCode });
        }



        //ADMIN IPADDRESS
        public string GetIPAddress()
        {
            try
            {
                System.Web.HttpContext context = System.Web.HttpContext.Current;
                string ipAddress = context.Request.ServerVariables["HTTP_X_FORWARDED_FOR"];

                if (!string.IsNullOrEmpty(ipAddress))
                {
                    string[] addresses = ipAddress.Split(',');
                    if (addresses.Length != 0)
                        return addresses[0];
                }
                return context.Request.ServerVariables["REMOTE_ADDR"];
            }
            catch (Exception ex)
            {
                return "Untraceable";
            }
        }
    }
}
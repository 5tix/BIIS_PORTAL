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
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.bi_bsi.Report;
using System.Text;
using Z.Dapper.Plus;
using MailKit.Net.Smtp;
using MailKit.Search;
using MimeKit;
using MimeKit.Text;
using MailKit.Security;

namespace BIIS_PORTAL.bi_bsi.Helper
{
    public class ApplicationCode : ConnectionString
    {
        private static readonly Random getrandom = new Random();
        private static ServiceModel Services = new ServiceModel();
        private static BaseModel _BaseModel = new BaseModel();
        private OPSreport ReportASync = new OPSreport();
        private string FileQuery;
        private IDbConnection _connection;
        private IDbTransaction _transaction;
        private string OPSBY;
        private string NATINALITY;
        private DateTime OPS_DATE;
        private string REFERENCENO;
        private string APPOINTMENT_DATE;
        public IDbConnection dbConnection { get => GetConnection(); }
        public IDbConnection vimsConnection { get => GetVimbsConnections(); }
        public async Task StartTransaction()
        {
            _connection = GetConnection();
            _connection.Open();
            _transaction = _connection.BeginTransaction();
        }
        public async Task StartTransactionVims()
        {
            _connection = GetVimbsConnections();
            _connection.Open();
            _transaction = _connection.BeginTransaction();
        }
        public async Task CommitTransaction()
        {
            _transaction?.Commit();
            _transaction?.Dispose();
            _connection?.Close();
        }
        public async Task RollBackTransaction()
        {
            _transaction?.Rollback();
        }
        public async Task<int> SiQuery(string QParam, string QQuery)
        {
            return await dbConnection.ExecuteScalarAsync<int>(@QQuery, new { QParam = QParam });
        }
        public async Task<int> GetDependentCount(string ID)
        {
            return await dbConnection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM DEPENDENTS WHERE (APPLICATION_ID = :ID)", new { ID = ID });
        }
        public async Task<string> GetClientEmail(string ID)
        {
            return await dbConnection.ExecuteScalarAsync<string>("SELECT EMAIL_ADDRESS FROM PRINCIPALS WHERE (APPLICATION_ID = :ID)", new { ID = ID });
        }
        public async Task<string> ClientEmail(string ID)
        {
            return await dbConnection.ExecuteScalarAsync<string>(sql: "SELECT PRINCIPALS.EMAIL_ADDRESS FROM PRINCIPALS INNER JOIN APPLICATIONS ON PRINCIPALS.APPLICATION_ID = APPLICATIONS.ID WHERE (APPLICATIONS.ID = :ID)", new { ID = ID });
        }
        public async Task<string> GetApplicationReturnStatus(string ID)
        {
            return await dbConnection.ExecuteScalarAsync<string>("SELECT SIG_ACTION FROM APP_DETAILS WHERE (APP_ID = :APP_ID)", new { APP_ID = ID });
        }
        public async Task<DateTime> GetApplicationDate(string ID)
        {
            return await dbConnection.ExecuteScalarAsync<DateTime>("SELECT DATE_CREATED FROM APPLICATIONS WHERE (ID = :ID)", new { ID = ID });
        }
        public async Task<DocumentModel> GetDocumentInformation(string ID, string DocumentType)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<DocumentModel>(FileQuery = DocumentType.Equals("Principal") ? FileInformation() : DocumentType.Equals("Cancelation") ? FileInformationCancelation() : FileInformationDependent(), param: new { ID = ID });
        }
        public async Task<ReportingInformationModel> GetReportInformationModel(string ID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<ReportingInformationModel>(GetReportInformation(), new { ID = ID });
        }
        public async Task<int> GetPaymentRecord(string ID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<int>("SELECT SUM(APP_FEE.QTY * ITEM_FEE.FEE) FROM APP_FEE INNER JOIN ITEM_FEE ON APP_FEE.ITEM_ID = ITEM_FEE.ID WHERE (APP_FEE.APP_ID = :ID)", new { ID = ID });
        }
        public async Task<string> GetEvaluationtime()
        {
            return await dbConnection.QuerySingleOrDefaultAsync<string>("SELECT APP_TIME FROM APP_TIME");
        }
        public async Task<IEnumerable<AliasModel>> GetPrincipalAliasInformation(string ID)
        {
            return await dbConnection.QueryAsync<AliasModel>("SELECT * FROM ALIAS WHERE (APP_ID = :APP_ID) ORDER BY DATE_CREATED ASC", new { APP_ID = ID });
        }
        public async Task<ReportingInformationModel> GetReportInformationReleaseModel(string ID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<ReportingInformationModel>(GetReportInformationRelease(), new { ID = ID });
        }
        public async Task<ReportingInformationModel> GetReportInformationModelDependent(string ID)
        {
            return await dbConnection.QuerySingleOrDefaultAsync<ReportingInformationModel>(GetReportInformationDependent(), new { ID = ID });
        }
        public async Task<int> IdentifyCashCode(string CashCode)
        {
            return await dbConnection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM PRINCIPALS WHERE (CASH_CODE = :CASH_CODE)", new { CASH_CODE = CashCode });
        }
        public async Task UpdateFileReceiveDateAsync(string ID, string Name)
        {
            await dbConnection.ExecuteAsync("UPDATE FILE_INFO SET FILE_RECEIVED = :FILE_RECEIVED, RECEIVED_BY = :RECEIVED_BY WHERE (APP_ID = :ID)", new { FILE_RECEIVED = DateTime.Now, RECEIVED_BY = Name, ID = ID });
        }
        public async Task UpdateFileDraftDateAsync(string ID, string Name)
        {
            await dbConnection.ExecuteAsync("UPDATE FILE_INFO SET ORDER_DRAFT = :ORDER_DRAFT, DRAFT_BY = :DRAFT_BY WHERE (APP_ID = :ID)", new { ORDER_DRAFT = DateTime.Now, DRAFT_BY = Name, ID = ID });
        }
        public async Task UpdateApplicationStatusAsync(string ReferenceNo, string AppStatus, string Approved, string Status)
        {
            try
            {
                await StartTransaction();
                await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET APP_STATUS_ID = :APP_STATUS_ID WHERE (REFERENCE_NO = :REFERENCE_NO)", param: new { APP_STATUS_ID = Status, REFERENCE_NO = ReferenceNo });
                await _connection.ExecuteAsync(sql: "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO", param: new { STATUS_ID = AppStatus, REFERENCE_NO = ReferenceNo });

                if (!String.IsNullOrWhiteSpace(Approved))
                {
                    await _connection.ExecuteAsync(sql: "UPDATE APP_DETAILS SET EVALUATED_BY = :EVALUATED_BY ,OPS_BY = :OPS_BY , OPS_DATE = :OPS_DATE WHERE APP_ID = (SELECT ID FROM APPLICATIONS WHERE REFERENCE_NO = :REFERENCE_NO)", param: new { EVALUATED_BY = Approved, REFERENCE_NO = ReferenceNo, OPS_BY = Approved, OPS_DATE = DateTime.Now });
                    await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET OPS_NO = :OPS_NO WHERE (REFERENCE_NO = :REFERENCE_NO)", new { OPS_NO = await OPSNumber(), REFERENCE_NO = ReferenceNo });

                }
                await CommitTransaction();

            }
            catch (Exception ex) { await RollBackTransaction(); }
        }
        public async Task UpdateApplicationPaymentAsync(string ApplicationID, string AppStatus, string Approved)
        {
            try
            {
                await StartTransaction();
                await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET APP_STATUS_ID = :APP_STATUS_ID WHERE (ID = :ID)", new { APP_STATUS_ID = AppStatus, ID = ApplicationID });
                await _connection.ExecuteAsync(sql: "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = (SELECT REFERENCE_NO FROM APPLICATIONS WHERE (ID = :ID)) AND STATUS_ID != '99'", new { STATUS_ID = AppStatus, ID = ApplicationID });

                if (!String.IsNullOrWhiteSpace(Approved))
                {
                    await _connection.ExecuteAsync(sql: "UPDATE APP_DETAILS SET OR_BY = :OR_BY , OR_DATE = :OR_DATE WHERE (APP_ID = :APP_ID)", new { OR_BY = Approved, OR_DATE = DateTime.Now, APP_ID = ApplicationID });
                    await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET OR_NO = :OR_NO WHERE (ID = :ID)", new { OR_NO = await ORNumber(), ID = ApplicationID });
                }
                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }
        }

        public async Task UpdateReviewApplication(string ApplicationID, string AppStatus, string Approved)
        {
            try
            {
                await StartTransaction();
                await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET APP_STATUS_ID = :APP_STATUS_ID WHERE (ID = :ID)", new { APP_STATUS_ID = AppStatus, ID = ApplicationID });
                await _connection.ExecuteAsync(sql: "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = (SELECT REFERENCE_NO FROM APPLICATIONS WHERE (ID = :ID)) AND STATUS_ID != '99'", new { STATUS_ID = AppStatus, ID = ApplicationID });

                if (!String.IsNullOrWhiteSpace(Approved))
                {
                    await _connection.ExecuteAsync(sql: "UPDATE APP_DETAILS SET REVIEWED_BY = :REVIEWED_BY WHERE (APP_ID = :APP_ID)", new { REVIEWED_BY = Approved, APP_ID = ApplicationID });
                }
                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }

        }
        public async Task UpdateEvaluationTime(string APP_TIME, string UID, string NAME)
        {
            await dbConnection.ExecuteAsync("UPDATE APP_TIME SET APP_TIME = :APP_TIME, BY_UID = :BY_UID, BY_NAME = :BY_NAME", new { APP_TIME = APP_TIME, BY_UID = UID, BY_NAME = NAME });
        }
        public async Task UpadateTimeLockAsync(string ID)
        {
            await dbConnection.ExecuteAsync("UPDATE APP_LOCK SET IS_DELETED = 1 WHERE (APP_ID = :ID) AND IS_DELETED = 0", new { ID = ID });
        }
        public async Task UpdateEmailProviderAsync(string ID)
        {
            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: "UPDATE EMAIL_PROVIDER SET STATUS = '0'");

                await _connection.ExecuteAsync(sql: "UPDATE EMAIL_PROVIDER SET STATUS = '1' WHERE (ID = :ID)", param: new { ID = ID });

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }
        }
        public async Task InsertViewingLogs(ApplicationLogs model)
        {
            await dbConnection.ExecuteAsync(sql: "INSERT INTO APP_LOGS (APP_ID, BY_NAME, BY_USERID) VALUES (:APP_ID, :BY_NAME, :BY_USERID)", param: model);
        }
        public async Task UpdateComplianceApplication(string ApplicationID, string AppStatus, string AppNote, string Action)
        {
            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET APP_STATUS_ID = :APP_STATUS_ID WHERE (ID = :ID)", new { APP_STATUS_ID = AppStatus, ID = ApplicationID });

                await _connection.ExecuteAsync(sql: "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = (SELECT REFERENCE_NO FROM APPLICATIONS WHERE (ID = :ID)) AND STATUS_ID != '99'", new { STATUS_ID = AppStatus, ID = ApplicationID });

                await _connection.ExecuteAsync(sql: "UPDATE APP_DETAILS SET APP_NOTE = :APP_NOTE , SIG_ACTION = :SIG_ACTION WHERE (APP_ID = :APP_ID)", new { APP_NOTE = AppNote, SIG_ACTION = Action, APP_ID = ApplicationID });

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }
        }

        public async Task UpdateApprovalAppication(UpdateApplicationInformation model)
        {

            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET APP_STATUS_ID = :APP_STATUS_ID WHERE (ID = :ID)", model);

                await _connection.ExecuteAsync(sql: "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = (SELECT REFERENCE_NO FROM APPLICATIONS WHERE (ID = :ID)) AND STATUS_ID != '99'", model); ;

                await _connection.ExecuteAsync(sql: "UPDATE APP_DETAILS SET APPROVED_BY = :APPROVED_BY , APPROVED_DATE = :APPROVED_DATE WHERE (APP_ID = :APP_ID)", model);

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }

        }
        public async Task UpdateRecommendingAppication(UpdateApplicationInformation model)
        {
            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET APP_STATUS_ID = :APP_STATUS_ID WHERE (ID = :ID)", model); ;

                await _connection.ExecuteAsync(sql: "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = (SELECT REFERENCE_NO FROM APPLICATIONS WHERE (ID = :ID)) AND STATUS_ID != '99'", model);

                await _connection.ExecuteAsync(sql: "UPDATE APP_DETAILS SET RECOMMENDED_BY = :RECOMMENDED_BY WHERE (APP_ID = :APP_ID)", model);

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }

        }

        public async Task UpdateOathDateReleasingAsync(string ApplicationID, string Released, string AppointmentID, UpdateAppointmentModel model)
        {

            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: "UPDATE OFFICE_APPOINTMENTS SET SLOTS = (SLOTS -1) WHERE (ID = :ID)", param: new { ID = AppointmentID });

                await _connection.ExecuteAsync(sql: "UPDATE APP_DETAILS SET RELEASED_BY = :RELEASED_BY, OATH_TAKEN = :OATH_TAKEN WHERE (APP_ID = :APP_ID)", param: new
                {
                    RELEASED_BY = Released,
                    OATH_TAKEN = model.APPOINTMENT_DATE,
                    APP_ID = ApplicationID
                });

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }

        }
        public async Task UpdateReleasingAppication(string ApplicationID, string AppStatus, string Released)
        {

            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET APP_STATUS_ID = :APP_STATUS_ID WHERE (ID = :ID)", new { APP_STATUS_ID = AppStatus, ID = ApplicationID });

                await _connection.ExecuteAsync(sql: "UPDATE APP_DETAILS SET RELEASED_BY = :RELEASED_BY, DATE_PROCESSED = SYSDATE WHERE (APP_ID = :APP_ID)", new { RELEASED_BY = Released, APP_ID = ApplicationID });

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }

        }


        public async Task UpdateAppointmentApplication(UpdateAppointmentModel model)
        {

            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: "UPDATE BI_ESERVICES.APPOINTMENTS SET SLOTS = (SLOTS -1) WHERE (APPOINTMENT_ID = :APPOINTMENT_ID)", param: model);

                await _connection.ExecuteAsync(sql: "INSERT INTO BI_ESERVICES.TRANSACTIONS (USER_ID, SERVICE_ID, OFFICE_ID, REFERENCE_NO, APPOINTMENT_ID, " +
                                                   "APPOINTMENT_DATE, STATUS_ID) VALUES (:USER_ID, :SERVICE_ID, :OFFICE_ID, :REFERENCE_NO, :APPOINTMENT_ID, :APPOINTMENT_DATE, :STATUS_ID)", param: model);

                await _connection.ExecuteAsync(sql: "INSERT INTO APPOINTMENTS(APP_ID ,APPOINTMENT_DATE) VALUES (:APP_ID ,:APPOINTMENT_DATE)", param: model);

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }
        }


        public async Task UpdateAppointmentInformation(UpdateAppointmentModel model)
        {

            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync("UPDATE BI_ESERVICES.APPOINTMENTS SET SLOTS = (SLOTS -1) WHERE (APPOINTMENT_ID = :APPOINTMENT_ID)", model);

                await _connection.ExecuteAsync("UPDATE APPOINTMENTS SET APPOINTMENT_DATE = :APPOINTMENT_DATE WHERE (APP_ID = :APP_ID)", model);

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }

        }
        public async Task UpdatePrincipalInformation(PrincipalModel model, ApplicationActionModel action)
        {
            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: @"UPDATE PRINCIPALS SET FIRST_NAME = :FIRST_NAME , MIDDLE_NAME = :MIDDLE_NAME , LAST_NAME = :LAST_NAME , DOB = :DOB , GENDER = :GENDER , EMAIL_ADDRESS = :EMAIL_ADDRESS ," +
                    " MOBILE_NO = :MOBILE_NO , ADDRESS = :ADDRESS , BIRTH_PLACE = :BIRTH_PLACE , FATHER_NAME = :FATHER_NAME ,MOTHER_NAME = :MOTHER_NAME ,PASSPORT_NO = :PASSPORT_NO ," +
                    " PASSPORT_ISSUANCE_DATE = :PASSPORT_ISSUANCE_DATE ," +
                    " PASSPORT_ISSUANCE_PLACE = :PASSPORT_ISSUANCE_PLACE WHERE (APPLICATION_ID = :APPLICATION_ID)", param: model);
                await _connection.ExecuteAsync(sql: "INSERT INTO APP_ACTION(APP_ID ,USER_ID,ACT_TAKEN) VALUES (:APP_ID ,:USER_ID,:ACT_TAKEN)", param: action);

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }

        }
        public async Task UpdateReleasingInformation(FileInformationModel model, ApplicationActionModel action)
        {
            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: @"UPDATE FILE_INFO SET CRR_NO = :CRR_NO , DOCKET_NO = :DOCKET_NO WHERE (APP_ID = :APP_ID)", param: model);

                await _connection.ExecuteAsync(sql: "INSERT INTO APP_ACTION(APP_ID ,USER_ID,ACT_TAKEN) VALUES (:APP_ID ,:USER_ID,:ACT_TAKEN)", param: action);

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }
        }

        public async Task InsertEmailAction(EmailLogsModel model)
        {
            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync(sql: "INSERT INTO EMAIL_LOGS(APP_ID ,BY_UID,BY_NAME) VALUES (:APP_ID ,:BY_UID,:BY_NAME)", param: model);
                model.BY_NAME = "EMAIL SENDING";
                await _connection.ExecuteAsync(sql: "INSERT INTO APP_ACTION(APP_ID ,USER_ID,ACT_TAKEN) VALUES (:APP_ID ,:BY_UID,:BY_NAME)", param: model);

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }
        }
        public async Task UpdateReleasingAppointment(UpdateAppointmentModel model)
        {
            try
            {
                await StartTransaction();

                await _connection.ExecuteAsync("UPDATE OFFICE_APPOINTMENTS SET SLOTS = (SLOTS -1) WHERE (ID = :ID)", model);

                await _connection.ExecuteAsync("UPDATE OFFICE_TRANSACTIONS SET APPOINTMENT_DATE = :APPOINTMENT_DATE WHERE (APP_ID = :APP_ID)", model);

                await _connection.ExecuteAsync("UPDATE APP_DETAILS SET OATH_TAKEN = :OATH_TAKEN WHERE (APP_ID = :APP_ID)", model);

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }
        }

        public async Task<int> XmlInsertLogs(XmlConvertModel model)
        {
            return await dbConnection.ExecuteAsync("INSERT INTO DETAILS_LOGS(APP_ID ,XML_HISTORY,ACTION,BY_UID,BY_NAME) VALUES (:APP_ID ,:XML_HISTORY,:ACTION,:BY_UID,:BY_NAME)", model);
        }

        public async Task<string> GenerateOPSNumber()
        {
            return await dbConnection.ExecuteScalarAsync<string>("SELECT COUNT(OPS_NO) AS TOTAL FROM APPLICATIONS");
        }
        public async Task<string> GenerateORNumber()
        {
            return await dbConnection.ExecuteScalarAsync<string>("SELECT MAX(OR_NO) AS TOTAL FROM APPLICATIONS");
        }
        public async Task<int> GenerateCashCount()
        {
            return await vimsConnection.ExecuteScalarAsync<int>("SELECT COUNT(*) AS TOTALCOUNT FROM PROFILE_MSTR");
        }
        public async Task<int> GenerateApplicationCount()
        {
            return await dbConnection.ExecuteScalarAsync<int>("SELECT COUNT(*) AS TOTALCOUNT FROM APPLICATIONS");
        }
        public async Task<int> GenerateDOCKETNumber()
        {
            return await dbConnection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM FILE_INFO");
        }
        public async Task<ORExp> GetOrFromVimsAsync(string APPLIC_ID)
        {
            return await vimsConnection.QuerySingleOrDefaultAsync<ORExp>("SELECT DISTINCT OREXPR.EORNO , ORMISC.MORNO , OREXPR.EORDATE FROM OREXPR INNER JOIN ORMISC ON OREXPR.APPLIC_ID = ORMISC.APPLIC_ID WHERE (OREXPR.APPLIC_ID = :APPLIC_ID )", new { APPLIC_ID = APPLIC_ID });
        }

        public async Task<string> OPSNumber()
        {
            var tempID = await GenerateOPSNumber();
            var Ops_no = "";
            if (tempID == null)
            {
                int Start = 0;
                Ops_no = $"{DateTime.Now.Year:0000}{DateTime.Now.Month:00}{DateTime.Now.Day:00}{getrandom.Next(500):000}{Start:0}";
            }
            else
            {
                int Start = Convert.ToInt32(tempID);
                Ops_no = $"{DateTime.Now.Year:0000}{DateTime.Now.Month:00}{DateTime.Now.Day:00}{getrandom.Next(500):000}{Start:0}";
            }
            return Ops_no;
        }
        public async Task<string> ORNumber()
        {
            var tempID = await GenerateORNumber();
            var Ops_no = "";
            if (tempID == null)
            {
                int Start = 1;
                Ops_no = $"RA{DateTime.Now.Year:0000}{DateTime.Now.Month:00}{DateTime.Now.Day:00}{Start:0}";
            }
            else
            {
                Ops_no = (Convert.ToInt32(tempID.Substring(2)) + 1).ToString();
                Ops_no = "RA" + Ops_no;
            }
            return Ops_no;
        }
        public async Task<string> DocketNumber()
        {
            var tempID = await GenerateDOCKETNumber();
            var Docket_no = "";
            if (tempID == 0)
            {
                int Start = 1;
                Docket_no = $"JHM-{DateTime.Now.Year:0000}-{DateTime.Now.Month:00}-{DateTime.Now.Day:00}{Start:00}";
            }
            else
            {
                var tempNumber = (tempID + 1).ToString();
                Docket_no = $"JHM-{DateTime.Now.Year:0000}-{DateTime.Now.Month:00}-{DateTime.Now.Day:00}{Convert.ToInt32(tempNumber):00}";
            }
            return Docket_no;
        }
        public async Task<string> GetCrrNumber(string ID, string tempID)
        {
            tempID = tempID.Substring(tempID.Length - 4);
            //var todayNumber = await GetTodayNumberAsync();
            var year = Convert.ToInt32(DateTime.Now.Year) % 100;
            var crrno = $"{year:00}-{DateTime.Now.Month:00}/{DateTime.Now.Day:00}-{Convert.ToInt32(tempID):00000}";
            return crrno;
        }
        public async Task<int> GetFileReceiveDate(string ApplicationID)
        {
            return await dbConnection.ExecuteScalarAsync<int>(sql: "SELECT COUNT(FILE_RECEIVED) FROM FILE_INFO WHERE (APP_ID = :APP_ID )", param: new { APP_ID = ApplicationID });
        }
        public async Task<int> GetFileOrderDraftDate(string ApplicationID)
        {
            return await dbConnection.ExecuteScalarAsync<int>(sql: "SELECT COUNT(ORDER_DRAFT) FROM FILE_INFO WHERE (APP_ID = :APP_ID )", param: new { APP_ID = ApplicationID });
        }
        public async Task InsertOPStoCash(CashApplicationModel model, List<Assess_ItemsModel> assessModel, OpsMiscModel opsmiscModel)
        {

            try
            {
                await StartTransactionVims();
                var OpsNo = "";
                await _connection.ExecuteAsync(sql: "INSERT INTO PROFILE_MSTR(PROFILE_ID, LASTNAME, FIRSTNAME, MIDDLENAME, BDATE, GENDER, CTRY_CITZ, FULLNAME, DATENTRD, USER_ID) VALUES (:PROFILE_ID, :LASTNAME, :FIRSTNAME, :MIDDLENAME, :BDATE, :GENDER, :CTRY_CITZ, :FULLNAME, :DATENTRD, :USER_ID)", param: model);

                await _connection.ExecuteAsync(sql: "INSERT INTO APPLIC_MSTR(APPLIC_ID, PROFILE_ID, STATUS_CODE, APPLIC_CODE, TRANS_CODE, LOCATION_CODE, DATERCVD, TIMERCVD, DEPENDENT, USER_ID) VALUES(:APPLIC_ID, :PROFILE_ID, :STATUS_CODE, :APPLIC_CODE, :TRANS_CODE, :LOCATION_CODE, :DATERCVD, :TIMERCVD, :DEPENDENT, :USER_ID)", param: model);

                foreach (var temp in assessModel)
                {
                    OpsNo = temp.OPSNO;
                    if (temp.ITEM_ID != "0014")
                        temp.OPSNO = temp.OPSNO + "M";
                    else
                        temp.OPSNO = temp.OPSNO + "E";
                }
                await _connection.ExecuteAsync(sql: "INSERT INTO ASSESS_ITEMS (APPLIC_ID, OPSNO, ITEM_ID, ITEM_QTY, ITEM_FEE) VALUES(:APPLIC_ID, :OPSNO, :ITEM_ID, :ITEM_QTY, :ITEM_FEE)", param: assessModel);

                opsmiscModel.MOPSNO = OpsNo + "M";
                await _connection.ExecuteAsync(sql: "INSERT INTO OPSMISC (APPLIC_ID, MOPSNO, MOPSDATE, MOPSTIME, MOPSSTAT, MOPSAMT, ASSESSOR , TRANS_ID) VALUES(:APPLIC_ID, :MOPSNO, :MOPSDATE, :MOPSTIME, :MOPSSTAT, :MOPSAMT, :ASSESSOR , :TRANS_ID)", opsmiscModel);

                model.EOPSNO = OpsNo + "E";
                model.ASSESSOR = opsmiscModel.ASSESSOR;
                await _connection.ExecuteAsync(sql: "INSERT INTO OPSEXPR (APPLIC_ID, EOPSNO, EOPSDATE, EOPSTIME, EOPSSTAT, EOPSAMT, ASSESSOR ,TRANS_ID) VALUES(:APPLIC_ID, :EOPSNO, :EOPSDATE, :EOPSTIME, :EOPSSTAT, :EOPSAMT, :ASSESSOR, :TRANS_ID)", param: model);
                model.PROFILE_ID = "";

                await CommitTransaction();
            }
            catch (Exception ex) { await RollBackTransaction(); }
        }
        public async Task<string> GeneratePofileID()
        {
            var applicationCount = await GenerateApplicationCount();
            var profileID = $"{DateTime.Now.Year:0000}{DateTime.Now.Month:00}{DateTime.Now.Day:00}{getrandom.Next(500):000}{applicationCount:00}";
            //VERIFY
            while (await VerfifyProfileID(profileID) > 1)
            {
                profileID = $"{DateTime.Now.Year:0000}{DateTime.Now.Month:00}{DateTime.Now.Day:00}{getrandom.Next(500):000}{applicationCount:00}";
            }

            return profileID;
        }
        public async Task<string> GetCountryCode(string CountryCode)
        {
            return await dbConnection.ExecuteScalarAsync<string>("SELECT ALPHA_CODE_3 FROM COUNTRIES WHERE COUNTRY_ID = :COUNTRY_ID", new { COUNTRY_ID = CountryCode });
        }
        async Task<int> VerfifyProfileID(string ProfileID)
        {
            return await vimsConnection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM PROFILE_MSTR WHERE (PROFILE_ID = :PROFILE_ID)", new { PROFILE_ID = ProfileID });
        }
        #region Email Control
        public async Task SendEmailToClient(ClientEmailContent ClientModel)
        {
            var Model = _BaseModel.GetEmailProviderInformation();

            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(ClientModel.ClientEmail));
            email.Subject = "Application Evaluation | Bureau of Immigration";
            email.Priority = MessagePriority.Urgent;
            var builder = new BodyBuilder();
            builder.HtmlBody = await GetComplianceBodyInformation(ClientModel.ClientName, ClientModel.EmailContent);
            if (ClientModel.File != null)
            {
                MemoryStream mem = new MemoryStream(ClientModel.File);
                mem.Seek(0, System.IO.SeekOrigin.Begin);
                builder.Attachments.Add(ClientModel.FileName, mem.ToArray());
            }
            email.Body = builder.ToMessageBody();
            var smtp = new MailKit.Net.Smtp.SmtpClient();
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
        }
        async Task<string> GetComplianceBodyInformation(string ClientName, string EmailContent)
        {

            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>Application Evaluation | Application for RA 9225</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 24px;'>");
            stringBuilder.Append(@"<h3 style='text-align: center'>APPLICATION COMPLIANCE</h3>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 30px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Dear <span style='font-weight: bold;'> {ClientName}</span>,</p>");
            stringBuilder.Append($@"<p style='text-indent: 50px; text-align: justify'><span></span>{EmailContent}</p>");
            stringBuilder.Append($@"<p style='text-align: justify'><span></span>To upload your compliance, Go back to your Account Main Page and click “Comply Requirements” in the Menu. Then, upload your compliance on the compliance field and click “submit”.</p>");
            stringBuilder.Append($@"<p style='text-align: justify'><span></span>For inquiries, contact (02) 8465-2400 loc. 458 or 459 or email bsidual2021@gmail.com</p>");
            stringBuilder.Append(@"<p style='font-size: 14px;'>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2021.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }



        //COMPLIANCE CANCELATION
        public async Task SendCancelationCompliance(EmailLogsModel ClientModel)
        {
            var Model = _BaseModel.GetEmailProviderInformation();
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>Application Cancelation | Application for RA 9225</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 24px;'>");
            stringBuilder.Append(@"<h3 style='text-align: center'>APPLICATION CANCELATION</h3>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 30px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Dear <span style='font-weight: bold;'>{ClientModel.ClientName}</span>,</p>");
            stringBuilder.Append($@"<p style='text-indent: 50px; text-align: justify'><span></span>{ClientModel.EmailContent}</p>");
            stringBuilder.Append($@"<p style='text-align: justify'><span></span>To upload your compliance, Go back to your Account Main Page and click “Comply Requirements” in the Menu. Then, upload your compliance on the compliance field and click “submit”.</p>");
            stringBuilder.Append($@"<p style='text-align: justify'><span></span>For inquiries, contact (02) 8465-2400 loc. 458 or 459 or email bsidual2021@gmail.com</p>");
            stringBuilder.Append(@"<p style='font-size: 14px;'>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2021.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(ClientModel.ClientEmail));
            email.Subject = "Application Evaluation | Bureau of Immigration";
            email.Priority = MessagePriority.Urgent;
            var builder = new BodyBuilder();
            builder.HtmlBody = stringBuilder.ToString();
            if (ClientModel.File != null)
            {
                MemoryStream mem = new MemoryStream(ClientModel.File);
                mem.Seek(0, System.IO.SeekOrigin.Begin);
                builder.Attachments.Add(ClientModel.FileName, mem.ToArray());
            }
            email.Body = builder.ToMessageBody();
            var smtp = new MailKit.Net.Smtp.SmtpClient();
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
        }


        //DISAPPROVAL
        public async Task SendDisapprovalEmail(EmailLogsModel model)
        {
            var ApplicationDate = await GetApplicationDate(model.APP_ID);
            var Model = _BaseModel.GetEmailProviderInformation();

            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(model.ClientEmail));
            email.Priority = MessagePriority.Urgent;
            email.Subject = "Application Evaluation | Bureau of Immigration";
            var builder = new BodyBuilder();
            builder.HtmlBody = await GetDeniedBodyInformation(model.ClientName, model.EmailContent);
            if (model.File != null)
            {
                MemoryStream mem = new MemoryStream(model.File);
                mem.Seek(0, System.IO.SeekOrigin.Begin);
                builder.Attachments.Add(model.FileName, mem.ToArray());
            }
            email.Body = builder.ToMessageBody();
            var smtp = new MailKit.Net.Smtp.SmtpClient();
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
        }
        //DISAPPROVAL
        public async Task SendOPStoClient(string ApplicationID, string Total, string ServiceID)
        {
            var Model = _BaseModel.GetEmailProviderInformation();
            var ReportModel = await GetReportInformationModel(ApplicationID);
            var Email = await ClientEmail(ApplicationID);
            var CashApplicationIDList = await _BaseModel.GetDependentCashApplicationID(ApplicationID);

            if (ServiceID == Services.Dependent)
            {
                var Report = await GetReportInformationModel(ApplicationID);
                OPSBY = Report.OPS_BY;
                NATINALITY = Report.SHORT_NAME;
                OPS_DATE = Report.OPS_DATE;
                REFERENCENO = Report.REFERENCE_NO;
                APPOINTMENT_DATE = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");

                foreach (var cash in CashApplicationIDList)
                    await DependentIC(cash.CASH_CODE, ApplicationID);
            }
            else
            {
                await PrincipalIC(ApplicationID);
                if (CashApplicationIDList.Count() != 0)
                    foreach (var cash in CashApplicationIDList)
                        await DependentIC(cash.CASH_CODE, ApplicationID);
            }


            MemoryStream mem = new MemoryStream();
            ReportASync.ExportToPdf(mem);
            mem.Seek(0, System.IO.SeekOrigin.Begin);
            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(Email));
            email.Priority = MessagePriority.Urgent;
            email.Subject = "Application Order Payment Slip | Bureau of Immigration";
            var builder = new BodyBuilder();
            builder.HtmlBody = await GetEmailBodyInformation(ReportModel.FULLNAME, readyPaymentNotification(Total, ReportModel.APPOINTMENT_DATE), ReportModel.APPOINTMENT_DATE);
            builder.Attachments.Add("Order of Payment Slip.pdf", mem.ToArray());
            email.Body = builder.ToMessageBody();

            var smtp = new MailKit.Net.Smtp.SmtpClient();
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
        }
        public async Task SendEmailMailKitAsync(string ApplicationID, string Total, string ServiceID, string optionalEmail = null)
        {

            var Model = _BaseModel.GetEmailProviderInformation();
            var ReportModel = await GetReportInformationModel(ApplicationID);
            var Email = await ClientEmail(ApplicationID);
            if (!String.IsNullOrWhiteSpace(optionalEmail))
                Email = optionalEmail;
            var CashApplicationIDList = await _BaseModel.GetDependentCashApplicationID(ApplicationID);



            if (ServiceID == Services.Dependent)
            {
                var Report = await GetReportInformationModel(ApplicationID);
                OPSBY = Report.OPS_BY;
                NATINALITY = Report.SHORT_NAME;
                OPS_DATE = Report.OPS_DATE;
                REFERENCENO = Report.REFERENCE_NO;
                APPOINTMENT_DATE = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");

                foreach (var cash in CashApplicationIDList)
                    await DependentIC(cash.CASH_CODE, ApplicationID);
            }
            else
            {
                await PrincipalIC(ApplicationID);
                if (CashApplicationIDList.Count() != 0)
                    foreach (var cash in CashApplicationIDList)
                        await DependentIC(cash.CASH_CODE, ApplicationID);
            }

            MemoryStream mem = new MemoryStream();
            ReportASync.ExportToPdf(mem);
            mem.Seek(0, System.IO.SeekOrigin.Begin);

            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(Email));
            email.Priority = MessagePriority.Urgent;
            email.Subject = "Application Order Payment Slip | Bureau of Immigration";
            var builder = new BodyBuilder();
            builder.HtmlBody = await GetEmailBodyInformation(ReportModel.FULLNAME, readyPaymentNotification(Total, ReportModel.APPOINTMENT_DATE), ReportModel.APPOINTMENT_DATE);
            builder.Attachments.Add("Order of Payment Slip.pdf", mem.ToArray());
            email.Body = builder.ToMessageBody();

            var smtp = new MailKit.Net.Smtp.SmtpClient();
            //smtp.ServerCertificateValidationCallback = (s, c, h, e) => true;
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
        }


        async Task PrincipalIC(string ApplicationID)
        {
            var Report = await GetReportInformationModel(ApplicationID);
            OPSBY = Report.OPS_BY;
            NATINALITY = Report.SHORT_NAME;
            OPS_DATE = Report.OPS_DATE;
            REFERENCENO = Report.REFERENCE_NO;
            APPOINTMENT_DATE = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");
            ReportASync.Parameters["ApplicationID"].Value = ApplicationID;
            ReportASync.Parameters["TRANS_CODE"].Value = Report.CASH_CODE;
            ReportASync.Parameters["FULLNAME"].Value = Report.FULLNAME;
            ReportASync.Parameters["ASSESSOR"].Value = Report.OPS_BY;
            ReportASync.Parameters["BIRTHDAY"].Value = Report.DOB;
            ReportASync.Parameters["NATIONALITY"].Value = Report.SHORT_NAME;
            ReportASync.Parameters["OPSDATE"].Value = Report.OPS_DATE;
            ReportASync.Parameters["OPSID"].Value = Report.CASH_CODE + "M";
            ReportASync.Parameters["REFERENCE"].Value = Report.REFERENCE_NO;
            ReportASync.Parameters["VALID"].Value = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");
            ReportASync.CreateDocument();
            await GenerateExpress(Report, ApplicationID);
        }
        async Task GenerateExpress(ReportingInformationModel Report, string ApplicationID)
        {
            ORreport or = new ORreport();
            or.Parameters["ApplicationID"].Value = ApplicationID;
            or.Parameters["TRANS_CODE"].Value = Report.CASH_CODE;
            or.Parameters["FULLNAME"].Value = Report.FULLNAME;
            or.Parameters["ASSESSOR"].Value = Report.OPS_BY;
            or.Parameters["BIRTHDAY"].Value = Report.DOB;
            or.Parameters["NATIONALITY"].Value = Report.SHORT_NAME;
            or.Parameters["OPSDATE"].Value = Report.OPS_DATE;
            or.Parameters["OPSID"].Value = Report.CASH_CODE + "E";
            or.Parameters["REFERENCE"].Value = Report.REFERENCE_NO;
            or.Parameters["VALID"].Value = Report.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy");
            or.CreateDocument();
            ReportASync.ModifyDocument(x => { x.AddPages(or.Pages); });
        }
        async Task DependentIC(string CashCode, string ApplicationID)
        {
            OPSreport DependentOPS = new OPSreport();
            var Report = await _BaseModel.GetDependentBasicInformationForOpsAsync(CashCode);
            DependentOPS.Parameters["ApplicationID"].Value = ApplicationID;
            DependentOPS.Parameters["TRANS_CODE"].Value = CashCode;
            DependentOPS.Parameters["FULLNAME"].Value = Report.FULLNAME;
            DependentOPS.Parameters["ASSESSOR"].Value = OPSBY;
            DependentOPS.Parameters["BIRTHDAY"].Value = Report.DOB;
            DependentOPS.Parameters["NATIONALITY"].Value = NATINALITY;
            DependentOPS.Parameters["OPSDATE"].Value = OPS_DATE;
            DependentOPS.Parameters["OPSID"].Value = CashCode + "M";
            DependentOPS.Parameters["REFERENCE"].Value = REFERENCENO;
            DependentOPS.Parameters["VALID"].Value = APPOINTMENT_DATE;
            DependentOPS.CreateDocument();

            var model = new ReportingInformationModel()
            {
                CASH_CODE = CashCode,
                FIRST_NAME = Report.FIRST_NAME,
                LAST_NAME = Report.LAST_NAME,
                MIDDLE_NAME = Report.MIDDLE_NAME,
                OPS_BY = OPSBY,
                DOB = Report.DOB,
                SHORT_NAME = NATINALITY,
                OPS_DATE = OPS_DATE,
                REFERENCE_NO = REFERENCENO,
                APPOINTMENT_DATE = Convert.ToDateTime(APPOINTMENT_DATE)
            };

            ReportASync.ModifyDocument(x => { x.AddPages(DependentOPS.Pages); });
            await GenerateExpress(model, ApplicationID);
        }

        //DENY APPLICATION SEND EMAIL
        public async Task SendDenyEmail(EmailLogsModel model)
        {
            var Model = _BaseModel.GetEmailProviderInformation();
            var ReportModel = await GetReportInformationModel(model.APP_ID);

            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(model.ClientEmail));
            email.Priority = MessagePriority.Urgent;
            email.Subject = "Application Denied | Bureau of Immigration";
            var builder = new BodyBuilder();
            builder.HtmlBody = await GetDismissalBodyInformation(ReportModel.FULLNAME, model.EmailContent);
            if (model.File != null)
            {
                MemoryStream mem = new MemoryStream(model.File);
                mem.Seek(0, System.IO.SeekOrigin.Begin);
                builder.Attachments.Add(model.FileName, mem.ToArray());
            }
            email.Body = builder.ToMessageBody();
            var smtp = new MailKit.Net.Smtp.SmtpClient();
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
            await InsertEmailAction(model);
        }
        //CANCEL APPLICATION SEND EMAIL
        public async Task SendCancelEmail(EmailLogsModel model)
        {

            var Model = _BaseModel.GetEmailProviderInformation();
            var ReportModel = await GetReportInformationModel(model.APP_ID);
            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(model.ClientEmail));
            email.Priority = MessagePriority.Urgent;
            email.Subject = "Application Canceled | Bureau of Immigration";
            var builder = new BodyBuilder();
            builder.HtmlBody = await GetCancelationBodyInformation(ReportModel.FULLNAME, model.EmailContent);
            if (model.File != null)
            {
                MemoryStream mem = new MemoryStream(model.File);
                mem.Seek(0, System.IO.SeekOrigin.Begin);
                builder.Attachments.Add(model.FileName, mem.ToArray());
            }
            email.Body = builder.ToMessageBody();
            var smtp = new MailKit.Net.Smtp.SmtpClient();
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
            await InsertEmailAction(model);
        }
        //DISMISSAL EMAIL
        async Task<string> GetDismissalBodyInformation(string ClientName, string EmailContent)
        {
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>APPLICATION DENIED</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 24px;'>");
            stringBuilder.Append(@"<h3 style='text-align: center'>APPLICATION DENIED</h3>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 10px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Dear <span style='font-weight: bold;'>{ClientName},</p>");
            stringBuilder.Append($@"<p style='text-indent: 50px; text-align: justify'><span></span>{EmailContent}</p>");
            stringBuilder.Append($@"<p style='text-align: justify'><span></span>For inquiries, contact (02) 8465-2400 loc. 458 or 459 or email bsidual2021@gmail.com</p>");
            stringBuilder.Append(@"<p style='font-size: 14px;'>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2021.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }

        async Task<string> GetDeniedBodyInformation(string ClientName, string EmailContent)
        {
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>ONLY NATURAL BORN FILIPINOS ARE QUALIFIED UNDER R.A. 9225</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 24px;'>");
            stringBuilder.Append(@"<h3 style='text-align: center'>FOR EVALUATION UNDER RECOGNITION</h3>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 10px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Dear <span style='font-weight: bold;'>{ClientName},</p>");
            stringBuilder.Append($@"<p style='text-indent: 50px; text-align: justify'><span></span>{EmailContent}</p>");
            stringBuilder.Append($@"<p style='text-align: justify'><span></span>For inquiries, contact (02) 8465-2400 loc. 458 or 459 or email bsidual2021@gmail.com</p>");
            stringBuilder.Append(@"<p style='font-size: 14px;'>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2021.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }

        async Task<string> GetCancelationBodyInformation(string ClientName, string EmailContent)
        {
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>ONLY NATURAL BORN FILIPINOS ARE QUALIFIED UNDER R.A. 9225</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 24px;'>");
            stringBuilder.Append(@"<h3 style='text-align: center'>APPLICATION CANCELLED</h3>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 10px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Dear <span style='font-weight: bold;'>{ClientName},</p>");
            stringBuilder.Append($@"<p style='text-indent: 50px; text-align: justify'><span></span>{EmailContent}</p>");
            stringBuilder.Append($@"<p style='text-align: justify'><span></span>For inquiries, contact (02) 8465-2400 loc. 458 or 459 or email bsidual2021@gmail.com</p>");
            stringBuilder.Append(@"<p style='font-size: 14px;'>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2021.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }

        async Task<string> GetEmailBodyInformation(string ClientName, string EmailContent, DateTime AppointmentDate)
        {
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>Application Evaluation | Application for RA 9225</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 24px;'>");
            stringBuilder.Append(@"<h3 style='text-align: center'>APPLICATION FOR RA 9225</h3>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 20px 0 10px 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Dear <span style='font-weight: bold;'>{ClientName},</p>");
            stringBuilder.Append($@"<p style='text-indent: 50px; text-align: justify'><span></span>{EmailContent}</p>");
            stringBuilder.Append(@"<p style='text-indent: 50px; text-align: justify'><span></span>For inquiries, contact (02) 8465-2400 loc. 458 or 459 or email bsidual2021@gmail.com</p>");
            stringBuilder.Append($@"<p><strong>Appointment Date: <strong>{AppointmentDate.ToString("dddd, dd MMMM yyyy")}</p>");
            stringBuilder.Append($@"<p><strong>Appointment Time: <strong>{AppointmentDate.ToString("hh:mm tt")}</p>");
            stringBuilder.Append(@"<p>Thank You.</p><br>");
            stringBuilder.Append(@"<p style='font-size: 14px;'>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2021.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }
        string readyPaymentNotification(string TotalAmount, DateTime AppointmentDate)
        {
            return $"Please be informed that your application has been evaluated. The system generated Official Payment Slip (OPS) is valid until <strong>{AppointmentDate.ToString("dddd, dd MMMM yyyy")}</strong>. Please proceed to Room 401, 4th Floor, Bureau of Immigration, Main Office, for evaluation of the documents to be submitted. Further, print two (2) copies of these OPS and present these printed copies to the Cash Section for Payment. You are required to submit all original documents and pay in the Main Office.";
        }

        public async Task SendReleasedInformation(string ApplicationID)
        {
            var Model = _BaseModel.GetEmailProviderInformation();
            var ReportModel = await GetReportInformationReleaseModel(ApplicationID);
            var Email = await ClientEmail(ApplicationID);
            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(Email));
            email.Priority = MessagePriority.Urgent;
            email.Subject = "Application Approved | Bureau of Immigration";
            var builder = new BodyBuilder();
            builder.HtmlBody = await GetEmailBodyReleaseInformation(ReportModel.FULLNAME, ReportModel.APPOINTMENT_DATE, ReportModel.DATE_CREATED);
            email.Body = builder.ToMessageBody();
            var smtp = new MailKit.Net.Smtp.SmtpClient();
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
        }
        public async Task SendReleasedUpdateInformation(string ApplicationID)
        {
            var Model = _BaseModel.GetEmailProviderInformation();
            var ReportModel = await GetReportInformationReleaseModel(ApplicationID);
            var Email = await ClientEmail(ApplicationID);
            var email = new MimeMessage();
            email.From.Add(new MailboxAddress("BUREAU of IMMIGRATION RA 9225", "immigrationph.dualcitizenship@gmail.com"));
            email.To.Add(MailboxAddress.Parse(Email));
            email.Priority = MessagePriority.Urgent;
            email.Subject = "Application Update Appointment | Bureau of Immigration";
            var builder = new BodyBuilder();
            builder.HtmlBody = await GetEmailBodyUpdateRelaseInformation(ReportModel);
            email.Body = builder.ToMessageBody();
            var smtp = new MailKit.Net.Smtp.SmtpClient();
            smtp.CheckCertificateRevocation = false;
            await smtp.ConnectAsync(Model.SMTP, Model.PORT, options: SecureSocketOptions.None);
            await smtp.AuthenticateAsync(Model.EMAIL, Model.PASSWORD);
            await smtp.SendAsync(email);
            await smtp.DisconnectAsync(true);
        }
        async Task<string> GetEmailBodyUpdateRelaseInformation(ReportingInformationModel model)
        {

            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>SCHEDULE OF OATH- TAKING AND RELEASING OF RA 9225 DOCUMENTS</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 20px;'>");
            stringBuilder.Append(@"<h3 style='text-align: center'>SCHEDULE OF OATH- TAKING AND RELEASING OF RA 9225 DOCUMENTS</h3>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 0 0 0 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Dear <span style='font-weight: bold;'>{model.FULLNAME},</p>");
            stringBuilder.Append($@"<p style='text-indent: 50px; text-align: justify'><span></span>Your Approved <strong>{model.DATE_CREATED.ToString("dd MMMM yyyy")}</strong> Petition under RA 9225 requires you to take your Oath of Allegiance to the Republic of the Philippines, hence you are hereby directed to appear before an authorized Bureau of Immigration Legal Officer on <strong>{model.APPOINTMENT_DATE.ToString("dd MMMM yyyy")}</strong> Room 401, 4th Floor, Bureau of Immigration Main Office. Failure to appear on the scheduled date will be subjected to prior approved re- appointment of oath- taking.</p>");
            stringBuilder.Append(@"<p style='text-indent: 50px; text-align: justify'><span></span>For inquiries, contact (02) 8465-2400 loc. 458 or 459 or email bsidual2021@gmail.com</p>");
            stringBuilder.Append($@"<p><strong>Appointment Date: <strong>{model.APPOINTMENT_DATE.ToString("dddd, dd MMMM yyyy")}</p>");
            stringBuilder.Append($@"<p><strong>Appointment Time: <strong>{model.APPOINTMENT_DATE.ToString("hh:mm tt")}</p>");
            stringBuilder.Append(@"<p>Thank You.</p><br>");
            stringBuilder.Append(@"<p style='font-size: 14px;'>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2021.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }
        async Task<string> GetEmailBodyReleaseInformation(string ClientName, DateTime AppointmentDate, DateTime ApplicationDate)
        {
            var stringBuilder = new StringBuilder();
            stringBuilder.Append(@"<DOCTYPE html PUBLIC '-//W3C//DTD XHTML 1.0 Transitional//EN' 'http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd'>");
            stringBuilder.Append(@"<html xmlns='http://www.w3.org/1999/xhtml'>");
            stringBuilder.Append(@"<head>");
            stringBuilder.Append(@"<meta http-equiv='Content-Type' content='text/html;charset=UTF-8' />");
            stringBuilder.Append(@"<title>SCHEDULE OF OATH- TAKING AND RELEASING OF RA 9225 DOCUMENTS</title>");
            stringBuilder.Append(@"<meta name='viewport' content='width=device-width, initial-scale=1.0' />");
            stringBuilder.Append(@"</head>");
            stringBuilder.Append(@"<body style='margin: 0; padding: 0;'>");
            stringBuilder.Append(@"<table align='center' border='0' cellpadding='0' cellspacing='0' width='600' style='border: 1px solid #ccc;'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' align='center' style='padding: 20px 0 30px 0;'>");
            stringBuilder.Append(@"<img src='https://i.imgur.com/UpiTQ0Y.png' alt='BI Logo' width='300' height='230' style='display: block;' />");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#fafafa' style='padding: 40px 30px 40px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='color: #153643; font-family: Arial, sans-serif; font-size: 20px;'>");
            stringBuilder.Append(@"<h3 style='text-align: center'>SCHEDULE OF OATH- TAKING AND RELEASING OF RA 9225 DOCUMENTS</h3>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td style='padding: 0 0 0 0; color: #153643; font-family: Arial, sans-serif; font-size: 16px; line-height: 20px;'>");
            stringBuilder.Append($@"<p>Dear <span style='font-weight: bold;'>{ClientName},</p>");
            stringBuilder.Append($@"<p style='text-indent: 50px; text-align: justify'><span></span>Your Approved <strong>{ApplicationDate.ToString("dd MMMM yyyy")}</strong> Petition under RA 9225 requires you to take your Oath of Allegiance to the Republic of the Philippines, hence you are hereby directed to appear before an authorized Bureau of Immigration Legal Officer on <strong>{AppointmentDate.ToString("dd MMMM yyyy hh:mm tt")}</strong> Room 401, 4th Floor, Bureau of Immigration Main Office. Failure to appear on the scheduled date will be subjected to prior approved re- appointment of oath- taking.</p>");
            stringBuilder.Append(@"<p style='text-indent: 50px; text-align: justify'><span></span>For inquiries, contact (02) 8465-2400 loc. 458 or 459 or email bsidual2021@gmail.com</p>");
            stringBuilder.Append($@"<p><strong>Appointment Date: <strong>{AppointmentDate.ToString("dddd, dd MMMM yyyy")}</p>");
            stringBuilder.Append($@"<p><strong>Appointment Time: <strong>{AppointmentDate.ToString("hh:mm tt")}</p>");
            stringBuilder.Append(@"<p>Thank You.</p><br>");
            stringBuilder.Append(@"<p style='font-size: 14px;'>NOTE: This is a system generated message, do not reply or send to this address.</p>");
            stringBuilder.Append(@"<p><strong>Bureau of Immigration PH Team</strong></p>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td bgcolor='#ee4c50' style='padding: 30px 30px 30px 30px;'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0' width='100%'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td width='75%' style='font-family: Arial, sans-serif; font-size: 14px;'>");
            stringBuilder.Append($@"<a href='http://www.e-services.immigration.gov.ph'><font color='#fff'>&copy; Bureau of Immigration PH 2021.</font></a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td align='right'>");
            stringBuilder.Append(@"<table border='0' cellpadding='0' cellspacing='0'>");
            stringBuilder.Append(@"<tr>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://twitter.com/immigrationPH'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/tw.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"<td style='font-size: 0; line-height: 0;' width='20'>&nbsp;</td>");
            stringBuilder.Append(@"<td>");
            stringBuilder.Append(@"<a href='https://www.facebook.com/officialbureauofimmigration'>");
            stringBuilder.Append(@"<img src ='https://s3-us-west-2.amazonaws.com/s.cdpn.io/210284/fb.gif' width='38' height='38' style='display: block;' border='0' />");
            stringBuilder.Append(@"</a>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</td>");
            stringBuilder.Append(@"</tr>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</table>");
            stringBuilder.Append(@"</body>");
            stringBuilder.Append(@"</html>");
            return stringBuilder.ToString();
        }
        #endregion
    }
}
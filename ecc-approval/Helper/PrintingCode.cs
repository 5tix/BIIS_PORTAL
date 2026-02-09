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

namespace BIIS_PORTAL.ecc_approval.Helper
{
    public class PrintingCode : ConnectionString
    {
        public string SiQuery(string QParam, string QQuery)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = @QQuery;
                var parameters = new OracleDynamicParameters();
                parameters.Add("Qparam", QParam, OracleMappingType.NVarchar2);
                return connection.ExecuteScalar<string>(query, parameters);
            }
        }
        public bool ApplicationUpdate(string ReferenceID, string UserID, string Validity, string Travel, string Expiry, string Icard, string Icr, string Remarks, string FullName, string Action, string ReferenceNO, int Downgrade)
        {
            using (var conn = GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string QStatus = "UPDATE APPS SET STATUS = :STATUS WHERE (ID = :ID)";
                            string QAction = "INSERT INTO APP_ACTIONS (ID,APP_ID,USER_ID,USER_FULLNAME,ACT_TAKEN,CREATED_BY) VALUES (:ID,:APP_ID,:USER_ID,:USER_FULLNAME,:ACT_TAKEN,:CREATED_BY)";
                            string QUpdateDetails = "UPDATE ECC_DETAILS SET ECC_VALIDITY = :ECC_VALIDITY ,LATEST_TRAVEL = :LATEST_TRAVEL ,ECC_EXPIRY = :ECC_EXPIRY,ICARD = :ICARD,ICR = :ICR_NO,REMARKS = :REMARKS , REVIEWED_BY =:REVIEWED_BY ,DOWNGRADED =:DOWNGRADED WHERE (APP_ID = :ID)";
                            //string QUpdateDetails2 = "UPDATE ECC_DETAILS SET ECC_VALIDITY = :ECC_VALIDITY ,ECC_EXPIRY = :ECC_EXPIRY,ICARD = :ICARD,ICR = :ICR_NO,REMARKS = :REMARKS , REVIEWED_BY =:REVIEWED_BY ,DOWNGRADED =:DOWNGRADED WHERE (APP_ID = :ID)";
                            string QBISTATUS = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Transaction = transaction;
                            cmd.Parameters.Clear();
                            cmd.CommandText = QAction;
                            cmd.Parameters.Clear();
                            //INSERT
                            cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                            cmd.Parameters.Add(":APP_ID", OracleDbType.Varchar2).Value = ReferenceID;
                            cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = UserID;
                            cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = FullName;
                            cmd.Parameters.Add(":ACT_TAKEN", OracleDbType.Varchar2).Value = Action;
                            cmd.Parameters.Add(":CREATED_BY", OracleDbType.Varchar2).Value = UserID;
                            cmd.ExecuteNonQuery();

                            //UDPATE APPS
                            cmd.Parameters.Clear();
                            cmd.CommandText = QStatus;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "7";
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ReferenceID;
                            cmd.ExecuteNonQuery();

                            //UPDATE DETAILS
                            cmd.Parameters.Clear();
                            //if ((Travel == ""))
                            //    //cmd.CommandText = QUpdateDetails2;
                            //else

                            cmd.CommandText = QUpdateDetails;

                            cmd.Parameters.Add("ECC_VALIDITY", OracleDbType.Date).Value = Convert.ToDateTime(Validity);
                            if ((Travel != ""))
                                cmd.Parameters.Add("LATEST_TRAVEL", OracleDbType.Date).Value = Convert.ToDateTime(Travel);
                            else
                                cmd.Parameters.Add("LATEST_TRAVEL", OracleDbType.Date).Value = null;
                            cmd.Parameters.Add("ECC_EXPIRY", OracleDbType.Date).Value = Convert.ToDateTime(Expiry);
                            cmd.Parameters.Add("ICARD", OracleDbType.NVarchar2).Value = Icard;
                            cmd.Parameters.Add("ICR_NO", OracleDbType.NVarchar2).Value = Icr;
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = Remarks;
                            cmd.Parameters.Add("REVIEWED_BY", OracleDbType.NVarchar2).Value = FullName;
                            cmd.Parameters.Add("DOWNGRADED", OracleDbType.Int32).Value = Downgrade;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ReferenceID;
                            cmd.ExecuteNonQuery();

                            //BI_ESERVICES UPDATE
                            cmd.Parameters.Clear();
                            cmd.CommandText = QBISTATUS;
                            cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = "7";
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = ReferenceNO;
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                        }
                    }
                }
            }
            return true;
        }
        public (string FullName, DateTime BirthDate, string Sex, string Country) DapperProfileInformation(string ApplicantID)
        {
            using (IDbConnection connection = GetConnection())
            {
                var Id = SiQuery(ApplicantID, ApplicationID());
                string query = @"SELECT BI_ARP.""Profile"".""FullName"",BI_ARP.""Profile"".""BirthDate"",BI_ARP.""Profile"".""Sex"",BI_ARP.""LkCountries"".""Country"" FROM BI_ARP.""Profile"" INNER JOIN BI_ARP.""LkCountries"" ON BI_ARP.""Profile"".""Citizenship"" = BI_ARP.""LkCountries"".""Alpha3Code"" WHERE (""Id"" = :Id)";
                return connection.Query<(string, DateTime, string, string)>(query, new { Id }).FirstOrDefault();
            }
        }

        public (string OR_ID, DateTime OR_DATE) ReceiptInformation(string Id)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = "SELECT APPS.OR_ID,ECC_DETAILS.OR_DATE FROM APPS INNER JOIN ECC_DETAILS ON APPS.ID = ECC_DETAILS.APP_ID WHERE (APPS.ID = :Id)";
                return connection.Query<(string, DateTime)>(query, new { Id }).FirstOrDefault();
            }
        }

        public (string Address, string CityMunicipality, string Province) DapperProfileAddress(string Id)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = @"SELECT ""ProfilePHAddress"".""Address"",""LkPhCityMun"".""CityMunicipality"",""LkPhProvince"".""Province"" FROM BI_ARP.""ProfilePHAddress"",BI_ARP.""LkPhCityMun"",BI_ARP.""LkPhProvince"" WHERE ""ProfilePHAddress"".""City"" = ""LkPhCityMun"".""Id"" AND ""ProfilePHAddress"".""Province"" = ""LkPhProvince"".""Id"" AND (""ProfilePHAddress"".""ProfileId"" = :Id)";
                return connection.Query<(string, string, string)>(query, new { Id }).FirstOrDefault();
            }
        }

        public (string FullName, string Country) GetParentInformation(string Id)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = @"SELECT ""Profile"".""FullName"",""LkCountries"".""Country"" FROM BI_ARP.""Profile"" LEFT JOIN BI_ARP.""LkCountries"" ON ""Citizenship"" = ""Alpha3Code"" WHERE (""Profile"".""Id"" = :Id)";//Connstring.ErrorLogs();
                return connection.Query<(string, string)>(query, new { Id }).FirstOrDefault();
            }
        }

        //ERROR LOGS
        public async Task<int> Error_logs(string Page_Name, string Error_desc, string USER_ID)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = "INSERT INTO ECC_404(PAGE_NAME, ERROR_DESC, BY_USER)VALUES(:PAGE_NAME, :ERROR_DESC, :BY_USER)";//Connstring.ErrorLogs();
                return await connection.ExecuteAsync(query, new { PAGE_NAME = Page_Name, ERROR_DESC = Error_desc, BY_USER = USER_ID });
            }
        }

        //ADDRESS RETURN 
        public string ProfileAddress(string ApplicantID)
        {
            var items = DapperProfileAddress(SiQuery(ApplicantID, ApplicationID()));
            return $"{items.Address} {items.CityMunicipality} {items.Province}";
        }

        //RESEND LOGS
        public async Task<int> Resend_logs(string APP_ID, string USER_ID, string FULLNAME, string ACTION)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = "INSERT INTO APP_ACTIONS (ID,APP_ID,USER_ID,USER_FULLNAME,ACT_TAKEN,CREATED_BY) VALUES (:ID,:APP_ID,:USER_ID,:USER_FULLNAME,:ACT_TAKEN,:CREATED_BY)";
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", System.Guid.NewGuid().ToString(), OracleMappingType.Varchar2);
                parameters.Add("APP_ID", APP_ID, OracleMappingType.Varchar2);
                parameters.Add("USER_ID", USER_ID, OracleMappingType.Varchar2);
                parameters.Add("USER_FULLNAME", FULLNAME, OracleMappingType.Varchar2);
                parameters.Add("ACT_TAKEN", ACTION, OracleMappingType.Varchar2);
                parameters.Add("CREATED_BY", USER_ID, OracleMappingType.Varchar2);
                return await connection.ExecuteAsync(query, parameters);
            }
        }

        //DAPPERT TRANSACTION
        public void PerformTransaction(string ApplicationID, string USER_ID, string Status, string DateProcessed, string Fullname, string Action, string ReferenceNo, string Rejection, string Approve)
        {
            using (IDbConnection connection = GetConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    try
                    {
                        //INSERT ACTION
                        string QAction = "INSERT INTO APP_ACTIONS (ID,APP_ID,USER_ID,USER_FULLNAME,ACT_TAKEN,CREATED_BY) VALUES (:ID,:APP_ID,:USER_ID,:USER_FULLNAME,:ACT_TAKEN,:CREATED_BY)";
                        var parameters = new OracleDynamicParameters();
                        parameters.Add("ID", System.Guid.NewGuid().ToString(), OracleMappingType.Varchar2);
                        parameters.Add("APP_ID", ApplicationID, OracleMappingType.Varchar2);
                        parameters.Add("USER_ID", USER_ID, OracleMappingType.Varchar2);
                        parameters.Add("USER_FULLNAME", Fullname, OracleMappingType.Varchar2);
                        parameters.Add("ACT_TAKEN", Action, OracleMappingType.Varchar2);
                        parameters.Add("CREATED_BY", USER_ID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QAction, parameters);


                        //UPDATE STATUS
                        string QStatus = "UPDATE APPS SET STATUS = :STATUS WHERE (ID = :ID)";
                        var UpdateStatus = new OracleDynamicParameters();
                        UpdateStatus.Add("STATUS", Status, OracleMappingType.Varchar2);
                        UpdateStatus.Add("ID", ApplicationID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QStatus, UpdateStatus);


                        if ((DateProcessed != null))
                        {
                            string QDateProcessd = "UPDATE ECC_DETAILS SET DATE_PROCESSED = :DATE_PROCESSED WHERE (APP_ID = :APP_ID)";
                            var DQuery = new OracleDynamicParameters();
                            DQuery.Add("DATE_PROCESSED", Convert.ToDateTime(DateProcessed), OracleMappingType.Date);
                            DQuery.Add("APP_ID", ApplicationID, OracleMappingType.Varchar2);
                            connection.ExecuteAsync(QDateProcessd, DQuery);
                        }

                        if (Rejection != null)
                        {

                            string QRejection = "UPDATE ECC_DETAILS SET REG_NOTE = :REG_NOTE WHERE (APP_ID = :APP_ID)";
                            var DReject = new OracleDynamicParameters();
                            DReject.Add("REG_NOTE", Rejection, OracleMappingType.NVarchar2);
                            DReject.Add("APP_ID", ApplicationID, OracleMappingType.Varchar2);
                            connection.ExecuteAsync(QRejection, DReject);
                        }

                        //APPROVEDBY
                        if (Approve == "YES")
                        {
                            string QAPPROVE = "UPDATE ECC_DETAILS SET APPROVED_BY = :APPROVED_BY WHERE (APP_ID = :APP_ID)";
                            var DQApprove = new OracleDynamicParameters();
                            DQApprove.Add("APPROVED_BY", Fullname, OracleMappingType.Varchar2);
                            DQApprove.Add("APP_ID", ApplicationID, OracleMappingType.Varchar2);
                            connection.ExecuteAsync(QAPPROVE, DQApprove);
                        }

                        //UPDATE BI_ESERVICES
                        string QBISTATUS = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                        var BIQSTATUS = new OracleDynamicParameters();
                        BIQSTATUS.Add("STATUS_ID", Status, OracleMappingType.Varchar2);
                        BIQSTATUS.Add("REFERENCE_NO", ReferenceNo, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QBISTATUS, BIQSTATUS);

                        transaction.Commit();

                    }
                    catch (Exception ex)
                    {

                        transaction.Rollback();
                        throw;
                    }
                }
            }
        }

        //CLEAR ADMIN
        public void UpdateProfileAPR(string ReferenceID, string ApplicationID, string User_id, string Fullname)
        {
            using (IDbConnection connection = GetConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    try
                    {
                        //INSERT ACTION
                        string QAction = "UPDATE BI_ESERVICES.PROFILE_INFORMATION SET (SSRN_NO = :SSRN_NO) WHERE USER_ID = (SELECT USER_ID FROM BI_ESERVICES.TRANSACTIONS WHERE (REFERENCE_NO = :REFERENCE_NO))";
                        var parameters = new OracleDynamicParameters();
                        parameters.Add("SSRN_NO", null, OracleMappingType.Varchar2);
                        parameters.Add("REFERENCE_NO", ReferenceID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QAction, parameters);

                        //UPDATE STATUS
                        string QStatus = "UPDATE APPS SET STATUS = :STATUS WHERE (ID = :ID)";
                        var UpdateStatus = new OracleDynamicParameters();
                        UpdateStatus.Add("STATUS", "1", OracleMappingType.Varchar2);
                        UpdateStatus.Add("ID", ApplicationID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QStatus, UpdateStatus);

                        //UPDATE BI_ESERVICES
                        string QBISTATUS = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                        var BIQSTATUS = new OracleDynamicParameters();
                        BIQSTATUS.Add("STATUS_ID", "1", OracleMappingType.Varchar2);
                        BIQSTATUS.Add("REFERENCE_NO", ReferenceID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QBISTATUS, BIQSTATUS);

                        string QAction1 = "INSERT INTO APP_ACTIONS (ID,APP_ID,USER_ID,USER_FULLNAME,ACT_TAKEN,CREATED_BY) VALUES (:ID,:APP_ID,:USER_ID,:USER_FULLNAME,:ACT_TAKEN,:CREATED_BY)";
                        var APPACTION = new OracleDynamicParameters();
                        APPACTION.Add("ID", System.Guid.NewGuid().ToString(), OracleMappingType.Varchar2);
                        APPACTION.Add("APP_ID", ApplicationID, OracleMappingType.Varchar2);
                        APPACTION.Add("USER_ID", User_id, OracleMappingType.Varchar2);
                        APPACTION.Add("USER_FULLNAME", Fullname, OracleMappingType.Varchar2);
                        APPACTION.Add("ACT_TAKEN", "CLEAR ARP VERFICATION", OracleMappingType.Varchar2);
                        APPACTION.Add("CREATED_BY", User_id, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QAction1, APPACTION);

                        transaction.Commit();

                    }
                    catch (Exception ex)
                    {

                        transaction.Rollback();
                        throw;
                    }
                }
            }
        }
        public void VoidTransaction(string ReferenceID, string ApplicationID, string User_ID, string FullName)
        {

            using (IDbConnection connection = GetConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    try
                    {
                        //UPDATE STATUS
                        string QStatus = "UPDATE APPS SET STATUS = :STATUS WHERE (ID = :ID)";
                        var UpdateStatus = new OracleDynamicParameters();
                        UpdateStatus.Add("STATUS", "6", OracleMappingType.Varchar2);
                        UpdateStatus.Add("ID", ApplicationID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QStatus, UpdateStatus);

                        //UPDATE BI_ESERVICES
                        string QBISTATUS = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                        var BIQSTATUS = new OracleDynamicParameters();
                        BIQSTATUS.Add("STATUS_ID", "6", OracleMappingType.Varchar2);
                        BIQSTATUS.Add("REFERENCE_NO", ReferenceID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QBISTATUS, BIQSTATUS);

                        string QAction1 = "INSERT INTO APP_ACTIONS (ID,APP_ID,USER_ID,USER_FULLNAME,ACT_TAKEN,CREATED_BY) VALUES (:ID,:APP_ID,:USER_ID,:USER_FULLNAME,:ACT_TAKEN,:CREATED_BY)";
                        var APPACTION = new OracleDynamicParameters();
                        APPACTION.Add("ID", System.Guid.NewGuid().ToString(), OracleMappingType.Varchar2);
                        APPACTION.Add("APP_ID", ApplicationID, OracleMappingType.Varchar2);
                        APPACTION.Add("USER_ID", User_ID, OracleMappingType.Varchar2);
                        APPACTION.Add("USER_FULLNAME", FullName, OracleMappingType.Varchar2);
                        APPACTION.Add("ACT_TAKEN", "VOID REVIEW", OracleMappingType.Varchar2);
                        APPACTION.Add("CREATED_BY", User_ID, OracleMappingType.Varchar2);
                        connection.ExecuteAsync(QAction1, APPACTION);
                        transaction.Commit();
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        throw;
                    }
                }
            }
        }



    }
}
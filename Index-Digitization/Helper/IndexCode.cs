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
using BIIS_PORTAL.Index_Digitization.IRepository;
using BIIS_PORTAL.Index_Digitization.Helper;

namespace BIIS_PORTAL.Index_Digitization.Helper
{
    public class IndexCode : ConnectionString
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

        public async Task InsertInfomation(IndexProfileReturnValue ProfileMode, IndexDocumentReturnValue DocumentModel){
            using (var conn = GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    try
                    {
                        //INSERT PROFILE
                        conn.ExecuteAsync(sql: "INSERT INTO PROFILE_INFORMATION (ID, FULLNAME , FIRSTNAME , MIDDLENAME ," +
                            "LASTNAME , GENDER , NATIONALITY , CIVIL_STATUS , BIRTH_DATE ,ADDRESS ,PLACE_OF_BIRTH , BY_USERID , " +
                            "BY_FULLNAME) VALUES " +
                            "(:ID, :FULLNAME , :FIRSTNAME , :MIDDLENAME ,:LASTNAME , :GENDER , :NATIONALITY , :CIVIL_STATUS , :BIRTH_DATE ,:ADDRESS ,:PLACE_OF_BIRTH , :BY_USERID , :BY_FULLNAME)", param: ProfileMode);
                        //INSERT DOCUMENT
                        DocumentModel.PROFILEID = ProfileMode.ID;
                        conn.ExecuteAsync(sql: "INSERT INTO DOCUMENT_INFORMATION (PROFILEID , SSRN , ACR_NO , ICR_NO ," +
                            "IDENTIFICATION_CERTIFICATE , VISA_TYPE , EXPIRY_VISA, CITIZENSHIP, PASSPORT_ISSUANCE , " +
                            "PASSPORT_EXPIRY ,PASSPORT_NO,NAME_SPOUSE,BY_USERID ,BY_FULLNAME) VALUES " +
                            "(:PROFILEID ,:SSRN , :ACR_NO , :ICR_NO ,:IDENTIFICATION_CERTIFICATE , :VISA_TYPE , :EXPIRY_VISA ,:CITIZENSHIP, " +
                            ":PASSPORT_ISSUANCE , :PASSPORT_EXPIRY ,:PASSPORT_NO,:NAME_SPOUSE,:BY_USERID ,:BY_FULLNAME)", DocumentModel);

                        await Task.Run(() => transaction.Commit());
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        throw;
                    }
                }
            }
        }
        public async Task UpdateInformation(IndexProfileReturnValue ProfileMode,
            IndexDocumentReturnValue DocumentModel)
        {
            using (var conn = GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    try
                    {
                        //PROFILE UPDATE
                        conn.ExecuteAsync(sql: "UPDATE PROFILE_INFORMATION SET FULLNAME = :FULLNAME, FIRSTNAME = :FIRSTNAME ,MIDDLENAME = :MIDDLENAME ," +
                            "LASTNAME = :LASTNAME ,GENDER = :GENDER ,NATIONALITY = :NATIONALITY, CIVIL_STATUS = :CIVIL_STATUS ,BIRTH_DATE =:BIRTH_DATE ," +
                            "ADDRESS = :ADDRESS , PLACE_OF_BIRTH = :PLACE_OF_BIRTH WHERE (ID = :ID)", param: ProfileMode);
                   
                        if (ProfileMode.NATIONALITY == "Filipino")
                        {
                            DocumentModel.ACR_NO = null;
                            DocumentModel.ICR_NO = null;
                        }
                        else
                        {
                            DocumentModel.IDENTIFICATION_CERTIFICATE = null;
                            DocumentModel.CITIZENSHIP = null;
                        }
                        //DOCUMENT UPDATE
                        DocumentModel.PROFILEID = ProfileMode.ID;
                        conn.ExecuteAsync(sql: "UPDATE DOCUMENT_INFORMATION SET SSRN = :SSRN, ACR_NO = :ACR_NO, ICR_NO = :ICR_NO, IDENTIFICATION_CERTIFICATE = :IDENTIFICATION_CERTIFICATE, " +
                            "VISA_TYPE = :VISA_TYPE, EXPIRY_VISA = :EXPIRY_VISA, CITIZENSHIP = :CITIZENSHIP, PASSPORT_ISSUANCE = :PASSPORT_ISSUANCE, " +
                            "PASSPORT_EXPIRY = :PASSPORT_EXPIRY, PASSPORT_NO = :PASSPORT_NO, NAME_SPOUSE = :NAME_SPOUSE WHERE (PROFILEID = :PROFILEID)", param: DocumentModel);
                        
                        await Task.Run(() => transaction.Commit());
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        throw;

                    }
                }
            }
        }

        public async Task<int> VisaType(string UID, string DOCUMENT_TYPE, string USER_ID, string FULLNAME)
        {
            using (IDbConnection connection = GetConnection())
                return await connection.ExecuteAsync("INSERT INTO VISA_TYPE(ID, DOCUMENT_TYPE, BY_USER,BY_FULLNAME,BY_DATE)VALUES(:ID, :DOCUMENT_TYPE, :BY_USER,:BY_FULLNAME,:BY_DATE)", new { ID = UID, DOCUMENT_TYOE = DOCUMENT_TYPE, BY_USERID = USER_ID, BY_FULLNAME = FULLNAME, BY_DATE = DateTime.Now });
        }
        public async Task<int> checkFileExist(string PROFILEID)
        {
            using (IDbConnection connection = GetConnection())
                return await connection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM CERTIFICATE WHERE (PROFILEID = :PROFILEID)", new { PROFILEID = PROFILEID });
        }
        public async Task<string> GetProfileInformation(string ProfileID)
        {
            using (IDbConnection connection = GetConnection())
                return await connection.ExecuteScalarAsync<string>("SELECT FULLNAME FROM PROFILE_INFORMATION WHERE (ID = :ID)", new { ID = ProfileID });
        }
    }
}
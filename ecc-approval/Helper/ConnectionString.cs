using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using Dapper;

namespace BIIS_PORTAL.ecc_approval.Helper
{
    public class ConnectionString
    {
        public OracleConnection GetConnection()
        {

            //BI_VAIS_2_OracleDataAccessClient
            String connection = ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ToString();

            return new OracleConnection(connection);
        }

        public string SSRN()
        {
            return @"SELECT SSRN FROM BI_ARP.""Profile"" WHERE (""Id"" = :Qparam)";
        }

        public string ProfileImage()
        {

            return @"Select ""Face"" From BI_ARP.""ProfileFaceRecog"" WHERE(""ProfileId"" = :ProfileID)";
        }

        public string ARPInformation()
        {
            return @"SELECT APPS.ID , APPS.REF_NO , APP_TYPES.NAME , APP_STATUS.STATUS_DESC ,APPS.PROFILE_ID , APPS.PARENT_ID FROM APPS INNER JOIN APP_TYPES ON APPS.APPTYPE_ID = APP_TYPES.ID INNER JOIN APP_STATUS ON APPS.STATUS = APP_STATUS.ID WHERE (APPS.STATUS = :APP_STATUS)";
        }

        public string PassportDetails()
        {
            return @"Select ""PassportNo"" FROM BI_ARP.""ProfilePassport"" WHERE (""ProfileId"" = :Qparam)";
        }
        public string ApplicationInformation()
        {
            return @"SELECT ECC_DETAILS.ECC_VALIDITY,ECC_DETAILS.LATEST_TRAVEL,ECC_DETAILS.ECC_EXPIRY,ECC_DETAILS.ICARD,ECC_DETAILS.ICR,ECC_DETAILS.REMARKS,BI_ARP.""ProfilePassport"".""PassportNo"",BI_ARP.""ProfilePassport"".""IssuedAt"",BI_ARP.""ProfilePassport"".""Expiry"" AS PassportExpiry FROM BI_VAIS_2.ECC_DETAILS,BI_ARP.""ProfilePassport"",BI_VAIS_2.APPS WHERE BI_ARP.""ProfilePassport"".""ProfileId"" = BI_VAIS_2.APPS.PROFILE_ID AND (BI_VAIS_2.ECC_DETAILS.APP_ID = :APP_ID)";
        }
        public string ApplicationID()
        {
            return "SELECT PROFILE_ID FROM APPS WHERE (ID = :Qparam)";
        }
        public string ApplicationStatus()
        {
            return "SELECT STATUS_DESC FROM APP_STATUS INNER JOIN APPS ON APPS.STATUS = APP_STATUS.ID WHERE (APPS.ID = :Qparam)";
        }

        public string ParentExist()
        {
            return "SELECT PARENT_ID FROM APPS WHERE (ID = :Qparam )";
        }
        public string ReferenceID()
        {
            return "SELECT REF_NO FROM APPS WHERE (ID = :Qparam)";
        }
        public string UserEmail()
        {

            return "SELECT BI_ESERVICES.USERS.USERNAME FROM BI_ESERVICES.USERS INNER JOIN BI_ESERVICES.TRANSACTIONS ON BI_ESERVICES.USERS.USER_ID = BI_ESERVICES.TRANSACTIONS.USER_ID WHERE (BI_ESERVICES.TRANSACTIONS.REFERENCE_NO = :Qparam)";
        }
        public string DeroDate()
        {
            return "SELECT DERO_DATE FROM ECC_DETAILS WHERE (APP_ID =: Qparam)";
        }
        public string Processed_Date()
        {

            return "Select DATE_PROCESSED FROM ECC_DETAILS WHERE (APP_ID =:Qparam)";
        }
        public string Citizenship()
        {
            return @"SELECT ""Nationality"" FROM BI_ARP.""LkCountries"" WHERE(""Alpha3Code"" = :Qparam)";
        }

        public string RejectionNote()
        {
            return "SELECT REG_NOTE FROM ECC_DETAILS WHERE (APP_ID = :APP_ID)";
        }

        public string ApplicationGRID() {
            return "SELECT APPS.ID , APPS.REF_NO , ECC_DETAILS.REVIEWED_BY, ECC_DETAILS.APPROVED_BY FROM APPS INNER JOIN ECC_DETAILS ON APPS.ID = ECC_DETAILS.APP_ID WHERE (APPS.ID = :APP_ID)";
        }
        public string Country() {
            return @"SELECT ""Country"" FROM BI_ARP.""LkCountries"" WHERE(""Alpha3Code"" = :Qparam)";
        }
        public string Relation() {
            return "SELECT LEGAL_GUARDIAN_RELATION FROM ECC_DETAILS WHERE(APP_ID = :Qparam)";
        }
        public string Downgradechk() {
            return "SELECT DOWNGRADED FROM ECC_DETAILS WHERE(APP_ID = :Qparam)";
        }
    }
}
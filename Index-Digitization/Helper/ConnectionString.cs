using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using Dapper;

namespace BIIS_PORTAL.Index_Digitization.Helper
{
    public class ConnectionString
    {
        public OracleConnection GetConnection()
        {
            //BI_VAIS_2_OracleDataAccessClient
            String connection = ConfigurationManager.ConnectionStrings["BI_INDEX"].ToString();

            return new OracleConnection(connection);
        }
        public string IndexMain()
        {
            return "SELECT PROFILE_INFORMATION.ID , PROFILE_INFORMATION.FULLNAME, PROFILE_INFORMATION.NATIONALITY , DOCUMENT_INFORMATION.PASSPORT_NO FROM  PROFILE_INFORMATION JOIN DOCUMENT_INFORMATION ON PROFILE_INFORMATION.ID = DOCUMENT_INFORMATION.PROFILEID";
        }
        public string PersonalInformationPage()
        {
            return "SELECT * FROM PROFILE_INFORMATION WHERE (ID = :ID)";
        }
        public string DocumentInformationPage() {

            return "SELECT * FROM DOCUMENT_INFORMATION WHERE (PROFILEID = :ID)";
        }
        public string FileInformation()
        {
            return "SELECT * FROM DOCUMENT_FILE WHERE (PROFILEID = : ID) ORDER BY BY_DATE DESC";
        }
        public string Visatype() {
            return "SELECT ID , DOCUMENT_TYPE FROM VISA_TYPE";
        }
        public string InformationLogs() {
            return "SELECT ID , BY_FULLNAME,BY_DATE FROM PROFILE_INFORMATION WHERE (ID = :ID)";
        }
        public string ReportGrid() {
            return "SELECT PROFILE_INFORMATION.ID , PROFILE_INFORMATION.FULLNAME, PROFILE_INFORMATION.NATIONALITY , DOCUMENT_INFORMATION.PASSPORT_NO, DOCUMENT_INFORMATION.VISA_TYPE FROM  PROFILE_INFORMATION JOIN DOCUMENT_INFORMATION ON PROFILE_INFORMATION.ID = DOCUMENT_INFORMATION.PROFILEID";
        }
        public string GetAllReportGrid() {

            return "SELECT * FROM DOCUMENT_INFORMATION INNER JOIN PROFILE_INFORMATION ON PROFILE_INFORMATION.ID = DOCUMENT_INFORMATION.PROFILEID";
        }
        public string CertificateInformation() {

            return "SELECT ID , PROFILEID , FILE_BLOB1, FILE_BLOB2, BY_DATE FROM CERTIFICATE WHERE (PROFILEID = :PROFILEID)";
        }
        public string FileDownloadInformation() {
            return "SELECT * FROM DOCUMENT_FILE WHERE (ID = : ID)";
        }
    }
}
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.personal_record.model;


namespace BIIS_PORTAL.personal_record.Helper
{
    public class connectionstring 
    {
        public OracleConnection GetConnection()
        {
            //BI_ASIS_OracleDataAccessClient
            String connection = ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ToString();

            return new OracleConnection(connection); ;
        }
        public string GetPersonalInformation()
        {
            return "SELECT LASTNAME , FIRSTNAME , MIDDLENAME , BIRTHDATE , SEX , EMAIL , MOBILE_NO , PERMA_ADDRESS, TIN, SSS_NO, GSIS_NO, PAGIBIG_NO, PHILHEALTH_NO FROM PDS_PERSONAL WHERE (USER_ID = :USER_ID)";
        }

        public string GetMedicalInformation()
        {
            return "SELECT * FROM VACCINATION_RECORDS WHERE (USER_ID = :USER_ID)";
        }

        public string GetProcessingInformation()
        {
            return "SELECT * FROM PAYROLL_DOCSREQ WHERE (USER_ID = :USER_ID) AND (STATUS = '0')";
        }

        public string GetForProcessingInformation()
        {
            return "SELECT PAYROLL_DOCSREQ.*, EMP_INFO.FULLNAME FROM PAYROLL_DOCSREQ INNER JOIN EMP_INFO ON PAYROLL_DOCSREQ.CREATED_BY = EMP_INFO.USER_ID WHERE (PAYROLL_DOCSREQ.STATUS = '0') AND (DOCUMENT_ID = '0')";
        }

        public string GetForProcessingDisbursmentInformation()
        {
            return "SELECT PAYROLL_DOCSREQ.*, EMP_INFO.FULLNAME FROM PAYROLL_DOCSREQ INNER JOIN EMP_INFO ON PAYROLL_DOCSREQ.CREATED_BY = EMP_INFO.USER_ID WHERE (PAYROLL_DOCSREQ.STATUS = '0') AND (DOCUMENT_ID = '1')";
         }

        public string GetReleasedInformation()
        {
            return "SELECT PAYROLL_DOCSREQFILES.*, EMP_INFO.FULLNAME FROM PAYROLL_DOCSREQFILES INNER JOIN EMP_INFO ON PAYROLL_DOCSREQFILES.UP_BY_USER_ID = EMP_INFO.USER_ID WHERE (PAYROLL_DOCSREQFILES.USER_ID = :USER_ID) AND (PAYROLL_DOCSREQFILES.STATUS = '1')";
        }


        public string GetForReleasingInformation()
        {
            return "SELECT PAYROLL_DOCSREQ.*, EMP_INFO.FULLNAME FROM PAYROLL_DOCSREQ INNER JOIN EMP_INFO ON PAYROLL_DOCSREQ.UP_BY_USER_ID = EMP_INFO.USER_ID WHERE (PAYROLL_DOCSREQ.STATUS = '1') AND (DOCUMENT_ID = '0')";
        }

        public string GetForReleasingDisbursmentInformation()
        {
            return "SELECT PAYROLL_DOCSREQ.*, EMP_INFO.FULLNAME FROM PAYROLL_DOCSREQ INNER JOIN EMP_INFO ON PAYROLL_DOCSREQ.UP_BY_USER_ID = EMP_INFO.USER_ID WHERE (PAYROLL_DOCSREQ.STATUS = '1') AND (DOCUMENT_ID = '1')";
        }

        public string DownloadInformation()
        {
            return "SELECT USER_ID, DOCUMENT_NAME, DOCUMENT_TYPE, DOCUMENT_BLOB FROM PAYROLL_DOCSREQFILES WHERE (ID = :ID) AND DOCUMENT_BLOB IS NOT NULL";
        }

        public string GetFullname()
        {
            return "SELECT FULLNAME FROM EMP_INFO WHERE (USER_ID = :USER_ID)";
        }
        //public string GetHealthCheckDone() {
        //    return "SELECT COUNT(*) FROM HEALTH_DECLERATION WHERE (USER_ID = :USER_ID) AND (BY_DATE )"
        //}



    }

}
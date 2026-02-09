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
using DevExpress.Web;
using DevExpress.XtraPrinting;
using System.Web.Services;
using System.Web.Script.Serialization;
//using System.Net.Http;
//using System.Net.Http.Headers;
using Newtonsoft.Json;
using System.Threading;
using System.Xml.Serialization;
using System.Xml;
using System.Text;
using Newtonsoft.Json.Linq;
using System.Net;
using BIIS_PORTAL.annualreport.models;
using static BIIS_PORTAL.annualreport.models.EvaluationModel;
using static BIIS_PORTAL.annualreport.models.EvaluationClass;

namespace BIIS_PORTAL.annualreport.models
{
    public class EvaluationQuery
    {
        EvaluationModel em = new EvaluationModel();
        EvaluationClass ec = new EvaluationClass();

        public async Task<IEnumerable<GridLists>> GetMainGridLists(string locationCode)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                //return await connection.QueryAsync<GridLists>(sql: @"SELECT a.ID, a.APPTYPE_ID, at.NAME AS APPTYPE, CONCAT(ad.FIRST_NAME, (' ' || ad.LAST_NAME)) AS APPLICANT, a.OFFICE_ID, a.APPOINTMENT_DATE, a.ICARD_NO, a.REF_NO, a.USER_TYPE, a.APP_PROFILE_ID, a.ACR_PAPER_BASED AS APB, a.OL_TRANS_ID AS OLTID FROM ARIS_REGISTRATIONS a LEFT JOIN APP_TYPES at ON at.ID = a.APPTYPE_ID LEFT JOIN ARIS_PROFILE ad ON ad.REG_ID = a.ID WHERE (a.OFFICE_ID = :LOCATIONCODE) AND a.STATUS = '3' AND a.APPOINTMENT_DATE >= trunc(sysdate) ORDER BY a.APPOINTMENT_DATE ASC", new { LOCATIONCODE = locationCode });
                return await connection.QueryAsync<GridLists>(sql: @"SELECT a.ID, a.APPTYPE_ID, at.NAME AS APPTYPE, CONCAT(ad.FIRST_NAME, (' ' || ad.LAST_NAME)) AS APPLICANT, a.OFFICE_ID, a.ICARD_NO, a.REF_NO, a.USER_TYPE, a.APP_PROFILE_ID, a.ACR_PAPER_BASED AS APB, a.OL_TRANS_ID AS OLTID FROM ARIS_REGISTRATIONS a LEFT JOIN APP_TYPES at ON at.ID = a.APPTYPE_ID LEFT JOIN ARIS_PROFILE ad ON ad.REG_ID = a.ID WHERE a.APPTYPE_ID='086' AND a.STATUS = '3' ORDER BY a.APPOINTMENT_DATE ASC", new { LOCATIONCODE = locationCode });
        }

        public async Task<IEnumerable<GridLists_ExemtedReleased>> GetMainGridLists_ExemtedReleased(string locationCode)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<GridLists_ExemtedReleased>(sql: @"SELECT a.ID, a.REGISTRATION_ID AS ARIS_REG_ID, ar.OL_TRANS_ID, a.REF_NO, CONCAT(ap.FIRST_NAME, (' ' || ap.LAST_NAME)) AS APPLICANT_NAME, a.ICARD_NO, ads.OPS_BY_USERNAME, ads.OPS_DATE, a.APPTYPE_ID FROM APPS a LEFT JOIN ARIS_REGISTRATIONS ar ON ar.ID = a.REGISTRATION_ID LEFT JOIN ARIS_PROFILE ap ON ap.REG_ID = a.REGISTRATION_ID LEFT JOIN ARIS_DETAILS ads ON ads.APP_ID = a.ID WHERE a.APPTYPE_ID='086' AND a.STATUS='9' AND ads.PAYMENT_TYPE='EXEMPTED' AND a.OFFLOC_ID = :LOCATIONCODE ", new { LOCATIONCODE = locationCode });
        }

        public async Task<IEnumerable<GridLists_RePrintOPS>> GetMainGridLists_RePrintOPS(string locationCode)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<GridLists_RePrintOPS>(sql: @"SELECT a.ID, a.REGISTRATION_ID AS ARIS_REG_ID, ar.OL_TRANS_ID, a.REF_NO, CONCAT(ap.FIRST_NAME, (' ' || ap.LAST_NAME)) AS APPLICANT_NAME, a.ICARD_NO, a.OPS_ID AS OPS_NO, ads.OPS_BY_USERNAME, ads.OPS_DATE, a.APPTYPE_ID FROM APPS a LEFT JOIN ARIS_REGISTRATIONS ar ON ar.ID = a.REGISTRATION_ID LEFT JOIN ARIS_PROFILE ap ON ap.REG_ID = a.REGISTRATION_ID LEFT JOIN ARIS_DETAILS ads ON ads.APP_ID = a.ID WHERE a.APPTYPE_ID='086' AND a.STATUS='5' AND a.OFFLOC_ID = :LOCATIONCODE ", new { LOCATIONCODE = locationCode });

        }

        public async Task<IEnumerable<GridLists_PaidOR>> GetMainGridLists_Paid(string locationCode)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<GridLists_PaidOR>(sql: @"SELECT a.ID, a.REGISTRATION_ID AS ARIS_REG_ID, ar.OL_TRANS_ID, a.REF_NO, CONCAT(ap.FIRST_NAME, (' ' || ap.LAST_NAME)) AS APPLICANT_NAME, a.ICARD_NO, a.OR_ID AS OR_NO, ads.OR_BY_USERNAME, ads.OR_DATE, a.APPTYPE_ID FROM APPS a LEFT JOIN ARIS_REGISTRATIONS ar ON ar.ID = a.REGISTRATION_ID LEFT JOIN ARIS_PROFILE ap ON ap.REG_ID = a.REGISTRATION_ID LEFT JOIN ARIS_DETAILS ads ON ads.APP_ID = a.ID WHERE a.APPTYPE_ID='086' AND a.STATUS='9' AND a.ACR_PAPER_BASED='0' AND a.OFFLOC_ID = :LOCATIONCODE ", new { LOCATIONCODE = locationCode });
        }

        public async Task<IEnumerable<OPSResponse>> GetSavedOPS(string appid)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OPSResponse>(sql: @"SELECT a.ID, b.NAME, a.ITEM_FEE AS PRICE, a.QTY FROM APP_FEES a LEFT JOIN ITM_FEES b ON b.ID = a.ITMFEE_ID WHERE a.APP_ID = :APP_ID AND a.STATUS IS NULL ", new { APP_ID = appid });
        }

        public async Task<IEnumerable<OPSResponse>> GetPaidOR(string appid)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OPSResponse>(sql: @"SELECT a.ID, b.NAME, a.ITEM_FEE AS PRICE, a.QTY FROM APP_FEES a LEFT JOIN ITM_FEES b ON b.ID = a.ITMFEE_ID WHERE a.APP_ID = :APP_ID AND a.STATUS='PAID' ", new { APP_ID = appid });
        }

        public async Task<IEnumerable<OL_AppDetails>> GetOLAppDetails(string value)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OL_AppDetails>(sql: @"SELECT ID, CONCAT(FIRST_NAME, (' ' || LAST_NAME)) AS FULLNAME, OTHER_NAME, DOB, GENDER, CIVIL_STATUS, VISA_TYPE, COUNTRY_CITIZENSHIP FROM ARIS_PROFILE WHERE REG_ID = :REG_ID ", new { REG_ID = value });
        }

        public async Task<IEnumerable<OL_PassportDetails>> GetOLPassportDetails(string value)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OL_PassportDetails>(sql: @"SELECT * FROM ARIS_PASSPORT_DETAILS WHERE REG_ID = :REG_ID ", new { REG_ID = value });
        }

        public async Task<IEnumerable<OL_AddressInfo>> GetOLAddressInfo(string value)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OL_AddressInfo>(sql: @"SELECT * FROM ARIS_ADDRESS_DETAILS WHERE REG_ID = :REG_ID ", new { REG_ID = value });
        }
        public async Task<IEnumerable<OL_SpouseInfo>> GetOLSpouseInfo(string value)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OL_SpouseInfo>(sql: @"SELECT ID, CONCAT(FIRST_NAME, (' ' || LAST_NAME)) AS FULLNAME, OTHER_NAME, DOB, GENDER, CIVIL_STATUS, VISA_TYPE, COUNTRY_CITIZENSHIP, PASSPORT_NO, DATE_ISSUED, ACR_ICARD_NO, ICR_NO FROM ARIS_SPOUSE_DETAILS WHERE REG_ID = :REG_ID ", new { REG_ID = value });
        }
        public async Task<IEnumerable<OL_Petitioner1>> GetOLPetitioner1(string value)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OL_Petitioner1>(sql: @"SELECT * FROM ARIS_PETITIONER_DETAILS WHERE REG_ID = :REG_ID ", new { REG_ID = value });
        }
        public async Task<IEnumerable<OL_Petitioner2>> GetOLPetitioner2(string value)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OL_Petitioner2>(sql: @"SELECT VISA_TYPE,ACR_ICARD_NO,RELATION,CONCAT(FIRST_NAME, (' ' || LAST_NAME)) AS FULLNAME,OTHER_NAME,COUNTRY_CITIZENSHIP,POSITION,CONTRACT_EXPIRY,MONTHLY_GROSS,AEP_NO,EXPIRY_DATE,ADDRESS FROM ARIS_PETITIONER_DETAILS WHERE REG_ID = :REG_ID ", new { REG_ID = value });
        }
        public async Task<IEnumerable<OL_Dependents>> GetOLDependents(string value)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<OL_Dependents>(sql: @"SELECT * FROM ARIS_DEPENDENT_DETAILS WHERE REG_ID = :REG_ID ", new { REG_ID = value });
        }
        public async Task<IEnumerable<PaymentVerificationLists>> GetPaymentVerificationSearchBy_ApplicID(string value)
        {
            using (IDbConnection connection = GetConnection_Annrep_mastercq())
                return await connection.QueryAsync<PaymentVerificationLists>(sql: @"SELECT DISTINCT APPLIC_ID, LASTNAME || ', ' || FIRSTNAME || ' ' || MIDDLENAME AS FULLNAME, BDATE, CTRY_CITZ, APPLIC_DESC, ORNO, ORDATE FROM ANNUALREPORT_MASTER WHERE APPLIC_ID = :APPLIC_ID ", new { APPLIC_ID = value });
        }
        public async Task<IEnumerable<PaymentVerificationLists>> GetPaymentVerificationSearchBy_ORNO(string value)
        {
            using (IDbConnection connection = GetConnection_Annrep_mastercq())
                return await connection.QueryAsync<PaymentVerificationLists>(sql: @"SELECT DISTINCT APPLIC_ID, LASTNAME || ', ' || FIRSTNAME || ' ' || MIDDLENAME AS FULLNAME, BDATE, CTRY_CITZ, APPLIC_DESC, ORNO, ORDATE FROM ANNUALREPORT_MASTER WHERE ORNO = :ORNO ", new { ORNO = value });
        }
        public async Task<IEnumerable<PaymentVerificationLists>> GetPaymentVerificationSearchBy_Details(string qry)
        {
            using (IDbConnection connection = GetConnection_Annrep_mastercq())
                return await connection.QueryAsync<PaymentVerificationLists>(sql: @qry);
        }
    }
}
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
using Newtonsoft.Json;
using System.Threading;
using System.Xml.Serialization;
using System.Xml;
using System.Text;
using Newtonsoft.Json.Linq;
using System.Net;
using BIIS_PORTAL.ecc.cls;
using static BIIS_PORTAL.ecc.cls.EccModels;
using static BIIS_PORTAL.ecc.cls.EccClass;

namespace BIIS_PORTAL.ecc.cls
{
    public class EccQuery
    {
        EccModels em = new EccModels();
        EccClass ec = new EccClass();

        public async Task<IEnumerable<GridLists_ForProfileVerification>> GetMainGridLists_ForProfileVerification(string locationCode)
        {
            //using (IDbConnection connection = GetConnection_EServices())
            //    return await connection.QueryAsync<GridLists_ForProfileVerification>(sql: @"SELECT t.TRANSACTION_ID, t.REFERENCE_NO, p.ARPS_ID, p.SSRN_NO, p.PROFILE_ID AS APPLICANT_PROFILE_ID, CONCAT(p.FIRSTNAME, (' ' || p.LASTNAME || ' ' || p.SUFFIX)) AS APPLICANT_NAME, t.APPOINTMENT_DATE, s.SERVICE_NAME, s.SERVICE_CODE  FROM BI_ESERVICES.TRANSACTIONS t LEFT JOIN BI_ESERVICES.SERVICES s ON s.SERVICE_ID = t.SERVICE_ID LEFT JOIN BI_ESERVICES.OFFICES o ON o.OFFICE_ID = t.OFFICE_ID LEFT JOIN BI_ESERVICES.PROFILE_INFORMATION p ON p.USER_ID = t.USER_ID LEFT JOIN BI_ESERVICES.COUNTRIES c ON c.COUNTRY_ID = p.CITIZENSHIP_COUNTRY_ID WHERE s.SERVICE_CODE='604' AND (t.STATUS_ID='1' OR t.STATUS_ID='2')  AND o.LOCATION_CODE = :LOCATIONCODE AND t.APPOINTMENT_DATE >= trunc(sysdate)", new { LOCATIONCODE = locationCode });
            //using (IDbConnection connection = GetConnection_EServices())
            //    return await connection.QueryAsync<GridLists_ForProfileVerification>(sql: @"SELECT t.TRANSACTION_ID, t.REFERENCE_NO, p.ARPS_ID, p.SSRN_NO, p.PROFILE_ID AS APPLICANT_PROFILE_ID, CONCAT(p.FIRSTNAME, (' ' || p.LASTNAME || ' ' || p.SUFFIX)) AS APPLICANT_NAME, t.APPOINTMENT_DATE, s.SERVICE_NAME, s.SERVICE_CODE  FROM BI_ESERVICES.TRANSACTIONS t LEFT JOIN BI_ESERVICES.SERVICES s ON s.SERVICE_ID = t.SERVICE_ID LEFT JOIN BI_ESERVICES.OFFICES o ON o.OFFICE_ID = t.OFFICE_ID LEFT JOIN BI_ESERVICES.PROFILE_INFORMATION p ON p.USER_ID = t.USER_ID LEFT JOIN BI_ESERVICES.COUNTRIES c ON c.COUNTRY_ID = p.CITIZENSHIP_COUNTRY_ID WHERE s.SERVICE_CODE='604' AND (t.STATUS_ID='1' OR t.STATUS_ID='2')  AND o.LOCATION_CODE = :LOCATIONCODE", new { LOCATIONCODE = locationCode });
            using (IDbConnection connection = GetConnection_EServices())
                return await connection.QueryAsync<GridLists_ForProfileVerification>(sql: @"SELECT t.TRANSACTION_ID, t.REFERENCE_NO, p.ARPS_ID, p.SSRN_NO, p.PROFILE_ID AS APPLICANT_PROFILE_ID, CONCAT(p.FIRSTNAME, (' ' || p.LASTNAME || ' ' || p.SUFFIX)) AS APPLICANT_NAME, t.APPOINTMENT_DATE, s.SERVICE_NAME, s.APPLIC_CODE AS SERVICE_CODE  FROM BI_ESERVICES.TRANSACTIONS t LEFT JOIN BI_ESERVICES.SERVICES s ON s.SERVICE_ID = t.SERVICE_ID LEFT JOIN BI_ESERVICES.OFFICES o ON o.OFFICE_ID = t.OFFICE_ID LEFT JOIN BI_ESERVICES.PROFILE_INFORMATION p ON p.USER_ID = t.USER_ID LEFT JOIN BI_ESERVICES.COUNTRIES c ON c.COUNTRY_ID = p.CITIZENSHIP_COUNTRY_ID WHERE s.APPLIC_CODE='605' AND (t.STATUS_ID='1' OR t.STATUS_ID='2')  AND o.LOCATION_CODE = :LOCATIONCODE", new { LOCATIONCODE = locationCode });
        }

        //public async Task<IEnumerable<GridLists_ARPS>> GetARPSGridLists_ProfileVerification(string srchdata)
        //{
        //    using (IDbConnection connection = GetConnectionVAIS2())
        //        return await connection.QueryAsync<GridLists_ARPS>(sql: @"SELECT p.Id, p.SSRN, p.LastName, p.FirstName, p.MiddleName, p.Suffix, p.BirthDate, p.Sex, p.Citizenship, p.CivilStatus, pp.PassportNo, pp.IssuedAt, pp.Expiry, pfr.Face FROM BI_ARP.Profile p LEFT JOIN BI_ARP.ProfileFaceRecog pfr ON pfr.ProfileId = p.Id LEFT JOIN BI_ARP.ProfilePassport pp ON pp.ProfileId = p.Id WHERE CATSEARCH(p.CQ_SEARCH, :SRCHDATA, NULL) > 0", new { SRCHDATA = srchdata });
        //}

        public async Task<IEnumerable<GridLists_ForEvaluation>> GetMainGridLists_ForEvaluation(string locationCode)
        {
            using (IDbConnection connection = GetConnectionVAIS2())
                return await connection.QueryAsync<GridLists_ForEvaluation>(sql: @"SELECT * FROM APPS a WHERE a.APPTYPE_ID = '605' AND a.OFFLOC_ID = :OFFLOC_ID AND a.STATUS IN ('3','4') ", new { OFFLOC_ID = locationCode });
        }

    }
}
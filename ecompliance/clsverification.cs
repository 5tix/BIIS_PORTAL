using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ecompliance
{
    public class clsverification
    {
        public static OracleConnection GetConnectionESERVICES()
        {
            String connection = ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ToString();
            return new OracleConnection(connection);
        }
        public OracleConnection GetConnection()
        {
            String connection = ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ToString();
            return new OracleConnection(connection);
        }

        public async Task<IEnumerable<MainGridLists>> GetMainGridListsEccB(string tmpStatus)
        {
            //eccb
            //using (IDbConnection connection = GetConnectionESERVICES())
            //    return await connection.QueryAsync<MainGridLists>(sql: @"SELECT a.TRANSACTION_ID, a.REFERENCE_NO, b.PASSPORT_NO, CONCAT(b.FIRSTNAME, (' ' || b.LASTNAME)) AS APPLICANT, b.DOB, b.GENDER, b.CITIZENSHIP, a.DATE_CREATED FROM TRANSACTIONS a INNER JOIN EFORMS_PASSPORT b ON a.REFERENCE_NO = b.REFERENCE_NO WHERE a.SERVICE_ID='da6ecfdd-d1a7-4ab7-860d-c5f077d44eb7' AND a.STATUS_ID = :STATUS_ID", new { STATUS_ID = tmpStatus });
            //using (IDbConnection connection = GetConnectionESERVICES())
            //    return await connection.QueryAsync<MainGridLists>(sql: @"SELECT a.ID, a.REF_NO, b.PASSPORT_NO, CONCAT(b.FIRSTNAME, (' ' || b.LASTNAME)) AS APPLICANT, b.DOB, b.GENDER, b.CITIZENSHIP, a.CREATED FROM BI_VAIS_2.APPS a INNER JOIN  EFORMS_PASSPORT b ON a.REF_NO = b.REFERENCE_NO WHERE a.APP_NAME = 'VISA WAIVER (ONLINE)' AND a.STATUS = :STATUS ORDER BY a.CREATED ASC", new { STATUS = tmpStatus });
            using (IDbConnection connection = GetConnectionESERVICES())
                return await connection.QueryAsync<MainGridLists>(sql: @"SELECT a.ID, a.REF_NO, b.PASSPORT_NO, CONCAT(b.FIRSTNAME, (' ' || b.LASTNAME)) AS APPLICANT, b.DOB, b.SEX, b.CITZ, a.APP_NAME, a.CREATED FROM BI_VAIS_2.APPS a INNER JOIN  BI_VAIS_2.APP_PROFILES b ON a.ID = b.APP_ID WHERE a.APP_NAME = 'ECC B (ONLINE)' AND a.STATUS = :STATUS ORDER BY a.CREATED ASC", new { STATUS = tmpStatus });
        }

        public async Task<IEnumerable<MainGridLists>> GetMainGridListsVisaWaiver(string tmpStatus)
        {
            //visa waiver
            //using (IDbConnection connection = GetConnectionESERVICES())
            //    return await connection.QueryAsync<MainGridLists>(sql: @"SELECT a.TRANSACTION_ID, a.REFERENCE_NO, b.PASSPORT_NO, CONCAT(b.FIRSTNAME, (' ' || b.LASTNAME)) AS APPLICANT, b.DOB, b.GENDER, b.CITIZENSHIP, a.DATE_CREATED FROM TRANSACTIONS a INNER JOIN EFORMS_PASSPORT b ON a.REFERENCE_NO = b.REFERENCE_NO WHERE a.SERVICE_ID='16CACC70E1CD49628E254BC316F88034' AND a.STATUS_ID = :STATUS_ID", new { STATUS_ID = tmpStatus });
            //using (IDbConnection connection = GetConnectionESERVICES())
            //    return await connection.QueryAsync<MainGridLists>(sql: @"SELECT a.ID, a.REF_NO, b.PASSPORT_NO, CONCAT(b.FIRSTNAME, (' ' || b.LASTNAME)) AS APPLICANT, b.DOB, b.SEX, b.CITZ, a.APP_NAME, a.CREATED FROM BI_VAIS_2.APPS a INNER JOIN  BI_VAIS_2.APP_PROFILES b ON a.ID = b.APP_ID WHERE a.APP_NAME = 'VISA WAIVER (ONLINE)' AND a.STATUS = :STATUS ORDER BY a.CREATED ASC", new { STATUS = tmpStatus });
            using (IDbConnection connection = GetConnectionESERVICES())
                return await connection.QueryAsync<MainGridLists>(sql: @"SELECT a.ID, a.REF_NO, b.PASSPORT_NO, CONCAT(b.FIRSTNAME, (' ' || b.LASTNAME)) AS APPLICANT, b.DOB, b.SEX, b.CITZ, a.APP_NAME, a.CREATED FROM BI_VAIS_2.APPS a INNER JOIN  BI_VAIS_2.APP_PROFILES b ON a.ID = b.APP_ID WHERE a.APPTYPE_ID = '110' AND a.STATUS = :STATUS ORDER BY a.CREATED ASC", new { STATUS = tmpStatus });
        }

        public class MainGridLists
        {
            public string ID { get; set; }
            public string REF_NO { get; set; }
            public string PASSPORT_NO { get; set; }
            public string APPLICANT { get; set; }
            public DateTime DOB { get; set; }
            public string SEX { get; set; }
            public string CITZ { get; set; }
            public string APP_NAME { get; set; }
            public DateTime CREATED { get; set; }
        }

        public class AppProfilesPassport
        {
            public string PASSPORT_NO { get; set; }
            public string LASTNAME { get; set; }
            public string FIRSTNAME { get; set; }
            public DateTime DOB { get; set; }
            public string SEX { get; set; }
            public string CITZ { get; set; }
        }

    }
}
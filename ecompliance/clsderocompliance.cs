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
    public class clsderocompliance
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

        public async Task<IEnumerable<MainGridLists>> GetMainGridLists(string tmpStatus)
        {
            using (IDbConnection connection = GetConnectionESERVICES())
                return await connection.QueryAsync<MainGridLists>(sql: @"SELECT a.ID,a.REFERENCE_NO, b.PASSPORT_NO, CONCAT(b.FIRSTNAME, (' ' || b.LASTNAME)) AS APPLICANT, b.DOB, b.CITIZENSHIP, a.STATUS,a.COMPLIANCE_TYPE,a.DATE_CREATED FROM ECOMPLIANCE a INNER JOIN EFORMS_PASSPORT b ON a.REFERENCE_NO = b.REFERENCE_NO  WHERE STATUS=:STATUS", new { STATUS = tmpStatus });
        }

        public class MainGridLists
        {
            public string ID { get; set; }
            public string REFERENCE_NO { get; set; }
            public string PASSPORT_NO { get; set; }
            public string APPLICANT { get; set; }
            public DateTime DOB { get; set; }
            public string CITIZENSHIP { get; set; }
            public string STATUS { get; set; }
            public string COMPLIANCE_TYPE { get; set; }
            public DateTime DATE_CREATED { get; set; }
        }

        public async Task<IEnumerable<DeroHitGridLists>> GetDeroHitGridLists(string refno)
        {
            using (IDbConnection connection = GetConnectionESERVICES())
                return await connection.QueryAsync<DeroHitGridLists>(sql: @"SELECT ID,USERID_HITS,REFERENCE_NO,DERO_CONTROLNO,STATUS,DATE_CREATED FROM ECOMPLIANCE_DEROHITS WHERE REFERENCE_NO=:REFERENCE_NO", new { REFERENCE_NO = refno });
        }

        public class DeroHitGridLists
        {
            public string ID { get; set; }
            public string USERID_HITS { get; set; }
            public string REFERENCE_NO { get; set; }
            public string DERO_CONTROLNO { get; set; }
            public string STATUS { get; set; }
            public DateTime DATE_CREATED { get; set; }
        }
    }
}
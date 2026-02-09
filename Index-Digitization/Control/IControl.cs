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

namespace BIIS_PORTAL.Index_Digitization.Control
{
    public class IControl : ConnectionString
    {
        //ProfileInformation
        public async Task<IEnumerable<IndexProfileReturnValue>> GetProfileInformationPage(string ProfileID)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = PersonalInformationPage();
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ProfileID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<IndexProfileReturnValue>(query, parameters);
            }
        }
        //DocumentInformation
        public async Task<IEnumerable<IndexProfileReturnValue>> GetDocumentInformationPage(string ProfileID)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = DocumentInformationPage();
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ProfileID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<IndexProfileReturnValue>(query, parameters);
            }
        }
        //GridReporting
        public async Task<IEnumerable<IndexProfileInformationModel>> GetIndexInformationReport()
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = GetAllReportGrid();
                return await connection.QueryAsync<IndexProfileInformationModel>(query);
            }
        }
        //DocumentInformation
        public async Task<IEnumerable<IndexFileReturnValue>> GetFileInformation(string ApplicationID)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = FileInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ApplicationID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<IndexFileReturnValue>(query, parameters);
            }
        }
        //MainGridInformation
        public async Task<IEnumerable<IndexProfileReturnValue>> GetIndexInformation()
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = IndexMain();
                var parameters = new OracleDynamicParameters();
                return await connection.QueryAsync<IndexProfileReturnValue>(query, parameters);
            }
        }

        //ProfileInformationLogs
        public async Task<IEnumerable<IndexProfileReturnValue>> GetProfileLogs(string ProfileID)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = InformationLogs();
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", ProfileID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<IndexProfileReturnValue>(query, parameters);
            }
        }

        //DocumentCertificateInformation
        public async Task<IEnumerable<IndexCertificateModel>> GetCertificateInformation(string ProfileID)
        {
            using (IDbConnection connection = GetConnection())
            {
                string query = CertificateInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("PROFILEID", ProfileID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<IndexCertificateModel>(query, parameters);
            }
        }
        public async Task<IndexFileReturnValue> GetFileDownloadInformation(string DocumentID)
        {
            using (IDbConnection connection = GetConnection())
            {
                var FileQuery = FileDownloadInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("ID", DocumentID, OracleMappingType.NVarchar2);
                return await connection.QuerySingleOrDefaultAsync<IndexFileReturnValue>(FileQuery, parameters);
            }
        }
        public async Task<IndexOrderReceipt> GetFeeInformation(string ID)
        {
            using (IDbConnection connection = GetConnection())
                return await connection.QuerySingleOrDefaultAsync<IndexOrderReceipt>("SELECT * FROM FEE_INFO WHERE (PROFILE_ID = :ID)", new { ID = ID });
        }
        public async Task<IEnumerable<IndexOrderReceipt>> GetFeeInformationAsync(string ID)
        {
            using (IDbConnection connection = GetConnection())
                return await connection.QueryAsync<IndexOrderReceipt>("SELECT * FROM FEE_INFO WHERE (PROFILE_ID = :ID)", new { ID = ID });
        }





    }
}
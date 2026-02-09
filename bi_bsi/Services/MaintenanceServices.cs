using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Threading.Tasks;
using Dapper;
using Dapper.Oracle;
using Oracle.ManagedDataAccess.Client;
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Helper;
using System.Data;
using BIIS_PORTAL.bi_bsi.Model;

namespace BIIS_PORTAL.bi_bsi.Services
{
    public class MaintenanceServices : Transaction, IApplicationCommand
    {

        private bool disposedValue;
        //Microservices For Maintenance Module

        //Application Count
        public async Task<int> GetMaintenanceEvaluationAsyncAll(string evaluation, string compliance = null, string cancelation = null)
        {
            return await dbConnection.ExecuteScalarAsync<int>("SELECT COUNT(*) FROM APPLICATIONS WHERE (APP_STATUS_ID = :Evaluation) OR (APP_STATUS_ID = :Compliance) OR (APP_STATUS_ID = :Cancelation)", new
            {
                Evaluation = evaluation
            ,
                Compliance = compliance
            ,
                Cancelation = cancelation

            });
        }
        //Application UpdatePayment
        public async Task UpdateApplicationPayment(string referenceno)
        {

            try
            {
                await StartTransaction();

                await trconnection.ExecuteAsync(sql: "UPDATE APPLICATIONS SET APP_STATUS_ID =  '6' WHERE (REFERENCE_NO = :REFERENCE_NO)", param: new { REFERENCE_NO = referenceno });
                await trconnection.ExecuteAsync(sql: "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = '6' WHERE REFERENCE_NO = :REFERENCE_NO AND STATUS_ID != '99'", param: new { REFERENCE_NO = referenceno });

                await CommitTransaction();

            }
            catch (Exception ex) { await RollBackTransaction(); }

        }
        //Application File Update
        public Task<int> UpdateApplicationFileInformation(DocumentModel documentInformation)
        {
            throw new NotImplementedException();
        }
        //Application Information
        public async Task<IEnumerable<ApplicationModel>> GetApplicationInformationAsync()
        {
            return await dbConnection.QueryAsync<ApplicationModel>(sql: "SELECT * FROM APPLICATIONS WHERE (APP_STATUS_ID != '0')");
        }
        public void Dispose()
        {
            throw new NotImplementedException();
        }
    }
}
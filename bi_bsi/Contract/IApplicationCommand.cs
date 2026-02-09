using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Threading.Tasks;
using BIIS_PORTAL.bi_bsi.Model;

namespace BIIS_PORTAL.bi_bsi.Contract
{
    public interface IApplicationCommand : IDisposable
    {
        Task UpdateApplicationPayment(string referenceno);
        Task<IEnumerable<ApplicationModel>> GetApplicationInformationAsync();
        Task<int> GetMaintenanceEvaluationAsyncAll(string evaluation, string compliance = null, string cancelation = null);
        Task<int> UpdateApplicationFileInformation(DocumentModel documentInformation);
    }
}
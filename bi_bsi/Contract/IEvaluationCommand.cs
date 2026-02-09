using BIIS_PORTAL.bi_bsi.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using static BIIS_PORTAL.bi_bsi.Services.EvaluationService;

namespace BIIS_PORTAL.bi_bsi.Contract
{
    public interface IEvaluationCommand : IDisposable
    {
        Task<IEnumerable<DocumentModel>> GetDocumentImageInformation(string applicationID);
        Task<IEnumerable<DependentModel>> GetDependentInformation(string dependentID);
        Task<IEnumerable<DocumentModel>> GetDocumentImageDependentInformation(string applicationID);
        Task<IEnumerable<CashApplicationModel>> GetDependentApplicID(string applicationID);
        Task<IEnumerable<CashApplicationModel>> GetCashCodeApplicID(string applicationID);
        Task<UpdateImageClass> GetCurrentLatestImage(string imageID);
        Task<UpdateImageClass> GetCurrentDependentLatestImage(string dependentID);
        Task<int> UpdateLatestImage(UpdateImageClass updateClass);
        Task<int> UpdateLatestImageDependent(UpdateImageClass updateClass);
        Task<int> UpdateDependentInformation(DependentModel dependentModel);
        Task<int> UpdateDependentStatus(DependentStatus dependentStatus, string ID);
        Task<int> DependentApprovedAcount(string ID = null);
    }
}
using BIIS_PORTAL.bi_bsi.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Contract
{
    interface IIssuanceCommand : IDisposable
    {
        Task<IEnumerable<IssuanceModel>> GetIssuanceInformationAsync(string status, string status1 = null);
        Task<IEnumerable<IssuanceInformationModel>> GetIssuanceRecordsAsync(string applicatioID);
        Task<IEnumerable<IssuanceInformationModel>> GetRecordsInformation(string recordsID);
        Task<IEnumerable<IssuanceFileModel>> GetRecordsAttachment(string recordsID);
    }
}
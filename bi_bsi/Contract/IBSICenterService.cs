using BIIS_PORTAL.bi_bsi.Model;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Contract
{
    interface IBSICenterService : IDisposable
    {
        Task<IEnumerable<APIRecordsModel>> GetRecordsInformationAsync(string status);
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class MultipleQueryModel
    {
        public IEnumerable<ApplicationModel> ApplicationInformation { get; set; }
        public IEnumerable<ApplicationModel> PrincipalInformation { get; set; }
        public IEnumerable<CashApplicationModel> TransactionCodeInformation { get; set; }
        public IEnumerable<IssuanceModel> IssuanceApplicationInformation { get; set; }
        public IEnumerable<IssuanceModel> IssuanceClientInformation { get; set; }
    }
}
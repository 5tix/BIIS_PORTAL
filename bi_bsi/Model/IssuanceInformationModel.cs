using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class IssuanceInformationModel : IssuanceModel
    { 
        public string ID { get; set; }
        public string CASH_CODE { get; set; }
        public string APPLCATION_ID { get; set; }
        public string REMARKS { get; set; }
        public string STATUS { get; set; }
    }
}
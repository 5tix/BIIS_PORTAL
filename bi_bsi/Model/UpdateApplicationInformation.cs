using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class UpdateApplicationInformation
    {
        public string ID { get; set; }
        public string APP_ID { get; set; }
        public string APP_STATUS_ID { get; set; }
        public string STATUS_ID { get; set; }
        public string APPROVED_BY { get; set; }
        public DateTime APPROVED_DATE { get; set; }
        public string EVALUATED_BY { get; set; }
        public string RECOMMENDED_BY { get; set; }
        public string RELEASED_BY { get; set; }
        public string SIG_ACTION { get; set; }
    }
}
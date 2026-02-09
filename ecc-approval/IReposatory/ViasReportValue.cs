using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.ecc_approval.IReposatory
{
    public class ViasReportValue
    {
        public DateTime ECC_VALIDITY { get; set; }
        public DateTime LATEST_TRAVEL { get; set; }
        public DateTime ECC_EXPIRY { get; set; }
        public string ICARD { get; set;}
        public string ICR { get; set; }
        public string REMARKS { get; set; }
        public string PassportNo { get; set; }
        public DateTime PassportExpiry { get; set; }
        public string IssuedAt { get; set; }
        public string REF_NO { get; set; }
        public string ID { get; set; }
        public string REG_NOTE { get; set; }
        public string REVIEWED_BY { get; set; }
        public string APPROVED_BY { get; set; }
       

    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Index_Digitization.IRepository
{
    public class IndexOrderReceipt : IndexDocumentReturnValue
    {
        //public string ID { get; set; }
        public string PROFILE_ID { get; set; }
        public string ORMNO { get; set; }
        public DateTime ORMDATE { get; set; }
        public string ORENO { get; set; }
        public DateTime OREDATE { get; set; }
        public string BY_UID { get; set; }
        public string BY_NAME { get; set; }
    }
}
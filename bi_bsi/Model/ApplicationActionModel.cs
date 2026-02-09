using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ApplicationActionModel
    {
        public string ID { get; set; }
        public string IP_ADDRESS { get; set; }
        public string APP_ID { get; set; }
        public string USER_ID { get; set; }
        public string ACT_TAKEN { get; set; }
        public string TRANSACTION_CODE { get; set; }
        public DateTime ACT_DATE { get; set; }
        public string REFERENCE_NO { get; set; }
        public string ACTION_DATE { get; set; }
        public string FULLNAME { get; set; }

    }
}
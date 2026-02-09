using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_ims.Models
{
    public class ModifyRecordLogs
    {
        public string ID { get; set; }
        public string ISSUANCE_ID { get; set; }
        public string USER_ID { get; set; }
        public string FULLNAME { get; set; }
        public string ACTION { get; set; }
        public string OLD_VALUES { get; set; }
        public string NEW_VALUES { get; set; }
        public DateTime? DATE_CREATED { get; set; }
        public byte? IS_DELETED { get; set; }
    }
}
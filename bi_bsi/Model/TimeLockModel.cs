using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class TimeLockModel
    {
        //private string app_id;
        public string ID { get; set; }
        public string APP_ID { get; set; }
        public DateTime TIME_LOCK { get; set; }
        public string BY_NAME { get; set; }
        public string BY_UID { get; set; }
        public string TIME_ELAPSED { get; set; }
        public string TRANSACTION_CODE { get; set; }
    }
}
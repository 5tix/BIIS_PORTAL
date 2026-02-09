using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class EmailLogsModel : ClientEmailContent
    {
        public string ID { get; set; }
        public string APP_ID { get; set; }
        public string BY_UID { get; set; }
        public string BY_NAME { get; set; }
        public DateTime DATE_CREATED { get; set; }
    }
}
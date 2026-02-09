using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class EmailModel
    { 
        public string ID { get; set; }
        public string PROVIDER { get; set; }
        public string EMAIL { get; set; }
        public string PASSWORD { get; set; }
        public string SMTP { get; set; }
        public int PORT { get; set; }
        public string STATUS { get; set; }
        public string EMAIL_SENT { get; set; }
    }
}
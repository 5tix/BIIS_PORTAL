using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class LegalOfficerModel
    {
        public string ID { get; set; }
        public string NAME { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public int IS_DELETED { get; set; }
    }
}
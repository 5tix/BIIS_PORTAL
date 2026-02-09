using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.ojas.Models
{
    public class OjaMstr : BI_Ojas.Models.Models.OjaMstr
    {
        public string POB_PROVINCE_LABEL { get; set; }
        public string POB_MUNICIPALITY_LABEL { get; set; }
    }
}
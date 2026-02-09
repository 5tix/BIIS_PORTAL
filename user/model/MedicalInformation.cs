using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.personal_record.model
{
    public class MedicalInformation
    {
        public string ID { get; set; }
        public DateTime GIVEN_DATE { get; set; }
        public string GIVEN_BY { get; set; }
        public string LOT_NO { get; set; }
        public DateTime EXPIRY_DATE { get; set; }
        public string BRAND { get; set; }
        public string DOSE_COUNT { get; set; }


    }
}
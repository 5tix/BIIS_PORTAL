using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.personal_record.model
{
    public class Personalinformation
    {
        public string USER_ID { get; set; }
        public string LASTNAME { get; set; }
        public string FIRSTNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public DateTime BIRTHDATE { get; set; }
        public string SEX { get; set; }
        public string EMAIL { get; set; }
        public string MOBILE_NO { get; set; }
        public string PERMA_ADDRESS { get; set; }

    }
}
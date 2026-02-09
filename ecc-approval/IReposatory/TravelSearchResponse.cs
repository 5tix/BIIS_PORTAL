using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.ecc_approval.IReposatory
{
    public class TravelSearchResponse
    {
        public string TRAVEL_ID { get; set; }
        public string LASTNAME { get; set; }
        public string GIVENNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public DateTime? BDATE { get; set; }
        public string GENDER { get; set; }
        public string CTRY_CITZ { get; set; }
        public string TRAVEL_TYPE { get; set; }
        public DateTime? TRAVEL_DATE { get; set; }
        public string TRAVEL_PORT { get; set; }
        public string FLIGHT_NO { get; set; }
        public string ORIGIN { get; set; }
        public string DESTINATION { get; set; }
        public string TRAVEL_DOC_NUM { get; set; }
        public string FULLNAME { get; set; }
    }
}
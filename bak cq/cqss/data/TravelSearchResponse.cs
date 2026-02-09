using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.cqss.data
{
    public class TravelSearchResponse
    {
        public object TRAVEL_ID { get; set; }
        public object LASTNAME { get; set; }
        public object GIVENNAME { get; set; }
        public object MIDDLENAME { get; set; }

        object _bdate;

        public object BDATE
        {
            get { return _bdate; }
            set 
            { 
                if(value != null)
                {
                    _bdate = value.ToString().Replace("12:00:00 AM", "");
                }
            }
        }
        public object GENDER { get; set; }
        public object CTRY_CITZ { get; set; }
        public object TRAVEL_TYPE { get; set; }
        public object TRAVEL_DATE { get; set; }
        public object TRAVEL_PORT { get; set; }
        public object FLIGHT_NO { get; set; }
        public object ORIGIN { get; set; }
        public object DESTINATION { get; set; }
        public object TRAVEL_DOC_NUM { get; set; }
        public object FULLNAME { get; set; }

        public object ADMIT_STATUS { get; set; }

        public string DataSource { get; set; }



        //public String PRIMARY_ACTION_TYPE { get; set; }
        //public object LAST_ACTION_TYPE { get; set; }
        //public String WORKSTATION { get; set; }
        //public String PRIMARY_OFFICER { get; set; }
        //public String PRIMARY_NOTES { get; set; }




    }
}
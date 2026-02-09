using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.cqss.data
{
    public class AnnualSearchResponse
    {
        public object ID { get; set; }
        public object ICARD_NO { get; set; }
        public object VISA_TYPE { get; set; }
        public object LAST_NAME { get; set; }
        public object FIRST_NAME { get; set; }
        public object MIDDLE_NAME { get; set; }
        
        object _bdate;
        public object DOB
        {
            get { return _bdate; }
            set
            {
                if (value != null)
                {
                    _bdate = value.ToString().Replace("12:00:00 AM", "");
                }
            }
        }
        public object GENDER { get; set; }
        public object COUNTRY_CITIZENSHIP { get; set; }
        

    }






}
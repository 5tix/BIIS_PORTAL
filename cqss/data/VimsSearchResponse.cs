using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.cqss.data
{
    public class VimsSearchResponse
    {
        public object APPLIC_ID { get; set; }
        public object PROFILE_ID { get; set; }
        public object LASTNAME { get; set; }
        public object FIRSTNAME { get; set; }
        public object MIDDLENAME { get; set; }
       // public object PLUSTNAME { get { return LASTNAME + ", " + FIRSTNAME + " " + MIDDLENAME; } }

        object _bdate;
        public object BDATE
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
        public object CTRY_CITZ { get; set; }
        public object APPLIC_DESC { get; set; }
        public object ORDATE { get; set; }
      
    }
}
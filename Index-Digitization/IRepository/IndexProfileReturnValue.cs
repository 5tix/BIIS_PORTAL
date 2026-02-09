using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Index_Digitization.IRepository
{
    public class IndexProfileReturnValue : IndexDocumentReturnValue
    {
        public string ID { get; set; }
        public string FIRSTNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public string LASTNAME { get; set; }
        public string GENDER { get; set; }
        public string NATIONALITY { get; set; }
        public string CIVIL_STATUS { get; set; }
        public DateTime BIRTH_DATE { get; set; }
        public string ADDRESS { get; set; }
        public string PLACE_OF_BIRTH { get; set; }
        public string PASSPORT_NO { get; set; }
        public string VISA_TYPE { get; set; }
        public string CITIZENSHIP { get; set; }
        public string BY_USERID { get; set; }
        public string BY_FULLNAME { get; set; }
        public DateTime BY_DATE { get; set; }
        public string FULLNAME {
            get => $"{LASTNAME} {FIRSTNAME} {MIDDLENAME}";
        }



    }
}
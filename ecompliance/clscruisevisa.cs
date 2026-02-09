using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.ecompliance
{
    public class clscruisevisa
    {
        public class DeroSearchList
        {
            public List<DeroList> DeroList { get; set; }
        }

        public class DeroList
        {
            public string CTRL_NO { get; set; }
            public string DERO_TYPE { get; set; }
            public string DERO_STATUS { get; set; }
            public string SURNAME { get; set; }
            public string FIRSTNAME { get; set; }
            public string MIDDLENAME { get; set; }
            public object BIRTHDATE { get; set; }
            public object PASSPORT_NO { get; set; }
            public string ORD_REF_NO { get; set; }
            public float SCORE { get; set; }
            public float PPHIT { get; set; }
        }



        public class deroLoad
        {
            public string PassportNo { get; set; }
            public string FirstName { get; set; }
            public string LastName { get; set; }
            public string ScoreLimit { get; set; }
        }

        public class interpolNominalSearch
        {
            public string lastName { get; set; }
            public string firstName { get; set; }
            public string dob { get; set; }
        }

        public class interpolNominalDetails
        {
            public string itemId { get; set; }
        }

        public class interpolTDawnSLTDSearch
        {
            public string din { get; set; }
            public string countryOfRegistration { get; set; }
            public string typeOfDocument { get; set; }
        }

        public class interpolTDawnSLTDDetails
        {
            public string itemId { get; set; }
        }
    }
}
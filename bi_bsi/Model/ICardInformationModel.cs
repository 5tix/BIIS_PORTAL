using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ICardInformationModel
    {

        //PARAMETERS
        public string PPNO { get; set; }
        public string BDATE { get; set; }



        public string SSRNID { get; set; }
        public string ACRNUMBER { get; set; }
        public string LASTNAME { get; set; }
        public string FIRSTNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public string ALIASNAME { get; set; }
        public string GENDER { get; set; }
        public DateTime BIRTHDATE { get; set; }
        public string VISA { get; set; }
        public string CTRY_CODE { get; set; }
        public string STATUS_DESCRIPTION { get; set; }
        public string FULLNAME {
            get => $"{LASTNAME} {MIDDLENAME} {FIRSTNAME}";
        }

    }
}
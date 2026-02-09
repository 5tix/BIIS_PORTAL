using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.cqss.data
{
    public class RmfSearchResponse
    {
        public float SCORE { get; set; }
        public string CTRL_NO { get; set; }
        public string DERO_TYPE { get; set; }
        public string SURNAME { get; set; } = "";
        public string FIRSTNAME { get; set; } = "";
        public string MIDDLENAME { get; set; }
        public DateTime? BIRTHDATE { get; set; }
        public string SEX { get; set; }
        public string CITIZENSHIP { get; set; }
        public string PASSPORT_NO { get; set; } = "";
        public DateTime? DOC_DATE { get; set; }
        public string CASE_NO { get; set; }
        public string CASE_DESC { get; set; }
        public string CASE_AUTH { get; set; }
        public string ORD_REF_NO { get; set; }
        public DateTime ORD_DATE { get; set; }
        public DateTime DAT_ENT { get; set; }
        public string ORD_BY { get; set; }
        public string DERO_STATUS { get; set; }

        public string DERO_STATUS_DISPLAY_TEXT => (DERO_STATUS == "1") ? "ACTIVE" : "LIFTED";
        public string USERID { get; set; }



    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class DependentModel
    {
        public string ID { get; set; }
        public string PRINCIPAL_ID { get; set; }
        public string FIRST_NAME { get; set; }
        public string MIDDLE_NAME { get; set; }
        public string LAST_NAME { get; set; }
        public string FULLNAME { get; set; }
        public DateTime DOB { get; set; }
        public string GENDER { get; set; }
        public string CIVIL_STATUS { get; set; }
        public string CITIZENSHIP_ID { get; set; }
        public string PASSPORT_NO { get; set; }
        public string RESIDENTIAL_ADDRESS { get; set; }
        public string BIRTH_PLACE { get; set; }
        public DateTime PASSPORT_ISSUANCE_DATE { get; set; }
        public string PASSPORT_ISSUANCE_PLACE { get; set; }
        public string FATHER_NAME { get; set; }
        public string MOTHER_NAME { get; set; }
        public string STATUS { get; set; }
        public string SHORT_NAME { get; set; }
        public string STATUS_DESC { get; set; }
    }
}
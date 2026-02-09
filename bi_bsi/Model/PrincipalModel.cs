using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class PrincipalModel : FileInformationModel
    {
        public string ID { get; set; }
        public string APPLICATION_ID { get; set; }
        public string FIRST_NAME { get; set; }
        public string MIDDLE_NAME { get; set; }
        public string LAST_NAME { get; set; }
        public string ALIAS { get; set; }
        public DateTime DOB { get; set; }
        public string GENDER { get; set; }
        public string CIVIL_STATUS { get; set; }
        public string EMAIL_ADDRESS { get; set; }
        public string MOBILE_NO { get; set; }
        public string ADDRESS { get; set; }
        public string FATHER_NAME { get; set; }
        public string MOTHER_NAME { get; set; }
        public string BIRTH_PLACE { get; set; }
        public string PASSPORT_NO { get; set; }
        public DateTime PASSPORT_ISSUANCE_DATE { get; set; }
        public string PASSPORT_ISSUANCE_PLACE { get; set; }
        public string COUNTRY_NAME { get; set; }
        public string CITIZENSHIP_ID { get; set; }
        public string FULLNAME
        {
            get {
                return $"{LAST_NAME} {FIRST_NAME} {MIDDLE_NAME}";
            }
        }
        public string AsJson {
            get {
                return $"PPNO={PASSPORT_NO}&LASTNAME={LAST_NAME}&FIRSTNAME={FIRST_NAME}MIDDLENAME={MIDDLE_NAME}&BDATE={DOB.ToString("MM/dd/yyyy")}&GENDER={GENDER.Substring(0, 1)}";
            }
        }
        public string FATHERS { get; set; }
        public string MOTHERS { get; set; }

    }
}
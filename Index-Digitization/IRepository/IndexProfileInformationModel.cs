using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Index_Digitization.IRepository
{
    public class IndexProfileInformationModel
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
        public string FULLNAME { get; set; }
        public string VISA_TYPE { get; set; }
        public string CITIZENSHIP { get; set; }
        public string PROFILEID { get; set; }
        public string SSRN { get; set; }
        public string ACR_NO { get; set; }
        public string ICR_NO { get; set; }
        public string IDENTIFICATION_CERTIFICATE { get; set; }
        public DateTime EXPIRY_VISA { get; set; }
        public string PASSPORT_ISSUANCE { get; set; }
        public DateTime PASSPORT_EXPIRY { get; set; }
        public string NAME_SPOUSE { get; set; }
        public string BY_USERID { get; set; }
        public string BY_FULLNAME { get; set; }
        public DateTime BY_DATE { get; set; }

    }
}
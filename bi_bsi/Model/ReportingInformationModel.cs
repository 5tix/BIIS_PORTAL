using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ReportingInformationModel : FileInformationModel
    {
        private string passport_issuance_place;
        private string alias;

        public string ID { get; set; }
        public string PROFILEID { get; set; }
        public string PRINCIPAL_ID { get; set; }
        public string REFERENCE_NO { get; set; }
        public DateTime DOB { get; set; }
        public string GENDER { get; set; }
        public string FIRST_NAME { get; set; }
        public string MIDDLE_NAME { get; set; }
        public string LAST_NAME { get; set; }
        public string ALIAS {
            get => alias = String.IsNullOrWhiteSpace(alias) ? null : alias;
            set => alias = value ?? null;
        }
        public string NATIONALITY { get; set; }
        public string OPS_NO { get; set; }
        public string OPS_BY { get; set; }
        public DateTime OPS_DATE { get; set; }
        public string OR_NO { get; set; }
        public string OR_BY { get; set; }
        public string RELEASED_BY { get; set; }
        public DateTime OR_DATE { get; set; }
        public DateTime APPOINTMENT_DATE { get; set; }
        public DateTime OATH_TAKEN { get; set; }
        public string PFIRST_NAME { get; set; }
        public string PMIDDLE_NAME { get; set; }
        public string PLAST_NAME { get; set; }
        public DateTime PDOB{ get; set; }
        public string PGENDER { get; set; }
        public string BIRTH_PLACE { get; set; }
        public string PBIRTH_PLACE { get; set; }
        public string SHORT_NAME { get; set; }
        public string PSHORT_NAME { get; set; }
        public string PASSPORT_NO { get; set; }
        public DateTime PASSPORT_ISSUANCE_DATE { get; set; }
        public string PASSPORT_ISSUANCE_PLACE {

            get => passport_issuance_place = String.IsNullOrWhiteSpace(passport_issuance_place) ? "NO INFORMATION ENCODED" : passport_issuance_place;
            set => passport_issuance_place = value ?? "NO INFORMATION ENCODED";
        }
        public string PPASSPORT_NO { get; set; }
        public DateTime PPASSPORT_ISSUANCE_DATE { get; set; }
        public string PPASSPORT_ISSUANCE_PLACE { get; set; }
        public string COUNTRY_NAME { get; set; }
        public string CITIZENSHIP { get; set; }
        public string TRANSACTION_CODE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public DateTime APPROVED_DATE { get; set; }
        public string CASH_CODE { get; set; } 
        public string PCASH_CODE { get; set; } 



        public string FULLNAME
        {
            get {
                return $"{LAST_NAME}, {FIRST_NAME} {MIDDLE_NAME}";
            }
        }

        public string PFULLNAME {

            get {
                return $"{PLAST_NAME}, {PFIRST_NAME} {PMIDDLE_NAME}";
            }
        }
    }
}
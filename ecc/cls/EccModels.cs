using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.ecc.cls
{
    public class EccModels
    {
        public class GridLists_ForProfileVerification
        {
            public string TRANSACTION_ID { get; set; }
            public string REFERENCE_NO { get; set; }
            public string ARPS_ID { get; set; }
            public string SSRN_NO { get; set; }
            public string APPLICANT_PROFILE_ID { get; set; }
            public string APPLICANT_NAME { get; set; }
            public DateTime APPOINTMENT_DATE { get; set; }
            public string SERVICE_NAME { get; set; }
            public string SERVICE_CODE { get; set; }
        }

        public class GridLists_ARPS
        {
            public decimal SCORE { get; set; }
            public string Id { get; set; }
            public string SSRN { get; set; }
            public string FullName { get; set; }
            public string LastName { get; set; }
            public string FirstName { get; set; }
            public string MiddleName { get; set; }
            public string Suffix { get; set; }
            public DateTime BirthDate { get; set; }
            public string Sex { get; set; }
            public string Citizenship { get; set; }
            public string CivilStatus { get; set; }
            public string PassportNo { get; set; }
            public string IssuedAt { get; set; }
            public DateTime Expiry { get; set; }
            public byte[] Face { get; set; }
        }

        public class GridLists_ForEvaluation
        {
            public string ID { get; set; }
            public string REF_NO { get; set; }
            public string PROFILE_ID { get; set; }
            public string SSRN { get; set; }
        }

        public class TravelSearchResponse
        {
            public string TRAVEL_ID { get; set; }
            public string LASTNAME { get; set; }
            public string GIVENNAME { get; set; }
            public string MIDDLENAME { get; set; }
            public DateTime? BDATE { get; set; }
            public string GENDER { get; set; }
            public string CTRY_CITZ { get; set; }
            public string TRAVEL_TYPE { get; set; }
            public DateTime TRAVEL_DATE { get; set; }
            public string TRAVEL_PORT { get; set; }
            public string FLIGHT_NO { get; set; }
            public string ORIGIN { get; set; }
            public string DESTINATION { get; set; }
            public string TRAVEL_DOC_NUM { get; set; }
            public string FULLNAME { get; set; }

        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.cqss.data
{
    public class ICardSearchResponse
    {
        
            public string SSRNID { get; set; }
            
            public string ACRNUMBER { get; set; }
            public string LASTNAME { get; set; }
            public string GIVENNAME { get; set; }
            public string MIDDLENAME { get; set; }
            public string ALIASNAME { get; set; }
            public string CIVILSTATUS { get; set; }
            public string SPOUSENAME { get; set; }
            public string SPOUSENATIONALITY { get; set; }
            public string FULLNAME { get; set; }
            public string NATIONALITY { get; set; }
            public string BIRTHDATE { get; set; }
            public string BIRTHPLACE { get; set; }
            public int AGE { get; set; }
            public string GENDER { get; set; }
            public string PASSPORT_NUM { get; set; }
            public string PASSPORT_ISSUEDATE { get; set; }
            public string PASSPORT_EXPIRYDATE { get; set; }
            public string VISA_VALIDITY { get; set; }
            public string VISA_NUMBER { get; set; }
            public object VISA_DATE { get; set; }
            public string VISA_CONSULATE { get; set; }
            public string VISA_TYPE { get; set; }
            public string VISA_CATEGORY { get; set; }
            public string ACR_ISSUEDATE { get; set; }
            public string ACR_ISSUEPLACE { get; set; }
            public string RESIDENCE_CERT_NUM { get; set; }
            public string RESIDENCE_CERT_NUM_DATE { get; set; }
            public string ADDRESS1 { get; set; }
            public string ADDRESS2 { get; set; }
            public string ADDRESS3 { get; set; }
            public string TOWN { get; set; }
            public string CITY { get; set; }
            public string ZIPCODE { get; set; }
            public string FULL_ADDRESS { get; set; }
            public int PROCESS_STATUS { get; set; }
            public int ACTIVE_STATUS { get; set; }
            public int REPROCESS_STATUS { get; set; }
            public string COUNTRYNAME { get; set; }
            public string COUNTRYCODE { get; set; }
            public string ACTIVE_STATUS_DESC { get; set; }
            public string SPOUSE_COUNTRYNAME { get; set; }
            public string FRONT_IMG { get; set; }
            public string SIDE_IMG { get; set; }
            public string SIGNATURE_IMG { get; set; }
            public string UNPAID_AR { get; set; }

       
    }
}
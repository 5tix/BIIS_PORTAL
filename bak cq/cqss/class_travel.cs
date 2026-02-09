using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using BIIS_PORTAL.arp.reports;
using Dapper;

namespace BIIS_PORTAL.cqss
{
    public class class_travel
    {
        public string LASTNAME { get; set; }
        public string GIVENNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public string PLUSTNAME { get { return LASTNAME + ", " + GIVENNAME + " " + MIDDLENAME; } }
        public string TRAVEL_ID { get; set; }
        public DateTime? BDATE { get; set; }
        public string GENDER { get; set; }
        public string CTRY_CITZ { get; set; }
        public string TRAVEL_DOC_NUM { get; set; }
        public string TRAVEL_TYPE { get; set; }
        public DateTime? TRAVEL_DATE { get; set; }
        public string FLIGHT_NO { get; set; }
        public string TRAVEL_PORT { get; set; }
        public string PRIMARY_OFFICER { get; set; }
        public string ADMIT_STATUS { get; set; }
        public int PERIOD_OF_STAY { get; set; }
        public string PRIMARY_ACTION_TYPE { get; set; }
        public string PRIMARY_NOTES { get; set; }

    }
    public class class_dero 
    {
        public string SURNAME { get; set; }
        public string FIRSTNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public string PLUSTNAME1 { get { return SURNAME + ", " + FIRSTNAME + " " + MIDDLENAME; } }
        public string CTRL_NO { get; set; }
        public string DERO_TYPE { get; set; }
        public string FULLNAME { get; set; }
        public DateTime? BIRTHDATE { get; set; }
        public string SEX { get; set; }
        public string CITIZENSHIP { get; set; }
        public string PASSPORT_NO { get; set; }
        public DateTime? DAT_ENT { get; set; }
        public string CASE_NO { get; set; }
        public string CASE_DESC { get; set; }
        public string CASE_AUTH { get; set; }
        public string ORD_REF_NO { get; set; }
        public DateTime ORD_DATE { get; set; }
        public string ORD_BY { get; set; }
        public string DERO_STATUS { get; set; }    
        public string derotypes { get { return DERO_STATUS == "1" ? "ACTIVE" : "LIFTED"; } }
        
    }
    
    public class BiopageResponse
    {
        public byte[] BIOPAGE { get; set; }
       // public byte[] BIOPAGE { get { return BIOPAGE == "": ? " "; } }
        public byte[] FACIAL2 { get; set; }
        public byte[] FINGERPRINT { get; set; }

    }
   
}
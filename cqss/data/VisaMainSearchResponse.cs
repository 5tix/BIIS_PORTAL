using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.cqss.data
{
    public class VisaMainSearchResponse
    {
        public object ID { get; set; }
        public object APPTYPE_ID { get; set; }
        public object APP_NAME { get; set; }
        public object OFFLOC_ID { get; set; }
        public object REF_NO { get; set; }
        public string STATUS { get; set; }
        public string StatusDisplay
        {
            get
            {
                if (STATUS == "69")
                {
                    return "COMPLETED";
                }
                else if (STATUS == "5")
                {
                    return "FOR PAYMENT";
                }
                else if (STATUS == "3")
                {
                    return "FOR EVALUATION";
                }
                else if (STATUS == "1")
                {
                    return "FOR VERIFICATION";
                }
                else if (STATUS == "4")
                {
                    return "FOR COMPLIANCE";
                }
                else if (STATUS == "0")
                {
                    return "CANCELLED";
                }
                else if (STATUS == "99")
                {
                    return "INACTIVE";
                }
                else if (STATUS == "41")
                {
                    return "FOR VERIFICATION";
                }
                if (STATUS == "9")
                {
                    return "FOR RELEASING";
                }
                else
                {
                    return STATUS + " " + "N/A";
                }
            }
        }
        public object OR_ID { get; set; }
        public object EOR_ID { get; set; }
        public object OPS_ID { get; set; }
        public object ISSUE_DATE { get; set; }
        public object VISA_TYPE { get; set; }
        public object VISA_CATEGORY { get; set; }
        public object VISA_VALIDITY { get; set; }
        public object PASSPORT_NO { get; set; }
        public object PASSPORT_EXP { get; set; }
        public object FIRSTNAME { get; set; }
        public object MIDDLENAME { get; set; }
        public object LASTNAME { get; set; }
        public object DOB { get; set; }
        public object GENDER { get; set; }
        public object CITIZENSHIP { get; set; }
        public object CREATED { get; set; }

    }
}
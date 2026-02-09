using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.user.model
{
    public class PayrollInformation
    {

        public string ID { get; set; }
        public string USER_ID { get; set; }
        public string STATUS { get; set; }
        public string DOCUMENT_TYPE { get; set; }
        public string DOCUMENT_ID { get; set; }
        public string DOCUMENT_PERIOD { get; set; }
        public string CREATED_BY { get; set; }
        public string UP_BY_USER_ID { get; set; }
        public string UP_BY_FULLNAME { get; set; }
        public DateTime UP_DATE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public string DOCUMENT_NAME { get; set; }
        public byte[] DOCUMENT_BLOB { get; set; }
        public string FULLNAME { get; set; }

    }
}
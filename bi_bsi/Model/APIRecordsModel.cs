using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class APIRecordsModel
    {
        public string ID { get; set; }
        public string TRANSACTION_CODE { get; set; }
        public string REFERENCE_NO { get; set; }
        public string STATUS_DESC { get; set; }
        public string REMARKS { get; set; }
        public string SERVICE_NAME { get; set; }
        public string SERVICE_ID { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public string FIRST_NAME { get; set; }
        public string MIDDLE_NAME { get; set; }
        public string LAST_NAME { get; set; }
        public string FULLNAME { get { return $"{ FIRST_NAME } { MIDDLE_NAME } { LAST_NAME }"; } }

    }
}
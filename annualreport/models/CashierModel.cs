using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.annualreport.models
{
    public class CashierModel
    {
        public class ClientApplication
        {
            public string applicID { get; set; }
            public string referenceNo { get; set; }
            public string opsNo { get; set; }
            public string fullName { get; set; }
            public string profileID { get; set; }
            public string transactionID { get; set; }
            public string icardNo { get; set; }
            public string paymentYears { get; set; }
            public int hasExpress { get; set; }
            public int hasMisc { get; set; }
            public string orNumber { get; set; }
            public string expressNumber { get; set; }
            public string nameFormatted
            {
                get
                {
                    string[] splitname2 = fullName.Split(',');
                    return string.Format("{0}{1}", splitname2[0], splitname2[1].Substring(1, 1));
                }
            }
        }

        public class Cashier
        {
            public string userID { get; set; }
            public string fullName { get; set; }
            public string locationCode { get; set; }
            public string tellerCode { get; set; }
            public string nameFormatted
            {
                get
                {
                    string[] splitname2 = fullName.Split(',');
                    return string.Format("{0}{1}", splitname2[0], splitname2[1].Substring(1, 1));
                }
            }
        }
       
        public class iCardApplication
        {
            public string iCardNo { get; set; }
            public string mOrNo { get; set; }
            public string eOrno { get; set; }
            public string assessorName { get; set; }
            public string assessorLocation { get; set; }
            public string tellerName { get; set; }
            public string year { get; set; }
            public string remarks { get; set; }
        }
    }
}
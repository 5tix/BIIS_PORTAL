using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class IssuanceModel : ApplicationModel
    {
        private string stringdate;
        public string ID { get; set; }
        public string APPLICATION_ID { get; set; }
        public DateTime DATE_ORDER { get; set; }
        public DateTime DATE_OATH { get; set; }
        public string BY_USERID { get; set; }
        public string BY_FULLNAME { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public string STRINGDATE {
            get => stringdate = DATE_CREATED != DateTime.MinValue ? DATE_CREATED.ToString("MMMM dd, yyyy hh:mm:ss tt") : DateTime.MinValue.ToString();
            set => stringdate = value ?? "Invalid Date";
        }
    }
}
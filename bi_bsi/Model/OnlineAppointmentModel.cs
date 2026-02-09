using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class OnlineAppointmentModel
    {
        public string APPOINTMENT_ID { get; set; }
        public string SERVICE_ID { get; set; }
        public string OFFICE_ID { get; set; }
        public int SLOTS { get; set; }
        public DateTime APPOINTMENT_DATE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public bool IS_DELETED { get; set; }
        public string ACCOUNT_TYPE_ID { get; set; }
        public string APPOINTMENT_DATE_STR { get; set; }
    }
}
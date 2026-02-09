using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class AppointmentModel
    {
        public string ID { get; set; }
        public int SLOTS { get; set; }
        public string APP_ID { get; set; }
        public DateTime APPOINTMENT_DATE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public int IS_DELETED { get; set; }
        public string APPOINTMENT_DATE_STR { get; set; }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class UpdateAppointmentModel
    {
        public string APPOINTMENT_ID { get; set; }
        public string USER_ID { get; set; }
        public string SERVICE_ID { get; set; }
        public string OFFICE_ID { get; set; }
        public string REFERENCE_NO { get; set; }
        public DateTime APPOINTMENT_DATE { get; set; }
        public string STATUS_ID { get; set; }
        public string APP_ID { get; set; }
        public string ID { get; set; }
        public DateTime OATH_TAKEN { get; set; }

    }
}
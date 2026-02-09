using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.batchdero
{
    public class ReportResponse
    {
        public object FLIGHT_NO { get; set; }
        public object SURNAME { get; set; }
        public object FIRSTNAME { get; set; }
        public object MIDDLE_NAME { get; set; }
        public object PASSPORT_NO { get; set; }
        public object DERO_REFERENCE { get; set; }

        public object DERO_NAME { get; set; }
        public object DERO_DOB { get; set; }
        public object DEP_DATE { get; set; }

        public string DERO_TYPE { get; set; }

    }
}
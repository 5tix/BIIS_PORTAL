using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.IntelDivision.Table
{
    public class INTEL_REPORTING
    {

        public string ID { get; set; }

        public string PROFILE_ID { get; set; }

        public string LOC_CODE { get; set; }

        public string STATUS { get; set; }

        public string DOCKET_NO { get; set; }

        public string RELEASED_SIGNBY { get; set; }

        public DateTime RELEASED_SIGNDATE { get; set; }

        public DateTime RELEASED_DATE { get; set; }

        public string REPORTING_SCHED { get; set; }

        public DateTime REPORTING_START { get; set; }

        public string CONTACT_PER_NAME { get; set; }

        public string CONTACT_PER_RELATION { get; set; }

        public string CONTACT_PER_NO { get; set; }

        public string CONTACT_PER_EMAIL { get; set; }

        public string CONTACT_PER_ADDR { get; set; }

        public string REMARKS { get; set; }

        public byte[] PHOTO { get; set; }

        public string END_REASON { get; set; }

        public string END_REMARKS { get; set; }

        public string END_BY { get; set; }

        public byte[] END_FILE_BLOB { get; set; }
        public string END_FILENAME { get; set; }

        public DateTime END_DATE { get; set; }

        public DateTime MODIFIED { get; set; }

        public string MODIFIED_BY { get; set; }

        public string CREATED_BY { get; set; }

        public DateTime CREATED { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            PROFILE_ID = PROFILE_ID.ToUpper();
            LOC_CODE = LOC_CODE.ToUpper();
            STATUS = STATUS.ToUpper();
            DOCKET_NO = DOCKET_NO.ToUpper();
            RELEASED_SIGNBY = RELEASED_SIGNBY.ToUpper();
            REPORTING_SCHED = REPORTING_SCHED.ToUpper();
            CONTACT_PER_NAME = CONTACT_PER_NAME.ToUpper();
            CONTACT_PER_RELATION = CONTACT_PER_RELATION.ToUpper();
            CONTACT_PER_NO = CONTACT_PER_NO.ToUpper();
            CONTACT_PER_EMAIL = CONTACT_PER_EMAIL.ToUpper();
            CONTACT_PER_ADDR = CONTACT_PER_ADDR.ToUpper();
            REMARKS = REMARKS.ToUpper();
            END_REASON = END_REASON.ToUpper();
            END_REMARKS = END_REMARKS.ToUpper();
            END_BY = END_BY.ToUpper();
            MODIFIED_BY = MODIFIED_BY.ToUpper();
            CREATED_BY = CREATED_BY.ToUpper();
        }
    }


}
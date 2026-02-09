using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.IntelDivision.Table
{
    public class REPORTING_HISTORY
    {

        public string ID { get; set; }

        public string REPORT_ID { get; set; }

        public string PROFILE_ID { get; set; }

        public string LOC_CODE { get; set; }

        public int REPORTING_ORDER { get; set; }

        public DateTime REPORTING_SCHED { get; set; }

        public DateTime REPORTING_DATE { get; set; }

        public string REPORT_TO_USERID { get; set; }

        public string REPORT_USERNAME { get; set; }

        public byte[] PHOTO { get; set; }

        public decimal PHOTO_SCORE { get; set; }

        public string PHOTO_REMARKS { get; set; }

        public byte[] FINGERPRINT { get; set; }

        public byte[] FINGERPRINT_TMP { get; set; }

        public decimal FINGER_SCORE { get; set; }

        public string FINGER_REMARKS { get; set; }

        public byte[] SIGNATURE { get; set; }

        public string REMARKS { get; set; }

        public string AFFEXPLAIN_FILENAME { get; set; }

        public byte[] AFFEXPLAIN_FILEBLOB { get; set; }


        public DateTime CREATED { get; set; }

        public string CREATED_BY { get; set; }

        public DateTime MODIFIED { get; set; }

        public string MODIFIED_BY { get; set; }


        public  bool  IsLate
        {
            get
            {
                //date only - no time
                if(DateTime.Now.Date > REPORTING_SCHED.Date)
                {
                    return true;
                }

                return false;
            }
        }

        public void ToUpper()
        {
            ID = ID.ToUpper();
            REPORT_ID = REPORT_ID.ToUpper();
            PROFILE_ID = PROFILE_ID.ToUpper();
            LOC_CODE = LOC_CODE.ToUpper();
            REPORT_TO_USERID = REPORT_TO_USERID.ToUpper();
            REPORT_USERNAME = REPORT_USERNAME.ToUpper();
            PHOTO_REMARKS = PHOTO_REMARKS.ToUpper();
            FINGER_REMARKS = FINGER_REMARKS.ToUpper();
            REMARKS = REMARKS.ToUpper();
            AFFEXPLAIN_FILENAME = AFFEXPLAIN_FILENAME.ToUpper();
            CREATED_BY = CREATED_BY.ToUpper();
            MODIFIED_BY = MODIFIED_BY.ToUpper();
        }
    }



}
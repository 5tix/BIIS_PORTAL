using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.IntelDivision.Table
{
    public class REPORTING_LOC_HISTORY
    {

        public string ID { get; set; }

        public string REPORT_ID { get; set; }

        public string PROFILE_ID { get; set; }

        public string LOC_CODE { get; set; }

        public string REMARKS { get; set; }

        public string FILENAME { get; set; }

        public byte[] FILE_BLOB { get; set; }

        public DateTime CREATED { get; set; }

        public string CREATED_BY { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            REPORT_ID = REPORT_ID.ToUpper();
            PROFILE_ID = PROFILE_ID.ToUpper();
            LOC_CODE = LOC_CODE.ToUpper();
            REMARKS = REMARKS.ToUpper();
            FILENAME = FILENAME.ToUpper();
            CREATED_BY = CREATED_BY.ToUpper();
        }
    }


}
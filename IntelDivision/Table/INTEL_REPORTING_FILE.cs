using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.IntelDivision.Table
{
    public class INTEL_REPORTING_FILE
    {

        public string ID { get; set; }

        public string REPORT_ID { get; set; }

        public byte[] FILE_BLOB { get; set; }

        public string FILE_NAME { get; set; }

        public string FILE_TYPE { get; set; }

        public DateTime CREATED { get; set; }

        public string CREATED_BY { get; set; }

        public DateTime MODIFIED { get; set; }

        public string MODIFIED_BY { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            REPORT_ID = REPORT_ID.ToUpper();
            FILE_NAME = FILE_NAME.ToUpper();
            FILE_TYPE = FILE_TYPE.ToUpper();
            CREATED_BY = CREATED_BY.ToUpper();
            MODIFIED_BY = MODIFIED_BY.ToUpper();
        }
    }

}
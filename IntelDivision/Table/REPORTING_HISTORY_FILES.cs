using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.IntelDivision.Table
{
    public class REPORTING_HISTORY_FILES
    {

        public string ID { get; set; }

        public string REPORTING_HISTORY_ID { get; set; }

        public string REPORTING_FILE_ID { get; set; }


        public void ToUpper()
        {
            ID = ID.ToUpper();
            REPORTING_HISTORY_ID = REPORTING_HISTORY_ID.ToUpper();
            REPORTING_FILE_ID = REPORTING_FILE_ID.ToUpper();
        }
    }


}
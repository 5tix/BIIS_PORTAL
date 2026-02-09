using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.cmar.models
{
    public class OFFICEhead
    {
        public string USER_ID { get; set; }
        public string FULLNAME { get; set; }
        public string TITLE { get; set; }
        public string HEAD_DESIGNATION { get; set; }
    }
    public class cmarPrintModel
    {
        public string USER_ID { get; set; }
        public string FULLNAME { get; set; }
        public string PLANTILLA { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public string TASK { get; set; }
        public int QUANTITY { get; set; }
        public string EMP_NATURE_OF_APPOINTMENT { get; set; }
        public string TASK_TYPE { get; set; }
        public string STATUS { get; set; }
        public string EMP_PRESENT_DIV_CODE { get; set; }
    }
}
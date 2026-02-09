using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.exam.Data
{


    public class EXAM_Q_GROUP
    {
        public string ID { get; set; }
        public string EXAM_ID { get; set; }
        public string GROUP_NAME { get; set; }
        public string GROUP_DESC { get; set; }
        public string GROUP_TYPE { get; set; }
        public decimal SORT_ORDER { get; set; }
        public string UP_BY_USER_ID { get; set; }
        public DateTime UP_BY_DATE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public decimal OptimisticLockField { get; set; }
        public decimal GCRecord { get; set; }
    }


}
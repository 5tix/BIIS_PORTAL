using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.exam.Data
{
    public class EXAM_ACTUAL_GROUP
    {
        public string ID { get; set; }
        public string EXAM_ID { get; set; }
        public string EMP_ID { get; set; }
        public string GROUP_ID { get; set; }
        public decimal POSITION { get; set; }
        public string UP_BY_USER_ID { get; set; }
        public DateTime UP_BY_DATE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public decimal OptimisticLockField { get; set; }
        public decimal GCRecord { get; set; }

        public EXAM_Q_GROUP GroupInfo { get; set; }

        public List<EXAM_ACTUAL_Q> Questions { get; set; } = new List<EXAM_ACTUAL_Q>();
    }

}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.exam.Data
{
   
    public class EXAM_EXAMINATION
    {
        public string ID { get; set; }
        public string COURSE_ID { get; set; }
        public string EXAM_NAME { get; set; }
        public string EXAM_DESC { get; set; }
        public DateTime EXAM_DATE { get; set; }
        public decimal PASSING_RATE { get; set; }
        public decimal MIN_SCORE { get; set; }
        public string STATUS { get; set; }
        public DateTime SCHED_TIME_START { get; set; }
        public DateTime SCHED_TIME_END { get; set; }
        public string EXAM_LOCATION { get; set; }
        public string ADMINISTERED_BY { get; set; }
        public string REMARKS { get; set; }
        public string UP_BY_USER_ID { get; set; }
        public DateTime UP_BY_DATE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public decimal OptimisticLockField { get; set; }
        public decimal GCRecord { get; set; }

        public decimal TIME_REMAINING
        {
            get
            {
                if (STATUS != "FOR EXAMINATION")
                    return -1;

                if (SCHED_TIME_START.Subtract(DateTime.Now).TotalMilliseconds >= 300000)
                    return -1;

                return Convert.ToDecimal(SCHED_TIME_END.Subtract(DateTime.Now).TotalMilliseconds);
            }
        }
    }

}
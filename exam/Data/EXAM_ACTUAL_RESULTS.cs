using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.exam.Data
{
    
    public class EXAM_ACTUAL_RESULTS
    {
        public string ID { get; set; }
        public string EXAM_ID { get; set; }
        public string EMP_ID { get; set; }
        public string STATUS { get; set; }
        public string REMARKS { get; set; }
        public DateTime? ELAPSED_DATE { get; set; }
        public DateTime? TAKE_DATE { get; set; }
        public string UP_BY_USER_ID { get; set; }
        public DateTime UP_BY_DATE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public decimal OptimisticLockField { get; set; }
        public decimal GCRecord { get; set; }
    }

}
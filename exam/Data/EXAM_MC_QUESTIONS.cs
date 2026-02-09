using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.exam.Data
{
  

    public class EXAM_MC_QUESTIONS
    {
        public string ID { get; set; }
        public string GROUP_QUESTION_ID { get; set; }
        public string CATEGORY_ID { get; set; }
        public string QUESTION_ID { get; set; }
        public string QUESTION_W { get; set; }
        public byte[] QUESTION_IMAGE { get; set; }
        public string QUESTION_DESC { get; set; }
        public string ANSWER_ID { get; set; }
        public decimal SORT_ORDER { get; set; }
        public string UP_BY_USER_ID { get; set; }
        public DateTime UP_BY_DATE { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public decimal OptimisticLockField { get; set; }
        public decimal GCRecord { get; set; }

        public List<EXAM_MC_ANSWERS> Answers { get; set; } = new List<EXAM_MC_ANSWERS>();
    }

}
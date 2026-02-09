using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.E_Learning.cls
{
    public class ELModels
    {
        public class csManageTraining_MainGrid
        {
            public string TRAINING_ID { get; set; }
            public string TRAINING_NAME { get; set; }
            public string TRAINING_DESC { get; set; }
            public string ELIGIBILITY { get; set; }
            public string INTERACTIVITY { get; set; }
            //public string STATUS { get; set; }
            public DateTime DATE_ENCODED { get; set; }
        }

        public class csGetModule_GridLists
        {
            public string MODULE_ID { get; set; }
            public string TRAINING_ID { get; set; }
            public string MODULE_NAME { get; set; }
            public string MODULE_DESC { get; set; }
            public DateTime? START_DATE { get; set; }
            public DateTime? END_DATE { get; set; }
            public string START_TIME { get; set; }
            public string END_TIME { get; set; }
            public string LECTURER_NAME { get; set; }
            public string LECTURER_AFFILIATION { get; set; }
        }

        public class csGetBatch_GridLists
        {
            public string BATCH_ID { get; set; }
            public string TRAINING_ID { get; set; }
            public string BATCH_NO { get; set; }
            public DateTime START_DATE { get; set; }
            public DateTime END_DATE { get; set; }
            public string NO_OF_DAYS { get; set; }
        }

        public class csGridAttachments_GridLists
        {
            public string ID { get; set; }
            public string ATTACHMENT_NAME { get; set; }
            public string DOC_ACCESS_GROUP { get; set; }
            public string GROUP_NAME { get; set; }
        }

        public class csGetParticipants_GridLists
        {
            public string ID { get; set; }
            public string TRAINING_ID { get; set; }
            public string USER_ID { get; set; }
            public string PARTICIPANT_NAME { get; set; }
        }

        public class csGetAttachmentUserGrp_GridLists
        {
            public string ID { get; set; }
            public string GROUP_NAME { get; set; }
        }
    }
}
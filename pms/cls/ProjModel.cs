using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.pms.cls
{
    public class ProjModel
    {
        public class csGridLists
        {
            public string ID { get; set; }
            public string PROJECT_TYPE { get; set; }
            public string PROJECT_NAME { get; set; }
            public string PROJECT_DESC { get; set; }
            public string PRIORITY { get; set; }
            public string STATUS { get; set; }
            public DateTime DATE_CREATED { get; set; }
        }

        public class csGridLists1
        {
            public string ID { get; set; }
            public string PROJECT_TYPE_ID { get; set; }
            public string PROJECT_TYPE { get; set; }
            public string PROJECT_NAME { get; set; }
            public string PROJECT_DESC { get; set; }
            //public string PRIORITY { get; set; }
            public string STATUS { get; set; }
            public DateTime DATE_CREATED { get; set; }


        }

        public class csGridAttachments
        {
            public string ID { get; set; }
            public string ATTACHMENT_NAME { get; set; }
        }

        public class csGridProjectType
        {
            public string ID { get; set; }
            public string TYPE_NAME { get; set; }
            public string IS_DELETED { get; set; }
        }

        public class csGridProjectTypeSteps
        {
            public string ID { get; set; }
            public string PROJ_TYPE_ID { get; set; }
            public string STEP_NAME { get; set; }
            public string POSITION { get; set; }
            public string IS_DELETED { get; set; }
        }

        public class csGridProjectStatus
        {
            public string ID { get; set; }
            public string PROJ_TYPE_ID { get; set; }
            public string STATUS { get; set; }
            public string PERCENTAGE { get; set; }
            public string POSITION { get; set; }
            public string IS_DELETED { get; set; }

        }

        public class csGridActivities
        {
            public string ID { get; set; }
            public string ACT_TAKEN { get; set; }
            public string REMARKS { get; set; }
            public string CHANGES { get; set; }
            public string ACTION_BY_USERNAME { get; set; }
            public DateTime ACTION_DATE { get; set; }
        }

        public class csGridTaskOwners
        {
            public string ID { get; set; }
            public string USER_ID { get; set; }
            public string FULLNAME { get; set; }
        }

        public class csGridTaskNotes
        {
            public string ID { get; set; }
            public string NOTES { get; set; }
            public string CREATED_BY_FULLNAME { get; set; }
            public DateTime CREATED { get; set; }
        }



        public class csGridTV1
        {
            public string ID { get; set; }
            public DateTime DATE_TO { get; set; }
            public string TASK_NAME { get; set; }
            public string PROJ_ID { get; set; }
            public string PROJECT_NAME { get; set; }
            public string TYPE_NAME { get; set; }
            public string STEP_NAME { get; set; }
            public string STATUS { get; set; }
            public string TASK_STATUS_ID { get; set; }
        }
    }
}
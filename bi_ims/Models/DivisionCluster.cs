using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_ims.Models
{
    public class DivisionCluster
    {
        public string ID { get; set; }
        public string CLUSTER_PARENT { get; set; }
        public string CLUSTER_NAME { get; set; }
        public string CLUSTER_ABBR { get; set; }
        public string CLUSTER_TYPE { get; set; }
        public string LOC_CODE { get; set; }
        public string UP_BY_USER_ID { get; set; }
        public string UP_BY_FULLNAME { get; set; }
        public DateTime? UP_DATE { get; set; }
        public DateTime? DATE_CREATED { get; set; }
    }
}
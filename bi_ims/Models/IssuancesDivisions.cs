using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_ims.Models
{
    public class IssuancesDivisions
    {
        public string ID { get; set; }
        public string ISSUANCE_ID { get; set; }
        public string DIVISION_ID { get; set; }
        public string CREATED_BY { get; set; }
        public DateTime? CREATED_AT { get; set; }
        public string UPDATED_BY { get; set; }
        public DateTime? UPDATED_AT { get; set; }
        public string DELETED_BY { get; set; }
        public DateTime? DELETED_AT { get; set; }
        public Issuances Issuances { get; set; }
        public DivisionCluster DivisionCluster { get; set; }
    }
}
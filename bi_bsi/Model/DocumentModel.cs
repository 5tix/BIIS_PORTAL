using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class DocumentModel
    {
        public string ID { get; set; }
        public string PRINCIPAL_ID { get; set; }
        public string DEPENDENT_ID { get; set; }
        public string REQUIREMENT_NAME { get; set; }
        public byte[] FILE_BLOB { get; set; }
        public string FILE_NAME { get; set; }
        public string FILE_TYPE { get; set; }
        public DateTime DATE_CREATED { get; set; }
    }
}
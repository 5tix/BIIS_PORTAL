using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Index_Digitization.IRepository
{
    public class IndexFileReturnValue
    {
        public string ID { get; set; }
        public string PROFILEID { get; set; }
        public byte[] FILE_BINARY { get; set; }
        public string FILE_EXTENSION { get; set; }
        public string FILE_NAME { get; set; }
        public string BY_USERID { get; set; }
        public string BY_FULLNAME { get; set; }
        public DateTime BY_DATE { get; set; }

    }
}
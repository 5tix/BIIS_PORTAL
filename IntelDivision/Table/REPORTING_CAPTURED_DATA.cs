using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision
{
    public class REPORTING_CAPTURED_DATA
    {
        public string ID { get; set; }
        public string PCNAME { get; set; }
        public string IPADDRESS { get; set; }
        public byte[] PHOTO { get; set; }
        public byte[] FINGERPRINT { get; set; }
        public byte[] FINGERPRINT_TMP { get; set; }
        public byte[] SIGNATURE { get; set; }
        public DateTime CREATED { get; set; }
        public DateTime MODIFIED { get; set; }
    }
}
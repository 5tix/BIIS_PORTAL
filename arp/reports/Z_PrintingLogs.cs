using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.arp.reports
{
    public class Z_PrintingLogs
    {
        public string Id { get; private set; } = Guid.NewGuid().ToString();
        public string PrintByUserId { get; set; }
        public string PrintByUserFullName { get; set; }
        public string ReportType { get; set; }
        public string PrintId { get; set; }
        public string PrintDetails { get; set; }
         
    }
}
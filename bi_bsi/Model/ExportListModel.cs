using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ExportListModel
    {
        public string ID { get; set; }
        public string FIRST_NAME { get; set; }
        public string MIDDLE_NAME { get; set; }
        public string LAST_NAME { get; set; }
        public string PETITION { get; set; }
        public string FULLNAME { get => $"{LAST_NAME}, {FIRST_NAME} {MIDDLE_NAME}"; }

    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class FileProcessModel : FileInformationModel
    {
        public DateTime FILE_RECEIVED { get; set; }
        public string RECEIVED_BY { get; set; }
        public DateTime ORDER_DRAFT { get; set; }
        public string DRAFT_BY { get; set; }

    }
}
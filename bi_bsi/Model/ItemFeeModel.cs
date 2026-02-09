using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ItemFeeModel
    {
        public string ID { get; set; }
        public string ITEM_ID { get; set; }
        public string ITEM_DESC { get; set; }
        public string ACCD { get; set; }
        public int FEE { get; set; }
        public string TOTAL { get; set; }
        public int QTY { get; set; }
    }
}
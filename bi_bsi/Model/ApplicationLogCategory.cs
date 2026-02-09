using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ApplicationLogCategory
    {
        public string Evaluation { get { return "3"; } }
        public string Compliance { get { return "4"; } }
        public string Cancelation { get { return "100"; } }
        public string Reviewing { get { return "6"; } }
        public string Recommending { get { return "7"; } }
        public string Approval { get { return "8"; } }
    }
}
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.BI_PAPS
{
    public class ACTION_PLAN
    {
        public string ID { get; set; }
        public string PAPSYEAR_ID { get; set; }
        public int PERCENTAGE { get; set; }
        public string STATUS { get; set; }
    }
}


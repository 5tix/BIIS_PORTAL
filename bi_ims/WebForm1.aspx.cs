using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_ims
{
    class ETravelMstr
    {

        public string CountryCitizenship { get; set; }
        public string TravelType { get; set; }
        public string TravelPort { get; set; }

    }

    class Travel
    {
        public string TravelType { get; set; }
        public string TravelPort { get; set; }
        public string LastAction { get; set; }
        public int TotalCount { get; set; }
    }

    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //List<Travel> travels = new List<Travel>();
            //List<ETravelMstr> eTravelMstrs = connection.Query("SELECT * FROM ETRAVEL_MSTR");
            //foreach (var item in eTravelMstrs)
            //{
            //    if (item.CountryCitizenship == "Filipino")
            //    {
            //        totalCount++;
            //    }
            //}
        }
    }
}
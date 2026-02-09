using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.drsc
{
    public partial class fullscreen_mode : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            dshbrdmain.DashboardXmlPath = @"~/drsc/dashboards/031620180001/dashboard2.xml";
        }
    }
}
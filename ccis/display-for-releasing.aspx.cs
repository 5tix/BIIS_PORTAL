using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ccis
{
    public partial class display_for_releasing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            datasrcDisplayReleasing.SelectCommand = string.Format("SELECT FULLNAME FROM STATUS_DISPLAY WHERE DATE_CREATED = TO_DATE('{0}', 'MM/dd/yyyy') AND DISPLAY = '1' ORDER BY FULLNAME", System.DateTime.Now.ToString("MM/dd/yyyy"));
        }      
    }
}
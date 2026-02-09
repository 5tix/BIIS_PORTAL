using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.eservices
{
    public partial class application_charts : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (date1.Date.ToString() == "01/01/0001 12:00:00 am")
            {
                date1.Date = DateTime.Now.AddDays(-10);
                date2.Date = DateTime.Now;
            }
            sqllinechart1.SelectParameters["DATE1"].DefaultValue = date1.Date.ToString();
            sqllinechart1.SelectParameters["DATE2"].DefaultValue = date2.Date.ToString();

            sqlpiechart1.SelectParameters["DATE1"].DefaultValue = date1.Date.ToString();
            sqlpiechart1.SelectParameters["DATE2"].DefaultValue = date2.Date.ToString();

            sqlpiechart2.SelectParameters["DATE1"].DefaultValue = date1.Date.ToString();
            sqlpiechart2.SelectParameters["DATE2"].DefaultValue = date2.Date.ToString();
        }
    }
}
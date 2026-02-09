using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv2
{
    public partial class service_records : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            sqlservicecount.SelectParameters["DATETIME1"].DefaultValue = date1.Date.ToString();
            sqlservicecount.SelectParameters["DATETIME2"].DefaultValue = date2.Date.ToString();

            sqlservicelist.SelectParameters["DATETIME1"].DefaultValue = date1.Date.ToString();
            sqlservicelist.SelectParameters["DATETIME2"].DefaultValue = date2.Date.ToString();

            sqlfeedbackaverage.SelectParameters["DATETIME1"].DefaultValue = date1.Date.ToString();
            sqlfeedbackaverage.SelectParameters["DATETIME2"].DefaultValue = date2.Date.ToString();

            gvcount.DataBind();
            gvlist.DataBind();
            gvaverage.DataBind();
        }
    }
}
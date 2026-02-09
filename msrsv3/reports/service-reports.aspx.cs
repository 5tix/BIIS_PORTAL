using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv3
{
    public partial class service_reports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            sqlunitcount.SelectParameters["DATE1"].DefaultValue = Session["MSRSV3DATE1"].ToString();
            sqlunitcount.SelectParameters["DATE2"].DefaultValue = Session["MSRSV3DATE2"].ToString();
            
            sqlfeedbackaverage.SelectParameters["DATE1"].DefaultValue = Session["MSRSV3DATE1"].ToString();
            sqlfeedbackaverage.SelectParameters["DATE2"].DefaultValue = Session["MSRSV3DATE2"].ToString();
            
            sqlconcerncount.SelectParameters["DATE1"].DefaultValue = Session["MSRSV3DATE1"].ToString();
            sqlconcerncount.SelectParameters["DATE2"].DefaultValue = Session["MSRSV3DATE2"].ToString();
        }
    }
}
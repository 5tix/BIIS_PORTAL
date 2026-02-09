using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv2
{
    public partial class encoding_records : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            sqlencodingcount.SelectParameters["DATETIME1"].DefaultValue = date1.Date.ToString();
            sqlencodingcount.SelectParameters["DATETIME2"].DefaultValue = date2.Date.ToString();

            sqlclosedcount.SelectParameters["DATETIME1"].DefaultValue = date1.Date.ToString();
            sqlclosedcount.SelectParameters["DATETIME2"].DefaultValue = date2.Date.ToString();

            sqlcancelledcount.SelectParameters["DATETIME1"].DefaultValue = date1.Date.ToString();
            sqlcancelledcount.SelectParameters["DATETIME2"].DefaultValue = date2.Date.ToString();

            gvencoding.DataBind();
            gvclosed.DataBind();
            gvcancelled.DataBind();
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv2
{
    public partial class reprint_service_form : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (cmboffloc.Value != null)
            {
                sqlrequestlist.SelectParameters["ASSISTANT_UNIT"].DefaultValue = cmboffloc.Value.ToString();
                sqlrequestlist.SelectParameters["DATE1"].DefaultValue = destart.Date.ToString();
                sqlrequestlist.SelectParameters["DATE2"].DefaultValue = deend.Date.ToString();
                gvmainlist.DataBind();
            }
        }
    }
}
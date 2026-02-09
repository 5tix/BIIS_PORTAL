using BIIS_PORTAL.Helper;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.common
{
    public partial class PartialPopupPasswordControl : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cbPopupPassword_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            var username = Session["USERNAME"] != null ? Convert.ToString(Session["USERNAME"]) : "";
            var password = Convert.ToString(txtConfirmPW.Value);
            var responseToken = LoginHelper.IsValidLoginCredentials(username, password);
            e.Result = responseToken ? "true" : "Wrong Password";
        }
    }
}
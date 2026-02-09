using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cqss.DRVSS
{
    public partial class print : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            imageprint.ImageUrl = Session["imagepath"].ToString();
        }

        protected void cb_imageprint_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            imageprint.ImageUrl = Session["imagepath"].ToString();
        }

        //protected void cb_imageprint_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        //{
        //    imageprint.ImageUrl = Session["imagepath"].ToString();
        //}
    }
}
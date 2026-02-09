using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.swp
{
    public partial class imageuploadtest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        
        protected void uploadtest_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
            {
                e.CallbackData = String.Empty;
            }
            string imagefile = String.Format("~/swp/images/{0}{1}", Session["USER_ID"], Path.GetExtension(e.UploadedFile.FileName));
            e.UploadedFile.SaveAs(MapPath(imagefile), true);
            Session["imagefile"] = imagefile;
            e.CallbackData = e.UploadedFile.FileName;
        }

        protected void cbptest_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            
        }

        protected void cbp_print_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            imagetest.ImageUrl = Session["imagefile"].ToString();
        }
    }
}
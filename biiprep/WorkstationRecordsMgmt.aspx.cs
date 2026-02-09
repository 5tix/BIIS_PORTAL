using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.biiprep
{
    public partial class ip_repo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void gridviewIPRep_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["USER_ID"] = Session["USER_ID"];
            e.NewValues["FULLNAME"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
        }

        protected void gridviewIPRep_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;

        }

        protected void gridviewIPRep_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            datasrcIPRepo.DeleteParameters["UP_BY_USER_ID"].DefaultValue = "1";// Session["USER_ID"].ToString();
            datasrcIPRepo.DeleteParameters["UP_BY_FULLNAME"].DefaultValue = "1";//Session["FULLNAME"].ToString();
            datasrcIPRepo.DeleteParameters["UP_DATE"].DefaultValue = DateTime.Now.ToString();
            datasrcIPRepo.DeleteParameters["GCOBJECT"].DefaultValue = DateTime.Now.ToString("yyyyMMddHHmmss");
            datasrcIPRepo.DeleteParameters["ID"].DefaultValue = e.Values["ID"].ToString();
            var iiiii = datasrcIPRepo.Delete();
        
            e.Cancel = true;
        }

        protected void gridviewIPRep_RowDeleted(object sender, DevExpress.Web.Data.ASPxDataDeletedEventArgs e)
        {
            
        }
    }
}
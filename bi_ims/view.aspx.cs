using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_ims
{
    public partial class view : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            //Session["FULLNAME"] = "AGURO, KEEN DAVID L.";
            //Session["USER_ID"] = Guid.NewGuid().ToString("N").ToUpper();
            cvIssuance.DataSource = await Repository.GetIssuancesByStatusAsync("ACTIVE", IsDeleted.No);
            cvIssuance.DataBind();
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_ims
{
    public partial class gridviewinfo : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_ID"] != null && Session["FULLNAME"] != null)
            {
                var viewRecordLogs = await Repository.GetViewRecordLogsByIssuanceAsync(Request["IssuanceId"], IsDeleted.No);
                var logs = new List<ViewRecordLog>();
                foreach (var viewRecordLog in viewRecordLogs.OrderByDescending(v => v.DateCreated))
                {
                    if (logs.All(l => l.UserId != viewRecordLog.UserId))
                    {
                        logs.Add(viewRecordLog);
                    }
                }
                gvInfo.DataSource = logs;
                gvInfo.DataBind();
            }
        }
    }
}
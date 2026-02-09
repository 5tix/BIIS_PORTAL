using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_ims
{
    public partial class download : System.Web.UI.Page
    {
        async Task Download(Issuance issuance)
        {
            Response.Clear();
            Response.ContentType = "application/pdf";
            Response.AddHeader("content-disposition", $"attachment; filename={DateTime.Now.ToString("yyyyMMdd")}_{issuance.AttachmentFileName.Replace(',', '_').Replace(' ', '_')}");
            Response.AddHeader("content-length", issuance.AttachmentFile.Length.ToString());
            Response.BinaryWrite(issuance.AttachmentFile);
            Response.Flush();
            Response.Close();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_ID"] != null && Session["FULLNAME"] != null && Request["IssuanceId"] != null)
            {
                var issuance = await Repository.GetIssuanceAsync(Request["IssuanceId"].ToString(), IsDeleted.No);
                await Download(issuance);
                var model = new ViewRecordLog
                {
                    IssuanceId = Request["IssuanceId"].ToString(),
                    UserId = Session["USER_ID"].ToString(),
                    FullName = Session["FULLNAME"].ToString(),
                    Action = "DOWNLOAD"
                };
                await Repository.InsertViewRecordLogAsync(model);
            }
        }
    }
}
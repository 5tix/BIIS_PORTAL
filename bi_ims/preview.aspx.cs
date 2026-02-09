using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_ims
{
    public partial class preview : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_ID"] != null && Session["FULLNAME"] != null && Request["IssuanceId"] != null)
            {
                pdfViewer.PdfData = await Repository.LoadPdfAsync(Request["IssuanceId"].ToString(), IsDeleted.No);
                var model = new ViewRecordLog
                {
                    IssuanceId = Request["IssuanceId"].ToString(),
                    UserId = Session["USER_ID"].ToString(),
                    FullName = Session["FULLNAME"].ToString(),
                    Action = "PREVIEW"
                };
                await Repository.InsertViewRecordLogAsync(model);
            }
        }
    }
}
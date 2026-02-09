using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.Index_Digitization.Control;

namespace BIIS_PORTAL.Index_Digitization.Admin
{
    public partial class download_attachment : System.Web.UI.Page
    {
        readonly IControl control = new IControl();
        string DocumentID;
        protected async void Page_Load(object sender, EventArgs e)
        {
            DocumentID = Request.QueryString["ID"];
            if (DocumentID != null)
            {
                var DocumentContent = await control.GetFileDownloadInformation(DocumentID);
                Response.Clear();
                Response.ContentType = "application/pdf";
                Response.AddHeader("Content-Disposition", string.Format("{0}; filename={1}{2}", false ? "Inline" : "Attachment","File", DocumentContent.FILE_EXTENSION));
                Response.AddHeader("content-length", DocumentContent.FILE_BINARY.Length.ToString());
                Response.BinaryWrite(DocumentContent.FILE_BINARY);
                await Response.FlushAsync();
                Response.Close();
            }
        }
        protected void Page_Init(object sender, EventArgs e)
        {

        }

    }
}
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Helper;

namespace BIIS_PORTAL.bi_bsi.IHandler
{
    public partial class DocumentDownload : System.Web.UI.Page
    {
        readonly ApplicationCode _ApplicationCode = new ApplicationCode();
        string DocumentID;
        string DocumentType;
        protected async void Page_Load(object sender, EventArgs e)
        {
            DocumentID = Request.QueryString["Id"];
            DocumentType = Request.QueryString["DocuType"];
            if (DocumentID != null) {
                var DocumentContent = await _ApplicationCode.GetDocumentInformation(DocumentID,DocumentType);
                Response.Clear();
                Response.ContentType = "application/pdf";
                if (DocumentContent.FILE_TYPE == "application/pdf")//PRODUCTION
                    DocumentContent.FILE_TYPE = ".pdf";
                else
                    DocumentContent.FILE_TYPE = ".jpeg";

                if (DocumentContent.FILE_BLOB != null) {
                    Response.AddHeader("Content-Disposition", string.Format("{0}; filename={1}{2}", false ? "Inline" : "Attachment", DocumentContent.FILE_NAME, DocumentContent.FILE_TYPE));
                    Response.AddHeader("content-length", DocumentContent.FILE_BLOB.Length.ToString());
                    Response.BinaryWrite(DocumentContent.FILE_BLOB);
                    await Response.FlushAsync();
                    Response.Close();
                }
            }
        }
    }
}
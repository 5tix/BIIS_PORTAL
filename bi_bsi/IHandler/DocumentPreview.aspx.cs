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
    public partial class DocumentPreview : System.Web.UI.Page
    {
        public readonly ApplicationCode _ApplicationCode = new ApplicationCode();
        byte[] DocumentByte;
        string DocumentID;
        string DocumentType;
        protected async void Page_Load(object sender, EventArgs e)
        {
            DocumentID = Request["Id"];
            DocumentType = Request["DocuType"];
            await Page_Action(DocumentID, DocumentType);
        }
        async Task Page_Action(string DocumentID, string DocuType)
        {

            if (DocumentID != null)
            {
                var requirement = await _ApplicationCode.GetDocumentInformation(DocumentID, DocuType);
                if (requirement != null)
                {
                    DocumentByte = requirement.FILE_BLOB;
                    if (requirement.FILE_TYPE != "application/pdf")//PRODUCTION
                    {
                        viewer.Visible = false;
                        BinaryImage.ContentBytes = DocumentByte;
                    }
                    else
                    {
                        BinaryImage.Visible = false;
                        viewer.PdfData = DocumentByte;
                    }
                }
            }
        }
        protected async void DocumentCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
          
        }
    }
}
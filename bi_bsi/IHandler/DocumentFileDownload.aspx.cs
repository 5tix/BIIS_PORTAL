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
using BIIS_PORTAL.bi_bsi.Services;
using BIIS_PORTAL.bi_bsi.Contract;

namespace BIIS_PORTAL.bi_bsi.IHandler
{
    public partial class DocumentFileDownload : System.Web.UI.Page
    {
        readonly IMenuCommand _menuServices;

        public DocumentFileDownload()
        {
            _menuServices = new MenuServices();
        }

        string FileID;
        protected async void Page_Load(object sender, EventArgs e)
        {
            FileID = Request.QueryString["Id"];
            var res = await _menuServices.GetDocumentInformation(FileID);
            Response.Clear();
            if (res.FILE_BLOB != null)
            {
                Response.AddHeader("Content-Disposition", string.Format("{0}; filename={1}", false ? "Inline" : "Attachment", res.FILE_NAME));
                Response.AddHeader("content-length", res.FILE_BLOB.Length.ToString());
                Response.BinaryWrite(res.FILE_BLOB);
                await Response.FlushAsync();
                Response.Close();
            }
        }
    }
}
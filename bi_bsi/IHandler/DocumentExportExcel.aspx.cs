using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using Oracle.ManagedDataAccess.Client;
using DevExpress.Web;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using DevExpress.XtraReports.UI;
using DevExpress.XtraReports.Web.WebDocumentViewer;
using DevExpress.XtraReports.UI;
using System.Text;
using System.Drawing;
using System.Windows.Forms;
using DevExpress.XtraRichEdit;
using DevExpress.XtraRichEdit.API.Native;
using DevExpress.XtraPrinting.Native;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.bi_bsi.Report;
using BIIS_PORTAL.ecc_approval.Approval;
using DevExpress.XtraPrinting;
using Exportable.Engines;
using Exportable.Engines.Excel;

namespace BIIS_PORTAL.bi_bsi.IHandler
{
    public partial class DocumentExportExcel : System.Web.UI.Page
    {
        static string ApplicationID;
        static string Fullname;
        protected async void Page_Load(object sender, EventArgs e)
        {
            try
            {
                var xInformation = new List<DocumentExportModel>();
                ApplicationID = Request.QueryString["Id"];

                var xPrincipal = Session["PrincipalExport"] as List<ApplicationModel>;
                foreach (var i in xPrincipal)
                    Fullname = i.FULLNAME;

                xInformation = Session["ExportDocumentInformation"] as List<DocumentExportModel>;

                IExportEngine engine = new ExcelExportEngine();
                engine.AddData(xInformation);

                MemoryStream stream = engine.Export();
                Response.ContentType = "application/pdf";
                Response.AddHeader("Content-Disposition", string.Format("{0}; filename={1}{2}", false ? "Inline" : "Attachment", Fullname, ".xlsx"));
                Response.AddHeader("content-length", stream.ToArray().Length.ToString());
                Response.BinaryWrite(stream.ToArray());
                await Response.FlushAsync();
                Response.Close();
            }
            catch (Exception ex) { }

        }
    }
}
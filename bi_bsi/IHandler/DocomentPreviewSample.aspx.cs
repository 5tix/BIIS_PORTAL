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
using DevExpress.Pdf;

namespace BIIS_PORTAL.bi_bsi.IHandler
{
    public partial class DocomentPreviewSample : System.Web.UI.Page
    {
        BaseModel _BaseModel = new BaseModel();
        ApplicationCode _ApplicationCode = new ApplicationCode();
        string ApplicationID;
        string Officer;
        string Preview;
        string Alias;
        string OrNUMBER;
        string OrDATE;
        protected async void Page_Load(object sender, EventArgs e)
        {
            ApplicationID = Request.QueryString["Id"];
            Alias = Request.QueryString["Alias"];
            if (Request.QueryString["Preview"] != null)
                Preview = Request.QueryString["Preview"];
            else
                Preview = "No";

            var stream = new MemoryStream();
            var information = await _ApplicationCode.GetReportInformationModel(ApplicationID);
            //var payment = await _ApplicationCode.GetPaymentRecord(ApplicationID);
            var alias = await _ApplicationCode.GetPrincipalAliasInformation(ApplicationID);
            var ORnumbers = await _ApplicationCode.GetOrFromVimsAsync(information.CASH_CODE);

            if (ORnumbers == null)
            {
                OrNUMBER = "";
                OrDATE = DateTime.Now.ToString("dd MMMM yyyy");
            }
            else
            {
                OrNUMBER = ORnumbers.EORNO + "/" + ORnumbers.MORNO;
                OrDATE = ORnumbers.EORDATE.ToString("dd MMMM yyyy");
            }

            string AliasAKA = null;
            if (alias != null)
            {
                foreach (var name in alias)
                {
                    AliasAKA = AliasAKA + name.ALIAS + " a.k.a. ";
                }
            }
            ICPreview report = new ICPreview();
            //IC
            AdvRichTextBox richTextBox = new AdvRichTextBox();
            richTextBox.SetLineSpace(richTextBox, 28);
            richTextBox.Font = new Font("Tahoma", 12, FontStyle.Regular);
            richTextBox.SelectedText = "This is to certify that ";
            if (Alias == "true")
            {
                if (AliasAKA != null)
                {
                    richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                    richTextBox.SelectedText = AliasAKA;
                }
            }
            richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
            richTextBox.SelectedText = information.FULLNAME;
            richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
            richTextBox.SelectedText = ", whose photograph is affixed hereto and partially covered by the seal of this Office, and whose other particulars are as follows:";
            richTextBox.Dock = DockStyle.Fill;
            richTextBox.ZoomFactor = 2.0f;
            richTextBox.SelectAll();
            richTextBox.SelectionAlignment = TextAlign.Justify;
            richTextBox.Select(0, 0);
            report.xrRichText6.Rtf = richTextBox.Rtf;

            AdvRichTextBox richTextBox2 = new AdvRichTextBox();
            richTextBox2.SetLineSpace(richTextBox2, 28);
            richTextBox2.Font = new Font("Tahoma", 12, FontStyle.Regular);
            richTextBox2.SelectedText = "has re-acquired/retained Philippine Citizenship in accordance with the Citizenship Retention and Re-acquisition Act of 2003 (Republic Act No. 9225) and existing Bureau regulations, said person having taken the Oath of Allegiance to the Republic of the Philippines on ";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Bold | FontStyle.Underline);
            richTextBox2.SelectedText = "N/A OATH DATE";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Regular);
            richTextBox2.SelectedText = ".";
            richTextBox2.Dock = DockStyle.Fill;
            richTextBox2.ZoomFactor = 2.0f;
            richTextBox2.SelectAll();
            richTextBox2.SelectionAlignment = TextAlign.Justify;
            richTextBox2.Select(0, 0);
            report.xrRichText5.Rtf = richTextBox2.Rtf;

            report.Parameters["PRINCIPALID"].Value = information.ID;
            report.Parameters["PETITIONNO"].Value = information.DOCKET_NO;
            report.Parameters["CRRNO"].Value = information.CRR_NO;
            report.Parameters["OR"].Value = OrNUMBER;

            report.Parameters["DBIRTH"].Value = information.DOB.ToString("MMMM dd, yyyy");
            report.Parameters["GENDER"].Value = information.GENDER;
            report.Parameters["PBIRTH"].Value = information.BIRTH_PLACE;

            report.Parameters["ISSUED"].Value = "MAIN OFFICE";
            report.Parameters["DATEDON"].Value = "N/A OATH DATE";

            AdvRichTextBox richTextBox4 = new AdvRichTextBox();
            richTextBox4.Font = new Font("Tahoma", 10, FontStyle.Bold);
            richTextBox4.SelectedText = OrDATE;
            richTextBox4.SelectionFont = new Font(richTextBox4.Font, FontStyle.Regular);
            richTextBox4.SelectedText = " for ";
            richTextBox4.SelectionFont = new Font(richTextBox4.Font, FontStyle.Bold);
            richTextBox4.SelectedText = "₱3,010.00";
            richTextBox4.Dock = DockStyle.Fill;
            richTextBox4.ZoomFactor = 2.0f;
            richTextBox4.SelectAll();
            richTextBox4.SelectionAlignment = TextAlign.Justify;
            richTextBox4.Select(0, 0);
            report.xrRichText4.Rtf = richTextBox4.Rtf;
            report.xrBarCode2.Text = information.CRR_NO;
          
            await report.CreateDocumentAsync();


            if (Preview == "Yes") {
                ReportViewer.OpenReport(report);
            }
            else
            {

                // Set security options of report so when it is exported, it is password protected and can't be edited //  
                report.ExportToPdf(stream);
                MemoryStream memoryStream = new MemoryStream();
                using (PdfDocumentProcessor documentProcessor = new PdfDocumentProcessor())
                {
                    documentProcessor.LoadDocument(stream);
                    PdfEncryptionOptions encryptionOptions = new PdfEncryptionOptions();
                    encryptionOptions.PrintingPermissions = PdfDocumentPrintingPermissions.Allowed;
                    encryptionOptions.DataExtractionPermissions = PdfDocumentDataExtractionPermissions.NotAllowed;
                    encryptionOptions.ModificationPermissions = PdfDocumentModificationPermissions.NotAllowed;
                    encryptionOptions.InteractivityPermissions = PdfDocumentInteractivityPermissions.NotAllowed;
                    encryptionOptions.Algorithm = PdfEncryptionAlgorithm.AES256;
                    encryptionOptions.OwnerPasswordString = "1";
                    documentProcessor.SaveDocument(memoryStream, new PdfSaveOptions() { EncryptionOptions = encryptionOptions });
                }
                //RENDER DOWNLOAD
                Response.ContentType = "application/pdf";
                Response.AddHeader("Content-Disposition", string.Format("{0}; filename={1}{2}", false ? "Inline" : "Attachment", $"RA_Certificate_Sample_{information.LAST_NAME}", ".pdf"));
                Response.AddHeader("content-length", memoryStream.ToArray().Length.ToString());
                Response.BinaryWrite(memoryStream.ToArray());
                await Response.FlushAsync();
                Response.Close();
            }
        }
    
    }
}
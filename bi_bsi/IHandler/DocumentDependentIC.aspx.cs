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

namespace BIIS_PORTAL.bi_bsi.IHandler
{
    public partial class DocumentDependentIC : System.Web.UI.Page
    {
        BaseModel _BaseModel = new BaseModel();
        ApplicationCode _ApplicationCode = new ApplicationCode();
        string ApplicationID;
        string Officer;
        string Preview;
        string OrNUMBER;
        string OrDATE;
        protected async void Page_Load(object sender, EventArgs e)
        {
            ApplicationID = Request.QueryString["Id"];
            Officer = Request.QueryString["Officer"];

            if (Request.QueryString["Preview"] != null)
                Preview = Request.QueryString["Preview"];

            var stream = new MemoryStream();
            var information = await _ApplicationCode.GetReportInformationModelDependent(ApplicationID);
            var alias = await _ApplicationCode.GetPrincipalAliasInformation(information.ID);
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
            //IC
            ICDependent iCDependent = new ICDependent();
            AdvRichTextBox richTextBox = new AdvRichTextBox();
            richTextBox.SetLineSpace(richTextBox, 28);
            richTextBox.Font = new Font("Tahoma", 12, FontStyle.Regular);
            richTextBox.SelectedText = "This is to certify that ";
            richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
            richTextBox.SelectedText = information.FULLNAME;
            richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
            richTextBox.SelectedText = ", whose photograph is affixed hereto and partially covered by the seal of this Office, and whose other particulars are as follows:";
            richTextBox.Dock = DockStyle.Fill;
            richTextBox.ZoomFactor = 2.0f;
            richTextBox.SelectAll();
            richTextBox.SelectionAlignment = TextAlign.Justify;
            richTextBox.Select(0, 0);
            iCDependent.xrRichText3.Rtf = richTextBox.Rtf;

            AdvRichTextBox richTextBox2 = new AdvRichTextBox();
            richTextBox2.SetLineSpace(richTextBox2, 28);
            richTextBox2.Font = new Font("Tahoma", 12, FontStyle.Regular);
            richTextBox2.SelectedText = "has derivatively re-acquired/retained Philippine Citizenship in accordance with the Citizenship Retention and Re-acquisition Act of 2003 (Republic Act No. 9225) and existing Bureau regulations. His/her principal, ";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Bold | FontStyle.Underline);
            richTextBox2.SelectedText = AliasAKA + information.PFULLNAME;
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Regular);
            richTextBox2.SelectedText = ", has taken the Oath of Allegiance to the Republic of the Philippines on ";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Bold | FontStyle.Underline);
            richTextBox2.SelectedText = information.OATH_TAKEN.ToString("MMMM dd, yyyy");
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Regular);
            richTextBox2.Dock = DockStyle.Fill;
            richTextBox2.ZoomFactor = 2.0f;
            richTextBox2.SelectAll();
            richTextBox2.SelectionAlignment = TextAlign.Justify;
            richTextBox2.Select(0, 0);
            iCDependent.xrRichText5.Rtf = richTextBox2.Rtf;

            iCDependent.Parameters["PETITIONNO"].Value = information.DOCKET_NO;
            iCDependent.Parameters["CRRNO"].Value = information.CRR_NO;
            //iCDependent.Parameters["OR"].Value = "M" + information.CASH_CODE + "/E" + information.CASH_CODE;            
            iCDependent.Parameters["OR"].Value = OrNUMBER;

            iCDependent.Parameters["DBIRTH"].Value = information.DOB.ToString("MMMM dd, yyyy");
            iCDependent.Parameters["GENDER"].Value = information.GENDER;
            iCDependent.Parameters["PBIRTH"].Value = information.BIRTH_PLACE;

            iCDependent.Parameters["ISSUED"].Value = "MAIN OFFICE";
            iCDependent.Parameters["DATEDON"].Value = information.OATH_TAKEN.ToString("MMMM dd, yyyy");
            iCDependent.Parameters["DependentID"].Value = ApplicationID;

            iCDependent.xrBarCode1.Text = information.CRR_NO;
            iCDependent.xrBarCode2.Text = information.CRR_NO;


            AdvRichTextBox richTextBox4 = new AdvRichTextBox();
            //richTextBox4.SetLineSpace(richTextBox4, 23);
            richTextBox4.Font = new Font("Tahoma", 10, FontStyle.Bold);
            richTextBox4.SelectedText = OrDATE;
            richTextBox4.SelectionFont = new Font(richTextBox4.Font, FontStyle.Regular);
            richTextBox4.SelectedText = " for ";
            richTextBox4.SelectionFont = new Font(richTextBox4.Font, FontStyle.Bold);
            richTextBox4.SelectedText = "₱1,760.00";
            richTextBox4.Dock = DockStyle.Fill;
            richTextBox4.ZoomFactor = 2.0f;
            richTextBox4.SelectAll();
            richTextBox4.SelectionAlignment = TextAlign.Justify;
            richTextBox4.Select(0, 0);
            iCDependent.xrRichText4.Rtf = richTextBox4.Rtf;


            await iCDependent.CreateDocumentAsync();

            if (Preview == "Yes")
                ReportViewer.OpenReport(iCDependent);
            else
            {
                iCDependent.ExportToPdf(stream);
                //RENDER DOWNLOAD
                Response.ContentType = "application/pdf";
                Response.AddHeader("Content-Disposition", string.Format("{0}; filename={1}{2}", false ? "Inline" : "Attachment", $"RA_Certificate_Dependent_{information.LAST_NAME}", ".pdf"));
                Response.AddHeader("content-length", stream.ToArray().Length.ToString());
                Response.BinaryWrite(stream.ToArray());
                await Response.FlushAsync();
                Response.Close();
            }
        }
    }
}
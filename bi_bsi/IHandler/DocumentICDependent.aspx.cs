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
    public partial class DocumentICDependent : System.Web.UI.Page
    {
        BaseModel _BaseModel = new BaseModel();
        ApplicationCode _ApplicationCode = new ApplicationCode();
        protected async void Page_Load(object sender, EventArgs e)
        {
            var information = await _ApplicationCode.GetReportInformationModel("2021036000681");


            ICRegular report = new ICRegular();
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
            report.xrRichText6.Rtf = richTextBox.Rtf;

            //AdvRichTextBox richtext = new AdvRichTextBox();
            //richtext.SetLineSpace(richtext, 28);
            //richtext.Font = new Font("Tahoma", 12, FontStyle.Regular);
            //richtext.SelectedText = "       Date of Birth: ";
            //richtext.SelectionFont = new Font("Tahoma", 12, FontStyle.Bold | FontStyle.Underline);
            //richtext.SelectedText = information.DOB.ToString("MMMM dd, yyyy");
            //richtext.SelectionFont = new Font("Tahoma", 12, FontStyle.Regular);
            //richtext.SelectedText = "       Gender: ";
            //richtext.SelectionFont = new Font("Tahoma", 12, FontStyle.Bold | FontStyle.Underline);
            //richtext.SelectedText = "BTS BIOT";
            //richtext.SelectedText = $"{Environment.NewLine}";
            //richtext.SelectionFont = new Font("Tahoma", 12, FontStyle.Regular);
            //richtext.SelectedText = "       Place of Birth: ";
            //richtext.SelectionFont = new Font("Tahoma", 12, FontStyle.Bold | FontStyle.Underline);
            //richtext.SelectedText = "Tabaco CIty Albay";
            //richtext.Dock = DockStyle.Fill;
            //richtext.ZoomFactor = 2.0f;
            //richtext.SelectAll();
            //richtext.SelectionAlignment = TextAlign.Justify;
            //richtext.Select(0, 0);
            //report.xrRichText4.Rtf = richtext.Rtf;

            AdvRichTextBox richTextBox2 = new AdvRichTextBox();
            richTextBox2.SetLineSpace(richTextBox2, 28);
            richTextBox2.Font = new Font("Tahoma", 12, FontStyle.Regular);
            richTextBox2.SelectedText = "has derivatively re-acquired/retained Philippine Citizenship in accordance with the Citizenship Retention and Re-acquisition Act of 2003 (Republic Act No. 9225) and existing Bureau regulations. His/her principal,";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Bold | FontStyle.Underline);
            richTextBox2.SelectedText = " JULIUS JOHN BOLA";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Regular);
            richTextBox2.SelectedText = " has taken the Oath of Allegiance to the Republic of the Philippines on ";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Bold | FontStyle.Underline);
            richTextBox2.SelectedText =  DateTime.Now.ToString("MMMM dd, yyyy");
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Regular);
            richTextBox2.Dock = DockStyle.Fill;
            richTextBox2.ZoomFactor = 2.0f;
            richTextBox2.SelectAll();
            richTextBox2.SelectionAlignment = TextAlign.Justify;
            richTextBox2.Select(0, 0);
            report.xrRichText5.Rtf = richTextBox2.Rtf;

            report.Parameters["PETITIONNO"].Value = "MD623235767";
            report.Parameters["CRRNO"].Value = "MD623235767";
            report.Parameters["OR"].Value = information.OR_NO;
            report.Parameters["ISSUED"].Value = "INTRAMUROS MAIN OFFICE";
            report.Parameters["ISSUEDON"].Value = information.OR_DATE.ToString("MMMM dd, yyyy");
            report.Parameters["DATEDON"].Value = DateTime.Now.ToString("MMMM dd, yyyy");


            report.CreateDocument();
            ReportViewer.OpenReport(report);
        }
    }
}
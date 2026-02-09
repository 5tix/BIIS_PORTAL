using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Report;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.ecc_approval.Approval;
using Dapper;
using Dapper.Oracle;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using DevExpress.XtraPrinting;
using DevExpress.XtraPrinting.Native;
using DevExpress.XtraReports.Expressions;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.UI;
using DevExpress.XtraReports.UI;
using DevExpress.XtraReports.Web.WebDocumentViewer;
using DevExpress.XtraRichEdit;
using DevExpress.XtraRichEdit.API.Native;
using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Text;
using System.Threading.Tasks;
using System.Web;
using System.Windows.Forms;

namespace BIIS_PORTAL.bi_bsi.IHandler
{
    public partial class DocumentPrintAllSample : System.Web.UI.Page
    {
        BaseModel _BaseModel = new BaseModel();
        ApplicationCode _ApplicationCode = new ApplicationCode();
        ICPreview report = new ICPreview();
        ICOathSample oath = new ICOathSample();
        static readonly ServiceModel Service = new ServiceModel();

        string ApplicationID;
        string Officer;
        string Preview;
        string Alias;
        string ServiceID;
        string OrNUMBER;
        string OrDATE;
        int count = 0;
        string PrincipalApplicationID;
        protected async void Page_Load(object sender, EventArgs e)
        {
            var PrintTask = new List<Task>();
            ApplicationID = Request.QueryString["Id"];
            Officer = Request.QueryString["Officer"];
            Alias = Request.QueryString["Alias"];
            ServiceID = Request.QueryString["ServiceID"];
            if (ServiceID == Service.Dependent)
            {
                var DependentID = await _BaseModel.GetDependentListInformation(ApplicationID);
                foreach (var list in DependentID)
                    PrintTask.Add(DependentICDefault(list.ID));

                await Task.WhenAll(PrintTask);
            }
            else {
                var DependentID = await _BaseModel.GetDependentListInformation(ApplicationID);
                PrintTask.Add(PrincipalICDefault());
                if (DependentID.Count > 0)
                    foreach (var list in DependentID)
                        PrintTask.Add(DependentICDefault(list.ID));

                await Task.WhenAll(PrintTask);
            }
            ReportViewer.OpenReport(oath);
        }

        async Task PrincipalICDefault()
        {
            var information = await _ApplicationCode.GetReportInformationModel(ApplicationID);
            //var payment = await _ApplicationCode.GetPaymentRecord(ApplicationID);
            var alias = await _ApplicationCode.GetPrincipalAliasInformation(ApplicationID);
            var ORnumbers = await _ApplicationCode.GetOrFromVimsAsync(information.CASH_CODE);
            if (ORnumbers == null)
            {
                OrNUMBER = string.Empty;
                OrDATE = DateTime.Now.ToString("dd MMMM yyyy");
            }
            else
            {
                OrNUMBER = ORnumbers.EORNO + "/" + ORnumbers.MORNO;
                OrDATE = ORnumbers.EORDATE.ToString("dd MMMM yyyy");
            }


            string AliasAKA = null;
            if (alias != null)
                foreach (var name in alias)
                    AliasAKA = AliasAKA + name.ALIAS + " a.k.a. ";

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

            PrincipalApplicationID = information.CASH_CODE;
            report.xrBarCode2.Text = information.CRR_NO;
            var reportTask = report.CreateDocumentAsync();




            //OATH FIELDS//
            AdvRichTextBox oathrich = new AdvRichTextBox();
            oathrich.SetLineSpace(oathrich, 30);
            oathrich.Font = new Font("Lucida Calligraphy", 13, FontStyle.Italic);
            oathrich.SelectedText = "     I, ";
            oathrich.SelectionFont = new Font("Tahoma", 13, FontStyle.Bold | FontStyle.Underline);
            oathrich.SelectedText = information.FULLNAME;
            oathrich.SelectionFont = new Font("Lucida Calligraphy", 13, FontStyle.Italic);
            oathrich.SelectedText = " solemnly swear (or affirm) that I will support and defend the Constitution of the Republic of the Philippines and obey the laws and legal orders promulgated by the duly constituted authorities of the Philippines; and I hereby declare that I recognize and accept the supreme authority of the Philippines and will maintain true faith and allegiance thereto; and that I impose this obligation upon myself voluntarily without mental reservation or purpose of evasion.";
            oathrich.Dock = DockStyle.Fill;
            oathrich.ZoomFactor = 2.0f;
            oathrich.SelectAll();
            oathrich.SelectionAlignment = TextAlign.Justify;
            oathrich.Select(0, 0);
            oath.xrRichText1.Rtf = oathrich.Rtf;

            AdvRichTextBox aff = new AdvRichTextBox();
            aff.SetLineSpace(richTextBox2, 28);
            aff.Font = new Font("Tahoma", 11, FontStyle.Regular | FontStyle.Underline);
            aff.SelectedText = information.FULLNAME;
            aff.Dock = DockStyle.Fill;
            aff.ZoomFactor = 2.0f;
            aff.SelectAll();
            aff.SelectionAlignment = TextAlign.Center;
            aff.Select(0, 0);
            oath.xrRichText3.Rtf = aff.Rtf;



            AdvRichTextBox officer = new AdvRichTextBox();
            officer.SetLineSpace(richTextBox2, 28);
            officer.Font = new Font("Tahoma", 13, FontStyle.Bold | FontStyle.Underline);
            officer.SelectedText = Officer;
            officer.Dock = DockStyle.Fill;
            officer.ZoomFactor = 2.0f;
            officer.SelectAll();
            officer.SelectionAlignment = TextAlign.Center;
            officer.Select(0, 0);
            oath.xrRichText4.Rtf = officer.Rtf;


            AdvRichTextBox sub = new AdvRichTextBox();
            sub.SetLineSpace(sub, 28);
            sub.Font = new Font("Tahoma", 13, FontStyle.Bold);
            sub.SelectedText = "SUBSCRIBED AND SWORN TO";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Regular);
            sub.SelectedText = " before me this ";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Bold | FontStyle.Underline);
            sub.SelectedText = "N/A OATH DATE";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Regular);
            sub.SelectedText = ", affiant exhibiting to me his/her ";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Bold | FontStyle.Underline);
            sub.SelectedText = information.COUNTRY_NAME != null ? information.COUNTRY_NAME : "Check application details";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Regular);
            sub.SelectedText = " Passport No. ";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Bold | FontStyle.Underline);
            sub.SelectedText = information.PASSPORT_NO;
            sub.SelectionFont = new Font(sub.Font, FontStyle.Regular);
            sub.SelectedText = " issued by the  ";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Bold | FontStyle.Underline);
            sub.SelectedText = information.COUNTRY_NAME != null ? information.COUNTRY_NAME : "Check application details";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Regular);
            sub.SelectedText = " on  ";
            sub.SelectionFont = new Font(sub.Font, FontStyle.Bold | FontStyle.Underline);
            sub.SelectedText = information.PASSPORT_ISSUANCE_DATE.ToString("dd MMMM yyyy");
            sub.Dock = DockStyle.Fill;
            sub.ZoomFactor = 2.0f;
            sub.SelectAll();
            sub.SelectionAlignment = TextAlign.Justify;
            sub.Select(0, 0);
            oath.xrRichText2.Rtf = sub.Rtf;
            oath.Parameters["CCR"].Value = information.CRR_NO;

            var oathTask = oath.CreateDocumentAsync();
            await Task.WhenAll(reportTask, oathTask);
            oath.ModifyDocument(x => { x.AddPages(report.Pages); });
        }
        async Task DependentICDefault(string DependentID)
        {
            ICDependentPreview iCDependent = new ICDependentPreview();
            var information = await _ApplicationCode.GetReportInformationModelDependent(DependentID);
            var alias = await _ApplicationCode.GetPrincipalAliasInformation(information.ID);
            var ORnumbers = await _ApplicationCode.GetOrFromVimsAsync(information.CASH_CODE);
            if (ORnumbers == null)
            {
                OrNUMBER = string.Empty;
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
            richTextBox2.SelectedText = " has taken the Oath of Allegiance to the Republic of the Philippines on ";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Bold | FontStyle.Underline);
            richTextBox2.SelectedText = "N/A OATH DATE";
            richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Regular);
            richTextBox2.Dock = DockStyle.Fill;
            richTextBox2.ZoomFactor = 2.0f;
            richTextBox2.SelectAll();
            richTextBox2.SelectionAlignment = TextAlign.Justify;
            richTextBox2.Select(0, 0);
            iCDependent.xrRichText5.Rtf = richTextBox2.Rtf;

            iCDependent.Parameters["PETITIONNO"].Value = information.DOCKET_NO;
            iCDependent.Parameters["CRRNO"].Value = information.CRR_NO;
            iCDependent.Parameters["OR"].Value = OrNUMBER;

            iCDependent.Parameters["DBIRTH"].Value = information.DOB.ToString("MMMM dd, yyyy");
            iCDependent.Parameters["GENDER"].Value = information.GENDER;
            iCDependent.Parameters["PBIRTH"].Value = information.BIRTH_PLACE;

            iCDependent.Parameters["ISSUED"].Value = "MAIN OFFICE";
            iCDependent.Parameters["DATEDON"].Value = "N/A OATH DATE";
            iCDependent.Parameters["DependentID"].Value = DependentID;

            iCDependent.xrBarCode1.Text = information.CRR_NO;
            iCDependent.xrBarCode2.Text = information.CRR_NO;

            AdvRichTextBox richTextBox4 = new AdvRichTextBox();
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
            oath.ModifyDocument(x => { x.AddPages(iCDependent.Pages); });
        }
    }
}
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using DevExpress.Web;
using BIIS_PORTAL.ELearning.Helper;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using DevExpress.XtraReports.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.ecc_approval.Helper;
using DevExpress.XtraReports.Web.WebDocumentViewer;
using DevExpress.XtraReports.UI;
using System.Text;
using System.Drawing;
using System.Windows.Forms;
using DevExpress.XtraRichEdit;
using DevExpress.XtraRichEdit.API.Native;
using DevExpress.XtraPrinting.Native;

namespace BIIS_PORTAL.ecc_approval.Approval
{
    public partial class ecc_prntingreport : System.Web.UI.Page
    {
        PrintingCode PrintCode = new PrintingCode();
        ConnectionString Connstring = new ConnectionString();

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                ECC_A report = new ECC_A();
                var ProfileInformation = PrintCode.DapperProfileInformation(Request["ReportID"].ToString());
                var Agestring = "";
                var age = DateTime.Now.Year - ProfileInformation.BirthDate.Year;
                var DateValid = "";
                var currentdate = Convert.ToInt32(DateTime.Now.ToString("MMdd"));
                var birthday = Convert.ToInt32(ProfileInformation.BirthDate.ToString("MMdd"));
                if (currentdate < birthday)
                    age -= 1;
                Agestring = age.ToString();
                report.Parameters["ProfileID"].Value = PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.ApplicationID());
                report.Parameters["Printer"].Value = Session["FULLNAME"].ToString();
                DateValid = Convert.ToDateTime(Session["Validity"].ToString()).ToString("MMMM dd, yyyy");
                report.Parameters["CDate"].Value = PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.Processed_Date());//Convert.ToDateTime(DateValid).AddDays(-30);//MUST BE CURRENTDATE
                report.Parameters["DeroDate"].Value = PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.DeroDate());
                AdvRichTextBox richTextBox = new AdvRichTextBox();
                richTextBox.SetLineSpace(richTextBox, 28);
                richTextBox.Font = new Font("Tahoma", 12, FontStyle.Regular);
                richTextBox.SelectedText = "       This is to certifiy that ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = ProfileInformation.FullName;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = $"DOB: {Convert.ToDateTime(ProfileInformation.BirthDate).ToString("MMMM dd, yyyy")}";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Agestring.ToString();
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = $"{ProfileInformation.Sex}";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", a citizen or subject of ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = ProfileInformation.Country;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", whose photograph, signature, and thumbprints appear below, about to depart from the Philippines for Temporary / Permanent residence abroad is hereby issued this certificate in accordance with the provision of Section 22(a) of the Philippine Immigration Act of 1940, as amended, allowing his/her departure from this country on or before ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Convert.ToDateTime(DateValid).ToString("dd MMMM yyyy");
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ".";
                richTextBox.Dock = DockStyle.Fill;
                richTextBox.ZoomFactor = 2.0f;
                richTextBox.SelectAll();
                richTextBox.SelectionAlignment = TextAlign.Justify;
                richTextBox.Select(0, 0);
                report.xrRichText1.Rtf = richTextBox.Rtf;
                //CAN BE NULL

                if (Session["Travel"] != "")
                    report.Parameters["Travel"].Value = Convert.ToDateTime(Session["Travel"].ToString()).ToString("dd MMMM yyyy");
                else
                    report.Parameters["Travel"].Value = "Downgraded to 9A";

                if (Session["Icr"] != null)
                    report.Parameters["ALLNUMBER"].Value = Session["Icr"].ToString();
                if (Session["Remarks"] != null)
                    report.Parameters["Remarks"].Value = Session["Remarks"].ToString();

                report.Parameters["ADDRESS"].Value = PrintCode.ProfileAddress(Request["ReportID"].ToString());
                report.Parameters["APPLICNO"].Value = ApplicNo(Request["ReportID"].ToString());
                report.Parameters["AppNo"].Value = Request["ReportID"].ToString();
                report.Parameters["EXPIRY"].Value = Convert.ToDateTime(Session["Expiry"].ToString()).ToString("dd MMMM yyyy");
                report.Parameters["IC"].Value = PrintCode.SiQuery(PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.ApplicationID()), Connstring.SSRN());//SSRN
                report.Parameters["ICARD"].Value = Session["Icard"].ToString();
                var orinfo = PrintCode.ReceiptInformation(Request["ReportID"].ToString());
                report.Parameters["ORNO"].Value = orinfo.OR_ID;
                report.Parameters["ORDATE"].Value = orinfo.OR_DATE;
                report.CreateDocument();
                DocumentViewer.OpenReport(report);


            }
            catch (Exception ex) { }



        }
        string ApplicNo(string AppNo)
        {
            return $"EMIGRATION CLEARANCE CERTIFICATE{Environment.NewLine}No. {AppNo}";
        }

    }
}
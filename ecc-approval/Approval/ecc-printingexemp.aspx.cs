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
using DevExpress.XtraRichEdit.API.Native;
using System.Windows.Forms;
using DevExpress.XtraRichEdit;

namespace BIIS_PORTAL.ecc_approval.Approval
{
    public partial class ecc_printingexemp : System.Web.UI.Page
    {
        PrintingCode PrintCode = new PrintingCode();
        ConnectionString Connstring = new ConnectionString();
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                ECC_A_Exemp report = new ECC_A_Exemp();
                var ParentID = Request["ParentID"].ToString();
                var ParentInformation = PrintCode.GetParentInformation(ParentID);
                var ProfileInformation = PrintCode.DapperProfileInformation(Request["ReportID"].ToString());
                var Agestring = "";
                var age = DateTime.Now.Year - ProfileInformation.BirthDate.Year;
                var currentdate = Convert.ToInt32(DateTime.Now.ToString("MMdd"));
                var birthday = Convert.ToInt32(ProfileInformation.BirthDate.ToString("MMdd"));
                if (currentdate < birthday)
                    age -= 1;
                Agestring = age.ToString();
                if (age < 1)
                {
                    age = DateTime.Now.Month - ProfileInformation.BirthDate.Month;
                    if (age == 1) {
                        DateTime Bday = ProfileInformation.BirthDate;
                        DateTime CurrentDate = DateTime.Now;
                        int currentAge = (int)(CurrentDate - Bday).TotalDays;
                        if (currentAge <= 30)
                            Agestring = currentAge + " " + "days";
                        else
                            Agestring = age + " " + "month";
                    }
                    else if (age < 1)
                    {
                        age = DateTime.Now.Day - ProfileInformation.BirthDate.Day;
                        if (Convert.ToInt32(age) > 1)
                            Agestring = age + " " + "days";
                        else
                            Agestring = age + " " + "day";
                    }
                    else
                    {
                        if (Convert.ToInt32(age) > 1)
                            Agestring = age + " " + "months";
                        else
                            Agestring = age + " " + "month";
                    }
                }
                var DateValid = Convert.ToDateTime(Session["Validity"].ToString()).ToString("MMMM dd, yyyy");
                report.Parameters["ProfileID"].Value = PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.ApplicationID());
                report.Parameters["PARENTID"].Value = Request["ParentID"].ToString();
                AdvRichTextBox richTextBox = new AdvRichTextBox();
                richTextBox.SetLineSpace(richTextBox, 28);
                richTextBox.Font = new Font("Tahoma", 12, FontStyle.Regular);
                richTextBox.SelectedText = "       This exempts ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = ProfileInformation.FullName;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = $"DOB: {Convert.ToDateTime(ProfileInformation.BirthDate).ToString("MMMM dd, yyyy")}";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Agestring;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = $"{ProfileInformation.Sex}";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", a citizen or subject of ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = ProfileInformation.Country;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", as photograph, from emigration clearance certificate requirements for the departure on or before ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = Convert.ToDateTime(DateValid).ToString("dd MMMM yyyy");
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = " to a TEMPORARY / PERMANENT residence outside the Philippines.";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = $"{Environment.NewLine}";
                richTextBox.SelectedText = "       This exemption does not extend to ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = ParentInformation.FullName;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = " from ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold | FontStyle.Underline);
                richTextBox.SelectedText = ParentInformation.Country;
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = ", ";
                richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                richTextBox.SelectedText = "who, as photographed, shall be the accompanying Parent / Legal guardian.";
                richTextBox.Dock = DockStyle.Fill;
                richTextBox.SelectAll();
                richTextBox.SelectionAlignment = TextAlign.Justify;
                richTextBox.Select(0, 0);
                report.ExRichtext.Rtf = richTextBox.Rtf;

                report.Parameters["ADDRESS"].Value = PrintCode.ProfileAddress(Request["ReportID"].ToString());
                report.Parameters["HeaderTitle"].Value = HeaderTitle(Request["ReportID"].ToString());
                report.Parameters["EccNo"].Value = Request["ReportID"].ToString();
                report.Parameters["CurrentDate"].Value = PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.Processed_Date()); //Convert.ToDateTime(DateValid).AddDays(-30);//MUST BE CURRENTDATE
                report.Parameters["AuthStay"].Value = Convert.ToDateTime(Session["Expiry"].ToString()).ToString("dd MMMM yyyy");
                var orinfo = PrintCode.ReceiptInformation(Request["ReportID"].ToString());
                report.Parameters["ORno"].Value = orinfo.OR_ID;
                report.Parameters["ORDate"].Value = orinfo.OR_DATE;
                report.Parameters["ICardNo"].Value = Session["Icard"].ToString();
                report.Parameters["SSRN"].Value = PrintCode.SiQuery(PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.ApplicationID()), Connstring.SSRN());//SSRN
                report.Parameters["CheckerName"].Value = Session["FULLNAME"].ToString();
                report.Parameters["DeroDate"].Value = PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.DeroDate());
                report.Parameters["Relation"].Value = PrintCode.SiQuery(Request["ReportID"].ToString(), Connstring.Relation());
                //CAN BE NULL
                if (Session["Icr"] != null)
                    report.Parameters["ALLNUMBER"].Value = Session["Icr"].ToString();
                if (Session["Travel"].ToString() != "")
                    report.Parameters["Admission"].Value = Convert.ToDateTime(Session["Travel"].ToString()).ToString("dd MMMM yyyy");
                else
                    report.Parameters["Admission"].Value = "Downgraded to 9A";

                if (Session["Remarks"] != null)
                    report.Parameters["Remarks"].Value = Session["Remarks"].ToString();
                report.CreateDocument();
                DocumentViewer.OpenReport(report);
            }
            catch (Exception ex) { }
        }
        string HeaderTitle(string AppNo)
        {
            return $" CERTIFICATE OF EXEMPTION{Environment.NewLine}CE. No. {AppNo}";
        }
    }
}
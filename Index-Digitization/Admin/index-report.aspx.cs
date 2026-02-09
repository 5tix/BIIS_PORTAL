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
using BIIS_PORTAL.Index_Digitization.Report;
using BIIS_PORTAL.Index_Digitization.Helper;
using BIIS_PORTAL.Index_Digitization.Control;

namespace BIIS_PORTAL.Index_Digitization.Admin
{
    public partial class index_report : System.Web.UI.Page
    {
        readonly IndexCode _indeCode = new IndexCode();
        readonly IControl control = new IControl();
        private string FULLNAME;
        string ORM;
        string ORE;
        string ORMD;
        string ORED;
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (Session["FULLNAME"] == null)
                FULLNAME = "SYSTEM ADMIN";
            else
                FULLNAME = Session["FULLNAME"].ToString();



            try
            {
                if (Request["Generate"].ToString() == "0")
                {



                    Report.Document report = new Report.Document();
                    report.Parameters["PROFILEID"].Value = Request["ReportID"].ToString();
                    report.CreateDocument();
                    DocumentViewer.OpenReport(report);
                }
                else
                {
                    var a = await control.GetFeeInformation(Request["ReportID"].ToString());
                    if (a == null)
                    {
                        ORM = "NO INPUT";
                        ORE = "NO INPUT";
                        ORMD = "NO INPUT";
                        ORED = "NO INPUT";
                    }
                    else
                    {
                        ORM = a.ORMNO;
                        ORE = a.ORENO;
                        ORMD = a.ORMDATE.ToString("MMMM dd, yyyy");
                        ORED = a.OREDATE.ToString("MMMM dd, yyyy");
                    }




                    var ProfileInformation = await _indeCode.GetProfileInformation(Request["ReportID"].ToString());
                    Report.DocumentCert report1 = new Report.DocumentCert();
                    report1.Parameters["ApplicationID"].Value = Request["ReportID"].ToString();
                    report1.Parameters["CurrentDate"].Value = DateTime.Now.ToString("MMMM dd, yyyy");
                    report1.Parameters["ORM"].Value = ORM;
                    report1.Parameters["ORMDATE"].Value = ORMD;
                    report1.Parameters["ORE"].Value = ORE;
                    report1.Parameters["OREDATE"].Value = ORED;
                    AdvRichTextBox richTextBox = new AdvRichTextBox();
                    //richTextBox.SetLineSpace(richTextBox, 28);
                    richTextBox.Font = new Font("Tahoma", 12, FontStyle.Regular);
                    richTextBox.SelectedText = "This index card imagin printout is a Certified True Copy of available record of ";
                    richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Bold);
                    richTextBox.SelectedText = ProfileInformation.ToUpper();
                    richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                    richTextBox.SelectedText = ", ";
                    richTextBox.SelectionFont = new Font(richTextBox.Font, FontStyle.Regular);
                    richTextBox.SelectedText = "based on Fingerprint Section files of the Alien Registration Division, Bureau of Immigration.";
                    richTextBox.Dock = DockStyle.Fill;
                    richTextBox.ZoomFactor = 2.0f;
                    richTextBox.SelectAll();
                    richTextBox.SelectionAlignment = TextAlign.Justify;
                    richTextBox.Select(0, 0);
                    report1.xrRichText1.Rtf = richTextBox.Rtf;

                    AdvRichTextBox richTextBox1 = new AdvRichTextBox();
                    richTextBox1.Font = new Font("Tahoma", 12, FontStyle.Regular);
                    richTextBox1.SelectedText = "This certification is issued upon the request of ";
                    richTextBox1.SelectionFont = new Font(richTextBox1.Font, FontStyle.Bold);
                    richTextBox1.SelectedText = $"{ProfileInformation}";
                    richTextBox1.SelectionFont = new Font(richTextBox1.Font, FontStyle.Regular);
                    richTextBox1.SelectedText = " (applicant).";
                    richTextBox1.Dock = DockStyle.Fill;
                    richTextBox1.ZoomFactor = 2.0f;
                    richTextBox1.SelectAll();
                    richTextBox1.SelectionAlignment = TextAlign.Justify;
                    richTextBox1.Select(0, 0);
                    report1.xrRichText2.Rtf = richTextBox1.Rtf;

                    AdvRichTextBox richTextBox2 = new AdvRichTextBox();
                    richTextBox2.Font = new Font("Tahoma", 10, FontStyle.Bold);
                    richTextBox2.SelectedText = FULLNAME.ToUpper();
                    richTextBox2.SelectionFont = new Font(richTextBox2.Font, FontStyle.Regular);
                    richTextBox2.SelectedText = " - Fingerprint Examiner , Fingerprint Section";
                    richTextBox2.Dock = DockStyle.Fill;
                    richTextBox2.ZoomFactor = 2.0f;
                    richTextBox2.SelectAll();
                    richTextBox2.SelectionAlignment = TextAlign.Justify;
                    richTextBox2.Select(0, 0);
                    report1.xrRichText3.Rtf = richTextBox2.Rtf;
                    report1.CreateDocument();
                    Report.Document report = new Report.Document();
                    report.Parameters["PROFILEID"].Value = Request["ReportID"].ToString();
                    report.CreateDocument();
                    report1.ModifyDocument(x => { x.AddPages(report.Pages); });
                    DocumentViewer.OpenReport(report1);
                }

            }
            catch (Exception ex) { }

        }
    }
}
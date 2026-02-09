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

namespace BIIS_PORTAL.ELearning
{
    public partial class LearnUser : System.Web.UI.Page
    {
        public string EMP_ID { get; set; }
        public string EMP_NAME { get; set; }
        public string EMP_NATURE { get; set; }
        public string EMP_DIVCLUS { get; set; }

        public bool isEnded;
        public string Designation;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void Page_Init(object sender, EventArgs e)
        {
            try
            {
                Helper.IOLearninformation iOCourse = new Helper.IOLearninformation();
                EMP_ID = Session["EMP_NO"].ToString();
                EMP_NAME = Session["FULLNAME"].ToString();
                if (Session["EMP_DESIGNATION"] == null)
                {
                    if (Session["EMP_PLANTILLA"] != null)
                        Designation = iOCourse._ifDesignationNotAvailable(Session["EMP_PLANTILLA"].ToString());
                }
                else
                {
                    Designation = Session["EMP_DESIGNATION"].ToString();
                }

                //EMP_NAME = "BOLA , JULIUS JOHN C.";
                //EMP_ID = "172884";
                //Designation = "COMPUTER OPERATOR III";
            }
            catch (Exception ex) { };

        }


        protected void mycourselist_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EMP_ID"] = EMP_ID;
            Session["COURSE_DATE"] = DateTime.Now;
        }

        protected void mycourselist_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                DateTime DateFrom = Convert.ToDateTime(e.GetValue("COURSE_DATE"));
                DateTime DateTo = Convert.ToDateTime(e.GetValue("COURSE_DATE_TO"));

                if ((DateFrom <= DateTime.Now) && (DateTo >= DateTime.Now))
                {
                    e.Cell.Text = "ONGOING";
                }
                else if ((e.GetValue("STATUS").ToString() == "1"))
                {
                    e.Cell.Text = "COMPLETED";

                }
                else if ((DateTo < DateTime.Now) && ((e.GetValue("STATUS").ToString() == "0")))
                {
                    isEnded = true;

                    e.Cell.Text = "ENDED";
                }
                else if (e.GetValue("STATUS").ToString() == "0")
                {
                    e.Cell.Text = "UPCOMING";
                }

            }
        }

        protected void forapprovalcallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            IOLearnUser iOLearnUser = new IOLearnUser();
            iOLearnUser.InsertCourseInformation(e.Parameter.ToString(), EMP_ID, EMP_NAME, Designation);
            if (iOLearnUser.InteractivityCheck(e.Parameter.ToString()))
                approvalcheck.Value = "1";
            return;
        }
        protected void fordeclinecallback_Callback1(object source, CallbackEventArgs e)
        {
            IOLearnUser iOLearnUser = new IOLearnUser();
            iOLearnUser.UpdateCourseApproval(EMP_ID, e.Parameter.ToString());
            var fileisUploader = Session["FileisUploaded"].ToString();
            if (fileisUploader == "1")
            {
                iOLearnUser.InsertDeclineInfoAttchment(EMP_ID, EMP_NAME, e.Parameter.ToString(), Comment.Text, Session["SessionKey"], Session["SessionFileEX"]);
                return;
            }
            else
            {
                iOLearnUser.InsertDeclineInfo(EMP_ID, EMP_NAME, e.Parameter.ToString(), Comment.Text);
            }



        }

        protected void PendingCourses_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EMP_ID"] = EMP_ID;
        }

        protected void PendingCourses_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                if (e.GetValue("STATUS").ToString() == "0")
                {

                    e.Cell.Text = "PENDING";
                }
                else
                {
                    e.Cell.Text = "ACCEPTED";
                }

            }
        }

        protected void ASPxUploadControl1_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            Session["SessionKey"] = e.UploadedFile.FileBytes;
            Session["SessionFileEX"] = Path.GetExtension(e.UploadedFile.FileName);
            Session["FileisUploaded"] = "1";
        }


        protected void approvalpopup_Callback(object sender, CallbackEventArgsBase e)
        {
            IOLearnUser iOLearnUser = new IOLearnUser();
            var result = iOLearnUser._Variables(e.Parameter.ToString(), EMP_ID);
            var valreturened = iOLearnUser._PopupPopulating(result.Item1, result.Item2);
            actName.Text = valreturened.Item1;

            actDate.Text = Convert.ToDateTime(valreturened.Item2).ToString("MMMM dd, yyyy hh:mm tt");

            actSpeaker.Text = valreturened.Item3;
            actVenue.Text = valreturened.Item4;
        }

        protected void historyCourses_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["EMP_ID"] = EMP_ID;
        }

        protected void historyCourses_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                if ((e.GetValue("STATUS").ToString() == "1") && (e.GetValue("ISCANCELED").ToString() == "1"))
                    e.Cell.Text = "CANCELED";
                else if ((e.GetValue("STATUS").ToString() == "1") && (e.GetValue("ISDECLINED").ToString() == "1"))
                    e.Cell.Text = "DECLINED";
                else
                    e.Cell.Text = "ACCEPTED";
            }
        }

        protected void pendingCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            IOLearnUser iOLearnUser = new IOLearnUser();
            iOLearnUser._updateCancel(e.Parameter.ToString(), EMP_ID);
        }

        protected void myinfocallbackpanel_Callback(object sender, CallbackEventArgsBase e)
        {
            IOLearnUser iOLearnUser = new IOLearnUser();

            tbFirstName.Text = EMP_ID;
            ASPxTextBox1.Text = EMP_NAME;

            ASPxTextBox2.Text = Designation;
            ASPxTextBox3.Text = iOLearnUser._plantilla(EMP_ID);
            ASPxTextBox4.Text = iOLearnUser._presentDiv(EMP_ID);
            ASPxTextBox5.Text = iOLearnUser._presentNature(EMP_ID);
        }
    }
}
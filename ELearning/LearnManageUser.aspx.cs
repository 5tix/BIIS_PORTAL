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
    public partial class LearnManageUser : System.Web.UI.Page
    {
        private string ParamID;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void _CourseDesignation_BeforePerformDataSelect(object sender, EventArgs e)
        {
            IOLearnManageUser iOLearnManageUser = new IOLearnManageUser();
            Session["COURSE_ID"] = iOLearnManageUser._CourseCodeID(_CourseSearch.Text);
        }

        protected void _CourseDesignation_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            IOLearnManageUser iOLearnManageUser = new IOLearnManageUser();


            if (e.DataColumn.FieldName == "LOGINTIME")
            {
                var late = "";
                var latetimeplus = e.GetValue("LOGINTIME").ToString();
                var batchnumber = e.GetValue("BATCHNUMBER").ToString();
                var startdate = iOLearnManageUser._CourseDate(iOLearnManageUser._CourseID(_CourseSearch.Text), batchnumber);
                var enddate = iOLearnManageUser._CourseDateTO(iOLearnManageUser._CourseID(_CourseSearch.Text), batchnumber);

                if ((e.GetValue("LOGINTIME").ToString() != ""))
                {


                    var logintime = Convert.ToDateTime(e.GetValue("LOGINTIME").ToString());
                    var startdatepluss = Convert.ToDateTime(startdate);
                    var logintenddate = Convert.ToDateTime(enddate);
                    var logintimeplus = startdatepluss.AddMinutes(60);
                    int result = DateTime.Compare(Convert.ToDateTime(logintimeplus), Convert.ToDateTime(startdate));

                    if (logintime < logintenddate)
                    {
                        e.Cell.Text = "ON TIME";
                    }
                    else if (logintime < logintimeplus)
                    {
                        e.Cell.Text = "ON TIME";
                    }
                }
                else
                {

                    e.Cell.Text = "NO SHOW";
                }

            }

            if (e.DataColumn.FieldName == "STATUS")
            {

                if (e.GetValue("STATUS").ToString() == "1")
                {
                    e.Cell.Text = "FINISHED";
                }
                else if ((e.GetValue("STATUS").ToString() == "0") && (e.GetValue("LOGINTIME").ToString() == "")) {
                    e.Cell.Text = "NO SHOW";
                }
                else
                {
                    e.Cell.Text = "ON GOING";
                }


            }
        }

        protected void _CourseDeclineGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            IOLearnManageUser iOLearnManageUser = new IOLearnManageUser();
            Session["COURSEID"] = iOLearnManageUser._CourseCodeID(_CourseDecline.Text);
        }

        protected void generatereport_Callback(object sender, CallbackEventArgsBase e)
        {

            if (_CourseSearch.Text == "")
                return;
            isNotEmpty.Value = "1";
            ReportCourseID.Value = _CourseSearch.Text;
        }

        protected void feedbackpopup_Callback(object sender, CallbackEventArgsBase e)
        {
            IOLearnManageUser iOLearnManageUser = new IOLearnManageUser();
            try {
                 var information = iOLearnManageUser._UserFeedBack(e.Parameter.ToString(), iOLearnManageUser._CourseCodeID(_CourseSearch.Text));
            rating.Value = Convert.ToDecimal(information.Item1);
            lbName.Text = iOLearnManageUser._ValuetoPerformance(information.Item1);
            ASPxRatingControl1.Value = Convert.ToDecimal(information.Item2);
            ASPxLabel1.Text = iOLearnManageUser._ValuetoPerformance(information.Item2);
            ASPxRatingControl2.Value = Convert.ToDecimal(information.Item3);
            ASPxLabel3.Text = iOLearnManageUser._Indivual(information.Item3);
            ASPxRatingControl3.Value = Convert.ToDecimal(information.Item4);
            ASPxLabel5.Text = iOLearnManageUser._ValuetoPerformance(information.Item4);
            ASPxRatingControl4.Value = Convert.ToDecimal(information.Item5);
            ASPxLabel7.Text = iOLearnManageUser._ValuetoPerformance(information.Item5);
            ASPxRatingControl5.Value = Convert.ToDecimal(information.Item6);
            ASPxLabel9.Text = iOLearnManageUser._ValuetoPerformance(information.Item6);
            ASPxRatingControl6.Value = Convert.ToDecimal(information.Item7);
            ASPxLabel11.Text = iOLearnManageUser._ValuetoPerformance(information.Item7);
            ASPxRatingControl7.Value = Convert.ToDecimal(information.Rest.Item1);
            ASPxLabel13.Text = iOLearnManageUser._ValuetoPerformance(information.Rest.Item1);
            ASPxLabel16.Text = information.Rest.Item2;} catch (Exception ex) { }
        }

        protected void verifypopup_Callback(object sender, CallbackEventArgsBase e)
        {
            //ParamID = e.Parameter.ToString();
            IOLearnManageUser iOLearnManageUser = new IOLearnManageUser();
            if (iOLearnManageUser._ValidFeedback(e.Parameter.ToString(), iOLearnManageUser._CourseCodeID(_CourseSearch.Text)))
                isNotNull.Value = "true";
            return;

        }

        protected void OnUserFeedBackCallBack_Callback(object sender, CallbackEventArgsBase e)
        {

        }

    }
}
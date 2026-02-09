using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;

namespace BIIS_PORTAL.ELearning
{
    public partial class LearnInformation : System.Web.UI.Page
    {
        public string EMP_ID { get; set; }
        public string EMP_NAME { get; set; }
        public string DESIGNATION { get; set; }
        public string EMP_NATURE { get; set; }
        public string EMP_DIVCLUS { get; set; }
        public string EMP_PLANTILLA { get; set; }
        public string Success { get; set; }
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
                        DESIGNATION = iOCourse._ifDesignationNotAvailable(Session["EMP_PLANTILLA"].ToString());
                }
                else
                {
                    DESIGNATION = Session["EMP_DESIGNATION"].ToString();
                }
                if (Session["EMP_PLANTILLA"] != null)
                    EMP_PLANTILLA = Session["EMP_PLANTILLA"].ToString();

                if (Session["EMP_PRESENT_DIV_CLUSTER"] != null)
                    EMP_DIVCLUS = Session["EMP_PRESENT_DIV_CLUSTER"].ToString();

                if (Session["EMP_NATURE_OF_APPOINTMENT"] != null)
                    EMP_NATURE = Session["EMP_NATURE_OF_APPOINTMENT"].ToString();
                //EMP_ID = "172884";
                //EMP_NAME = "BOLA , JULIUS JOHN C.";
                //DESIGNATION = "COMPUTER PROGRAMMER III";
                //EMP_PLANTILLA = "7CAAE99CF74A4A6AA6D1DC085EFB42D7";
                //EMP_DIVCLUS = "BA681BBEEAD643CCA7AA11707353065D";
                //EMP_NATURE = "6A2C45DC5EC945EDAA44848A8E835A97";
                PopulatingFields();
                _MetaLoadSource();
                _MetaDateLoadSource();

            }
            catch (Exception ex)
            {
            }


        }

        protected void mycourselist_BeforePerformDataSelect(object sender, EventArgs e)
        {

            try { Session["COURSE_ID"] = Request["id"].ToString(); } catch (Exception ex) { }
        }

        protected void gridrequisite_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Helper.IOLearninformation iOCourse = new Helper.IOLearninformation();
            try { Session["COURSE_CARD_REQUISITE_ID"] = iOCourse._CourseRequisiteID(Request["id"].ToString()); } catch (Exception ex) { }

        }

        protected void griddesignation_BeforePerformDataSelect(object sender, EventArgs e)
        {
            try { Session["COURSE_ID"] = Request["id"].ToString(); } catch (Exception ex) { }

        }
        public void PopulatingFields()
        {
            Helper.IOLearninformation IOCourseInfo = new Helper.IOLearninformation();
            var information = IOCourseInfo._LearnInformationCourseID(Request["id"].ToString());
            coursename.Text = information.Item1;
            coursedesc.Text = information.Item2;
            coursevenue.Text = information.Item3;
            courseins.Text = information.Item4;
            coursesched.Text = information.Item5;
            ASPxLabel1.Text = information.Item1;
            ASPxLabel2.Text = information.Item5;
            ASPxLabel3.Text = information.Item3;

        }

        protected void gridbatch_BeforePerformDataSelect(object sender, EventArgs e)
        {
            try { Session["COURSEID"] = Request["id"].ToString(); } catch (Exception ex) { }
            Session["DATETIME"] = DateTime.Now;
        }

        protected void batchcallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {



        }

        protected void gridbatch_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {

        }

        protected void batchcallbackpanel_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Helper.IOLearninformation iOLearninformation = new Helper.IOLearninformation();
            if (iOLearninformation._validateIfExisting(Request["id"].ToString(), EMP_ID, DESIGNATION, EMP_DIVCLUS, EMP_NATURE, EMP_PLANTILLA))
                if (!iOLearninformation.isEnrolled(Request["id"].ToString(), EMP_ID))
                {
                    successcallback.Value = "1";
                    iOLearninformation._ValidateBatchID(e.Parameter.ToString(), EMP_ID, EMP_NAME, DESIGNATION);
                    return;
                }
            successcallback.Value = "0";
            return;
        }

        protected void griddivcluster_BeforePerformDataSelect(object sender, EventArgs e)
        {
            try { Session["COURSE_ID"] = Request["id"].ToString(); } catch (Exception ex) { }

        }

        protected void gridnature_BeforePerformDataSelect(object sender, EventArgs e)
        {
            try { Session["COURSE_ID"] = Request["id"].ToString(); } catch (Exception ex) { }

        }
        private void BindDataVideoList()
        {
            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT ID  FROM ELEARNING_FILE WHERE (COURSE_ID = :COURSE_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        var a = Request["id"].ToString();
                        cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = Request["id"].ToString();
                        VideoDataList.DataSource = cmd.ExecuteReader();
                        VideoDataList.DataBind();
                        conn.Close();

                    }
                }
            } catch (Exception ex) { }
          
        }
        private void BindDateImageList()
        {
            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT ID  FROM ELEARNING_FILE WHERE (COURSE_ID = :COURSE_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        var a = Request["id"].ToString();
                        cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = Request["id"].ToString();
                        ImageList.DataSource = cmd.ExecuteReader();
                        ImageList.DataBind();
                        conn.Close();

                    }
                }
            } catch (Exception ex) { }
          

        }
        private void BindDataVideoInstruction()
        {
            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT ID  FROM COURSE_FILE WHERE (COURSE_INFO_ID = :COURSE_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        var a = Request["id"].ToString();
                        cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = Request["id"].ToString();
                        VideoInstruction.DataSource = cmd.ExecuteReader();
                        VideoInstruction.DataBind();
                        conn.Close();

                    }
                }
            } catch (Exception ex) { }
      
        }
        private void BindDateImageInstruction()
        {
            try
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();

                    string query = "SELECT ID  FROM COURSE_FILE WHERE (COURSE_INFO_ID = :COURSE_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        var a = Request["id"].ToString();
                        cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = Request["id"].ToString();
                        ImageInstruction.DataSource = cmd.ExecuteReader();
                        ImageInstruction.DataBind();
                        conn.Close();

                    }
                }
            } catch (Exception ex) { }
        }
        private async Task _MetaLoadSource()
        {
            Helper.IOLearninformation iOLearninformation = new Helper.IOLearninformation();
            if (iOLearninformation._FileExtensionReturn(Request["id"].ToString()) == ".mp4")
                Task.Run(() => BindDataVideoList());
            else
                Task.Run(() => BindDateImageList());
        }

        private async Task _MetaDateLoadSource() {
            Helper.IOLearninformation iOLearninformation = new Helper.IOLearninformation();
            if (iOLearninformation._FileExtensionReturnInstruction(Request["id"].ToString()) == ".mp4")
                Task.Run(() => BindDataVideoInstruction());
            else
                Task.Run(() => BindDateImageInstruction());
        }
    }
}
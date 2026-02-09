using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.ELearning.Helper;
using System.Threading.Tasks;

namespace BIIS_PORTAL.ELearning.Admin
{
    public partial class ctr_elearnmanage : System.Web.UI.Page
    {
        private string EMP_NAME { get; set; }
        private string EMP_ID { get; set; }
        private string CourseID;
        ILearnMangeLogs logs = new ILearnMangeLogs();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void Page_Init(object sender, EventArgs e)
        {
            try
            {
                EMP_ID = Session["EMP_NO"].ToString();
                EMP_NAME = Session["FULLNAME"].ToString();
                //EMP_ID = "172263";
                //EMP_NAME = "BOLA , JULIUS JOHN C.";
            }
            catch (Exception ex) { }




        }

        protected void _learnmain_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            try
            {
                var learnID = System.Guid.NewGuid().ToString();
                Helper.ctr_elearnmanage Validate = new Helper.ctr_elearnmanage();
                if (Validate._ValidateCourseName(e.NewValues["COURSE_NAME"].ToString()))
                    return;
                e.NewValues["ID"] = learnID;
                e.NewValues["COURSE_CODE"] = "BI" + System.Guid.NewGuid().ToString().Substring(0, 7).ToUpper();
                e.NewValues["COURSE_PLANTILLA"] = System.Guid.NewGuid().ToString();
                e.NewValues["COURSE_REQUISITE"] = System.Guid.NewGuid().ToString();
                e.NewValues["UPLOADER_ID"] = EMP_ID;
                e.NewValues["UPLOADER_NAME"] = EMP_NAME;
                e.NewValues["UPLOAD_DATE"] = DateTime.Now;
                _LearnFileUploadingSync(learnID);
                logs.LogLearnManageMain(Session["USER_ID"].ToString(), e.NewValues["ID"].ToString(), "INSERT", EMP_NAME, EMP_ID);

            }
            catch (Exception ex) { return; }

        }

        protected void _learnmain_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            Helper.ctr_elearnmanage UpdateFile = new Helper.ctr_elearnmanage();
            if (UpdateFile._validateLearnFileifExisting(e.OldValues["ID"].ToString()))
                _LearnFileUploadingSync(e.OldValues["ID"].ToString());
            else
                LearnUpdateFileTask(e.OldValues["ID"].ToString());

            if (e.OldValues["COURSE_DESC"] != null && e.NewValues["COURSE_DESC"] != null)
                if ((e.OldValues["COURSE_DESC"].ToString() == e.NewValues["COURSE_DESC"].ToString()) && (e.OldValues["COURSE_NAME"].ToString() == e.NewValues["COURSE_NAME"].ToString()))
                    return;
            Helper.ILearnMangeLogs logs = new Helper.ILearnMangeLogs();
            logs.LogLearnManageMain(Session["USER_ID"].ToString(), e.OldValues["ID"].ToString(), "UPDATE", EMP_NAME, EMP_ID);

        }

        protected void _coursetopic_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["COURSE_ID"] = CourseID;
        }

        protected void _CourseSearch_TextChanged(object sender, EventArgs e)
        {
            Helper.ctr_elearnmanage toCourseID = new Helper.ctr_elearnmanage();
            CourseID = toCourseID._CourseID(_CourseSearch.Text);
        }

        protected void _coursetopic_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            Helper.ctr_elearnmanage toCourseID = new Helper.ctr_elearnmanage();
            e.NewValues["ID"] = System.Guid.NewGuid().ToString();
            e.NewValues["COURSE_ID"] = toCourseID._CourseID(_CourseSearch.Text);
            e.NewValues["UPLOADER_NAME"] = EMP_NAME;
            e.NewValues["UPLOADER_ID"] = EMP_ID;
            e.NewValues["UPLOAD_DATE"] = DateTime.Now;
            logs.LogLearnManageSub(Session["USER_ID"].ToString(), e.NewValues["ID"].ToString(), "INSERT", EMP_NAME, EMP_ID);
        }

        protected void _TopicSearch_TextChanged(object sender, EventArgs e)
        {

        }

        protected void _TopicSearch_Callback(object sender, CallbackEventArgsBase e)
        {
            Helper.ctr_elearnmanage toCourseID = new Helper.ctr_elearnmanage();
            Session["MODULE_ID"] = toCourseID._CourseID(_CourseModuleSearch.Text);
            _TopicSearch.DataBind();
        }

        protected void _coursemodule_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Helper.ctr_elearnmanage toCourseID = new Helper.ctr_elearnmanage();
            Session["TOPIC_ID"] = toCourseID._ModuleID(_TopicSearch.Text);
        }

        protected void _coursemodule_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {

            Helper.ctr_elearnmanage toCourseID = new Helper.ctr_elearnmanage();
            var topicID = System.Guid.NewGuid().ToString();
            e.NewValues["ID"] = topicID;
            e.NewValues["TOPIC_ID"] = toCourseID._ModuleID(_TopicSearch.Text);
            e.NewValues["UPLOADER_NAME"] = EMP_NAME;
            e.NewValues["UPLOADER_ID"] = EMP_ID;
            e.NewValues["UPLOAD_DATE"] = DateTime.Now;
            _FileUploadingSync(topicID);

        }
        public async Task _FileUploadingSync(string ID)
        {
            Helper.ctr_elearnmanage toCourseID = new Helper.ctr_elearnmanage();
            if (Session["FileisUploaded"] != null)
                if (Session["FileisUploaded"].ToString() == "1")
                    await Task.Run(() => toCourseID._FileInserting(ID, Session["SessionKey"], Session["SessionFileEX"], EMP_NAME, EMP_ID));
            Session["FileisUploaded"] = null;
            logs.LogLearnManageSubTopic(Session["USER_ID"].ToString(), ID, "INSERT", EMP_NAME, EMP_ID);
            return;
        }


        protected void ASPxUploadControl1_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            Session["SessionKey"] = e.UploadedFile.FileBytes;
            Session["SessionFileEX"] = Path.GetExtension(e.UploadedFile.FileName);
            Session["FileisUploaded"] = "1";
        }

        protected void _CourseSearch_Callback(object sender, CallbackEventArgsBase e)
        {
            _CourseSearch.DataBind();
        }

        protected void _CourseModuleSearch_Callback(object sender, CallbackEventArgsBase e)
        {
            _CourseModuleSearch.DataBind();
        }

        protected void _coursemodule_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            Helper.ctr_elearnmanage UpdateFile = new Helper.ctr_elearnmanage();
            if (UpdateFile._validateFileifExisting(e.OldValues["ID"].ToString()))
                _FileUploadingSync(e.OldValues["ID"].ToString());
            else
                UpdateFileTask(e.OldValues["ID"].ToString());
        }
        private async Task UpdateFileTask(string ID)
        {
            Helper.ctr_elearnmanage UpdateFile = new Helper.ctr_elearnmanage();
            if (Session["FileisUploaded"] != null)
                if (Session["FileisUploaded"].ToString() == "1")
                    await Task.Run(() => UpdateFile._FileUpdating(ID, Session["SessionKey"], Session["SessionFileEX"]));
            Session["FileisUploaded"] = null;
            return;
        }

        protected void ElearningMainFile_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            Session["ElearnFile"] = e.UploadedFile.FileBytes;
            Session["ElearnFileEx"] = Path.GetExtension(e.UploadedFile.FileName);
            Session["ElearnFileisUploaded"] = "1";
        }

        public async Task _LearnFileUploadingSync(string ID)
        {
            Helper.ctr_elearnmanage toCourseID = new Helper.ctr_elearnmanage();
            if (Session["ElearnFileisUploaded"] != null)
                if (Session["ElearnFileisUploaded"].ToString() == "1")
                    await Task.Run(() => toCourseID._LearnFileInserting(ID, Session["ElearnFile"], Session["ElearnFileEx"], EMP_NAME, EMP_ID));
            Session["ElearnFileisUploaded"] = null;
            return;
        }

        private async Task LearnUpdateFileTask(string ID)
        {
            Helper.ctr_elearnmanage UpdateFile = new Helper.ctr_elearnmanage();
            if (Session["ElearnFileisUploaded"] != null)
                if (Session["ElearnFileisUploaded"].ToString() == "1")
                    await Task.Run(() => UpdateFile._LearnFileUpdating(ID, Session["ElearnFile"], Session["ElearnFileEx"]));
            Session["ElearnFileisUploaded"] = null;
            return;
        }




    }
}
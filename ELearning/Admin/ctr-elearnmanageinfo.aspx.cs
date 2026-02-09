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
    public partial class ctr_elearnmanageinfo : System.Web.UI.Page
    {
        private string EMP_NAME { get; set; }
        private string EMP_ID { get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {
            try {
                EMP_ID = Session["EMP_NO"].ToString();
                EMP_NAME = Session["FULLNAME"].ToString();
                //EMP_ID = "172263";
                //EMP_NAME = "BOLA , JULIUS JOHN C.";
            }
            catch (Exception ex) { }

        }

        protected void _CourseBatchGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Helper.ctr_elearnmanage CourseID = new Helper.ctr_elearnmanage();
            Session["BATCHCOURSEID"] = CourseID._CourseID(_CourseQuestion.Text); ;
        }

        protected void _CourseBatchGrid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            Helper.IOCourseManage iOCourseManage = new Helper.IOCourseManage();
            var actID = iOCourseManage._CourseID(_CourseQuestion.Text);
            var uniqueGuID = System.Guid.NewGuid();
            e.NewValues["ID"] = uniqueGuID.ToString();
            e.NewValues["COURSEID"] = actID;
            e.NewValues["COURSENAME"] = _CourseQuestion.Text;
            var batchnumber = Convert.ToInt32(iOCourseManage._batchnumber(actID)) + 1;
            e.NewValues["BATCHNUMBER"] = batchnumber;
            System.TimeSpan value = Convert.ToDateTime(e.NewValues["COURSE_DATE_TO"].ToString()) - Convert.ToDateTime(e.NewValues["COURSE_DATE"].ToString());
            var days = Convert.ToInt32(value.TotalHours);
            e.NewValues["DURATION"] = days.ToString() + " " + "Hours";
            e.NewValues["UPLOADER_NAME"] = EMP_NAME;
            e.NewValues["UPLOADER_ID"] = EMP_ID;
            e.NewValues["UPLOAD_DATE"] = DateTime.Now;
          


        }

        protected void _CourseBatchGrid_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            System.TimeSpan value = Convert.ToDateTime(e.NewValues["COURSE_DATE_TO"].ToString()) - Convert.ToDateTime(e.NewValues["COURSE_DATE"].ToString());
            var days = Convert.ToInt32(value.TotalHours);
            e.NewValues["COURSE_DATE_TO"] = Convert.ToDateTime(e.NewValues["COURSE_DATE_TO"].ToString());
            e.NewValues["COURSE_DATE"] = Convert.ToDateTime(e.NewValues["COURSE_DATE"].ToString());
            e.NewValues["DURATION"] = days.ToString() + " " + "Hours";
        }

        protected void _coursetopic_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Helper.ctr_elearnmanage CourseID = new Helper.ctr_elearnmanage();
            Session["COURSE_ID"] = CourseID._CourseID(_CourseSearch.Text); ;
        }

        protected void _coursetopic_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            Helper.ctr_elearnmanage CourseID = new Helper.ctr_elearnmanage();
            var uniqueID = System.Guid.NewGuid().ToString();
            e.NewValues["ID"] = uniqueID;
            e.NewValues["COURSE_ID"] = CourseID._CourseID(_CourseSearch.Text);
            switch (e.NewValues["INTERACTIVITY"].ToString())
            {
                case "1":
                    e.NewValues["INTERACTIVITY"] = "INTERACTIVE";
                    break;
                case "2":
                    e.NewValues["INTERACTIVITY"] = "NON-INTERACTIVE";
                    break;
            }
            e.NewValues["UPLOADER_NAME"] = EMP_NAME;
            e.NewValues["UPLOADER_ID"] = EMP_ID;
            e.NewValues["UPLOAD_DATE"] = DateTime.Now;
            _LearnFileUploadingSync(CourseID._CourseID(_CourseSearch.Text));
        }

        protected void _coursetopic_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            Helper.ctr_elearnmanage CourseID = new Helper.ctr_elearnmanage();
            if (e.NewValues["INTERACTIVITY"].ToString() == e.OldValues["INTERACTIVITY"].ToString())
            {
                switch (e.NewValues["INTERACTIVITY"].ToString())
                {
                    case "1":
                        e.NewValues["INTERACTIVITY"] = "INTERACTIVE";
                        break;
                    case "2":
                        e.NewValues["INTERACTIVITY"] = "NON-INTERACTIVE";
                        break;
                }
            }
            else {
                switch (e.NewValues["INTERACTIVITY"].ToString())
                {
                    case "1":
                        e.NewValues["INTERACTIVITY"] = "INTERACTIVE";
                        break;
                    case "2":
                        e.NewValues["INTERACTIVITY"] = "NON-INTERACTIVE";
                        break;
                }

            }

            Helper.ctr_elearnmanage UpdateFile = new Helper.ctr_elearnmanage();
            if (UpdateFile._validateLearninfoFileifExisting(CourseID._CourseID(_CourseSearch.Text)))
                _LearnFileUploadingSync(CourseID._CourseID(_CourseSearch.Text));
            else
                LearnUpdateFileTask(CourseID._CourseID(_CourseSearch.Text));



        }

        protected void Learninformation_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            Session["ElearnInfoFile"] = e.UploadedFile.FileBytes;
            Session["ElearnInfoFileEx"] = Path.GetExtension(e.UploadedFile.FileName);
            Session["ElearnInfoFileisUploaded"] = "1";
        }

        public async Task _LearnFileUploadingSync(string ID)
        {
            Helper.ctr_elearnmanage toCourseID = new Helper.ctr_elearnmanage();
            if (Session["ElearnInfoFileisUploaded"] != null)
                if (Session["ElearnInfoFileisUploaded"].ToString() == "1")
                    await Task.Run(() => toCourseID._LearnInfoFileInserting(ID, Session["ElearnInfoFile"], Session["ElearnInfoFileEx"], EMP_NAME, EMP_ID));
            Session["ElearnInfoFileisUploaded"] = null;
            return;
        }

        private async Task LearnUpdateFileTask(string ID)
        {
            Helper.ctr_elearnmanage UpdateFile = new Helper.ctr_elearnmanage();
            if (Session["ElearnInfoFileisUploaded"] != null)
                if (Session["ElearnInfoFileisUploaded"].ToString() == "1")
                   await Task.Run(() => UpdateFile._LearninfoFileUpdating(ID, Session["ElearnInfoFile"], Session["ElearnInfoFileEx"]));
            Session["ElearnInfoFileisUploaded"] = null;
            return;
        }


    }
}
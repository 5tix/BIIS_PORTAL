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

namespace BIIS_PORTAL.ELearning
{

    public partial class ELearnCourseManage : System.Web.UI.Page
    {
        protected string CourseID;
        protected string CourseName;
        protected string CourseIDtoName;
        protected string CoursePatillaID;
        protected string CourseNametoID;
        protected string CourseRequisiteID;
        protected string CourseQuestionID;
        string PantillaID;
        bool PlantillaValidation;

        protected void Page_Load(object sender, EventArgs e)
        {
            try {
                EmpID = Session["EMP_NO"].ToString();
                EmpName = Session["FULLNAME"].ToString();
                //EmpID = "172263";
                //EmpName = "BOLA , JULIUS JOHN C.";
            }
            catch (Exception ex) { }

        }

        public string EmpID { get; set; }
        public string EmpName { get; set; }


        protected void _CourseRequirement_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["COURSE_ID"] = CourseID;
            Session["COURSE_ID_PLANTILLA"] = CourseID;
        }

        protected void _CourseSearch_TextChanged(object sender, EventArgs e)
        {
            _CourseInformation();
            _CourseDesignation.DataBind();
        }

        private void _CourseInformation()
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = _CourseSearch.Text;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        CourseID = dt.Rows[0]["ID"].ToString();
                        CoursePatillaID = dt.Rows[0]["COURSE_PLANTILLA"].ToString();

                    }
                    else
                    {

                    }
                }

            }
        }

        protected void _CourseRequirement_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {

            try
            {
                if (_PlantillaValidation(e.NewValues["PLANTILLA"].ToString()))
                    return;
                var uniqueGuID = System.Guid.NewGuid();
                e.NewValues["ID"] = uniqueGuID.ToString();
                e.NewValues["COURSE_ID"] = CourseID;
                e.NewValues["COURSE_PLANTILLA_ID"] = CoursePatillaID;
                e.NewValues["PLANTILLA_ID"] = _Pantilla(e.NewValues["PLANTILLA"].ToString());
                e.NewValues["UPLOADER_NAME"] = EmpName;
                e.NewValues["UPLOADER_ID"] = EmpID;
                e.NewValues["UPLOAD_DATE"] = DateTime.Now;
            }
            catch (Exception ex) { return; }

        }

        private bool _PlantillaValidation(string Pantilla)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_DESIGNATION WHERE (PLANTILLA = :PLANTILLA) AND (COURSE_ID = :COURSE_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("PLANTILLA", OracleDbType.NVarchar2).Value = Pantilla;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = CourseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        PlantillaValidation = true;
                    }
                    else
                    {
                        PlantillaValidation = false;
                    }
                }

            }
            return PlantillaValidation;
        }

        protected string _Pantilla(string PantillaName)
        {


            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LK_PLANTILLA WHERE (PLANTILLA = :PLANTILLA) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("PLANTILLA", OracleDbType.NVarchar2).Value = PantillaName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        PantillaID = dt.Rows[0]["ID"].ToString();
                    }
                    else
                    {

                    }
                }

            }

            return PantillaID;
        }

        protected void _CourseRequisiteGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["COURSE_NAME"] = CourseName;
            Session["COURSE_REQUISITE"] = CourseIDtoName;
            Session["COURSE_REQUISITEGRID_ID"] = CourseIDtoName;
        }

        protected void _CourseRequisite_TextChanged(object sender, EventArgs e)
        {
            CourseName = _CourseRequisite.Text;
            _SelectingCourseName();


        }

        private void _SelectingCourseName()
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = _CourseRequisite.Text;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        //CourseID = dt.Rows[0]["ID"].ToString();
                        CourseIDtoName = dt.Rows[0]["COURSE_REQUISITE"].ToString();
                    }
                    else
                    {

                    }
                }

            }
        }

        protected void _CourseRequisiteGrid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var uniqueGuID = System.Guid.NewGuid();
            e.NewValues["ID"] = uniqueGuID.ToString();
            _CourseIDSelection(e.NewValues["COURSE_NAME"].ToString());
            e.NewValues["COURSE_REQUISITE_ID"] = CourseIDtoName;
            e.NewValues["COURSE_ID"] = CourseNametoID;
            e.NewValues["UPLOADER_NAME"] = EmpName;
            e.NewValues["UPLOADER_ID"] = EmpID;
            e.NewValues["UPLOAD_DATE"] = DateTime.Now;
        }

        private void _CourseIDSelection(string CourseName)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (COURSE_NAME = :CourseName) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseName", OracleDbType.NVarchar2).Value = CourseName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        //CourseID = dt.Rows[0]["ID"].ToString();
                        CourseNametoID = dt.Rows[0]["ID"].ToString();
                        CourseRequisiteID = dt.Rows[0]["COURSE_REQUISITE"].ToString();
                    }
                    else
                    {

                    }
                }

            }


        }

        protected void _CourseRequisiteGrid_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {

            if (e.DataColumn.FieldName == "COURSE_ID")
            {
                string fieldName = e.GetValue("COURSE_ID").ToString();
                SelectingHTML(fieldName);
                e.Cell.Text = Session["CourseHTMLName"].ToString();
            }


        }
        public void SelectingHTML(String fieldName)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE (ID = :tbCourseID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("tbCourseID", OracleDbType.NVarchar2).Value = fieldName;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        Session["CourseHTMLName"] = dt.Rows[0]["COURSE_NAME"].ToString();
                    }
                    else
                    {


                    }
                }
            }


        }

        protected void _CourseRequisiteGrid_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

        }

        protected void _CourseNatureGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Helper.IOCourseManage iOCourseManage = new Helper.IOCourseManage();
            Session["NATURE_COURSE_ID"] =iOCourseManage._CourseID(_CourseNature.Text);
        }

        protected void _CourseNatureGrid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            Helper.IOCourseManage iOCourseManage = new Helper.IOCourseManage();
            e.NewValues["ID"] = System.Guid.NewGuid().ToString();
            e.NewValues["COURSE_ID"] = iOCourseManage._CourseID(_CourseNature.Text);
            e.NewValues["NATURE_ID"] = iOCourseManage._NatureID(e.NewValues["NATURE_NAME"].ToString());
            e.NewValues["UPLOADER_NAME"] = EmpName;
            e.NewValues["UPLOADER_ID"] = EmpID;
            e.NewValues["UPLOAD_DATE"] = DateTime.Now;

        }

        protected void _CoursePresentOffice_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Helper.IOCourseManage iOCourseManage = new Helper.IOCourseManage();
            Session["DIV_CLUSID"] = iOCourseManage._CourseID(_CoursePresent.Text);
        }

        protected void _CoursePresentOffice_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            Helper.IOCourseManage iOCourseManage = new Helper.IOCourseManage();
            e.NewValues["ID"] = System.Guid.NewGuid().ToString();
            e.NewValues["COURSE_ID"] = iOCourseManage._CourseID(_CoursePresent.Text);
            e.NewValues["DIV_CLUSID"] = iOCourseManage._PresentID(e.NewValues["DIV_CLUS_NAME"].ToString());
            e.NewValues["UPLOADER_NAME"] = EmpName;
            e.NewValues["UPLOADER_ID"] = EmpID;
            e.NewValues["UPLOAD_DATE"] = DateTime.Now;
        }
    }
}
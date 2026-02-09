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

namespace BIIS_PORTAL.ELearning.Helper
{
    public class IOLearninformation
    {
        public string CourseName { get; set; }
        public string CourseDesc { get; set; }
        public string Courseint { get; set; }
        public string CourseVenue { get; set; }
        public string CourseInfo { get; set; }
        public string CourseRequisite { get; set; }

        public bool CourseReq;
        public int RowCount;
        public string requisiteID;

        public string _CourseRequisiteID(string courseid)
        {
            var courseRequisiteID = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_REQUISITE FROM ELEARNING_MAIN WHERE (ID = :COURSE_ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseid;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        courseRequisiteID = dt.Rows[0]["COURSE_REQUISITE"].ToString();
                    }
                    else
                    {
                    }
                }
            }

            return courseRequisiteID;
        }

        public Tuple<string, string, string, string, string> _LearnInformationCourseID(string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ELEARNING_MAIN.COURSE_NAME , ELEARNING_MAIN.COURSE_DESC, COURSE_INFORMATION.INFO , COURSE_INFORMATION.VENUE,COURSE_INFORMATION.INTERACTIVITY FROM ELEARNING_MAIN,COURSE_INFORMATION WHERE (ELEARNING_MAIN.ID = :ID) AND ELEARNING_MAIN.ID = COURSE_INFORMATION.COURSE_ID ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        CourseName = dt.Rows[0]["COURSE_NAME"].ToString();
                        CourseDesc = dt.Rows[0]["COURSE_DESC"].ToString();
                        CourseVenue = dt.Rows[0]["VENUE"].ToString();
                        CourseInfo = dt.Rows[0]["INFO"].ToString();
                        Courseint = dt.Rows[0]["INTERACTIVITY"].ToString();

                    }
                    else
                    {
                    }
                }
            }
            return new Tuple<string, string, string, string, string>(CourseName, CourseDesc, CourseVenue, CourseInfo, Courseint);
        }

        public void _ValidateBatchID(string batchID, string EmpID, string EmpName, string designation)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_BATCH WHERE (ID = :ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = batchID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        _insertvalidatedbatch(dt.Rows[0]["COURSEID"].ToString(), EmpID, dt.Rows[0]["BATCHNUMBER"].ToString(), EmpName, designation);
                    }
                    else
                    {
                    }
                }
            }
        }
        public void _insertvalidatedbatch(string courseID, string empID, string batchnumber, string uploadname, string designation)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO COURSE_REQUEST (ID,COURSE_ID,EMP_ID,STATUS,BATCHNUMBER,DESIGNATION,UPLOADER_NAME,UPLOADER_ID,UPLOAD_DATE,ISCANCELED,ISDECLINED) VALUES (:ID,:COURSE_ID,:EMP_ID,:STATUS,:BATCHNUMBER,:DESIGNATION,:UPLOADER_NAME,:UPLOADER_ID,:UPLOAD_DATE,:ISCANCELED,:ISDECLINED)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = System.Guid.NewGuid().ToString();
                    cmd.Parameters.Add(":COURSE_ID", OracleDbType.Varchar2).Value = courseID;
                    cmd.Parameters.Add(":EMP_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":STATUS", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":BATCHNUMBER", OracleDbType.Varchar2).Value = batchnumber;
                    cmd.Parameters.Add(":DESIGNATION", OracleDbType.Varchar2).Value = designation;
                    cmd.Parameters.Add(":UPLOADER_NAME", OracleDbType.Varchar2).Value = uploadname;
                    cmd.Parameters.Add(":UPLOADER_ID", OracleDbType.Varchar2).Value = empID;
                    cmd.Parameters.Add(":UPLOAD_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ISCANCELED", OracleDbType.Varchar2).Value = "0";
                    cmd.Parameters.Add(":ISDECLINED", OracleDbType.Varchar2).Value = "0";
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

            }


        }

        public bool _validateIfExisting(string courseID, string empID, string designation, string divclus, string natureapp,string empplantilla)
        {
            var isExisting = false;

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_REQUEST WHERE (COURSE_ID = :COURSE_ID) AND (EMP_ID = :EMP_ID) AND ISCANCELED = 0 AND ISDECLINED = 0 AND STATUS = 0";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return isExisting;
                    }
                    else
                    {

                        if (!_ValidateIfFinished(courseID, empID))
                            if (_ValidatingCourseOnComplete(_validateifRequisite(courseID), empID))
                                if ((_validateDesignation(courseID, designation, empplantilla)) || (NoneDesignation(courseID)))
                                    if ((_ValidateDivClus(divclus, courseID))||(NoneDivisionCluster(courseID)))
                                        if ((_ValidateNatureApp(natureapp, courseID))||(NoneNatureApp(courseID)))
                                            isExisting = true;
                        return isExisting;
                    }

                }
            }
        }

        public bool _ValidateDivClus(string divclusID, string courseID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_DIV_CLUS WHERE (COURSE_ID = :COURSE_ID) AND (DIV_CLUSID = :DIV_CLUSID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("DIV_CLUSID", OracleDbType.NVarchar2).Value = divclusID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return true;
                    }
                }
            }
            return false;
        }
        private bool NoneDivisionCluster(string courseID) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_DIV_CLUS WHERE (COURSE_ID = :COURSE_ID) AND DIV_CLUS_NAME = 'NONE'";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return true;
                    }
                }
            }
            return false;

        }

        public bool _ValidateNatureApp(string natureappID, string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_NATURE WHERE (COURSE_ID = :COURSE_ID) AND (NATURE_ID = :NATURE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("NATURE_ID", OracleDbType.NVarchar2).Value = natureappID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return true;
                    }
                }
            }
            return false;
        }
        private bool NoneNatureApp(string courseID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_NATURE WHERE (COURSE_ID = :COURSE_ID) AND NATURE_NAME = 'NONE'";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return true;
                    }
                }
            }
            return false;


        }



        public string _validateifRequisite(string courseID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_REQUISITE FROM ELEARNING_MAIN WHERE (ID = :COURSE_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        requisiteID = dt.Rows[0]["COURSE_REQUISITE"].ToString();
                        _ValidateNumberOfRequisite(requisiteID);
                    }
                }
            }
            return requisiteID;
        }




        public int _ValidateNumberOfRequisite(string ID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COUNT(COURSE_ID) FROM COURSE_REQUISITE WHERE (COURSE_REQUISITE_ID = :COURSE_REQUISITE)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_REQUISITE", OracleDbType.NVarchar2).Value = _validateifRequisite(ID);
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        RowCount = Convert.ToInt32(dt.Rows[0]["COUNT(COURSE_ID)"].ToString());
                    }
                }
            }
            return RowCount;
        }




        public string _validateFInishedUser(string courseID, string empID)
        {
            var userMaxFinished = "";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COUNT(COURSE_ID) FROM COURSE_FINISHED WHERE (COURSE_ID = :COURSE_ID) AND (EMP_ID = :EMP_ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        userMaxFinished = dt.Rows[0]["COUNT(COURSE_ID)"].ToString();
                    }
                }
            }
            return userMaxFinished;
        }



        public bool _ValidateIfFinished(string courseID, string empID)
        {
            var isExisting = false;

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LEARNING_EMP_COURSE WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID) AND ISDELETED = 0";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        isExisting = true;
                    }
                }
            }

            return isExisting;
        }
        private bool _ValidatingCourseOnComplete(string Course_requisite_id, string EmpID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_REQUISITE WHERE (COURSE_REQUISITE_ID = :COURSE_REQUISITE_ID) AND EXISTS (SELECT EMP_ID, COURSE_ID FROM COURSE_FINISHED WHERE COURSE_REQUISITE.COURSE_ID = COURSE_ID AND (EMP_ID = : EMP_ID ))";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_REQUISITE_ID", OracleDbType.NVarchar2).Value = Course_requisite_id;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = EmpID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count == RowCount)
                    {

                        CourseReq = true;

                    }
                    else
                    {
                        CourseReq = false;
                    }
                }
            }
            return CourseReq;
        }

        private bool _validateDesignation(string courseID, string designation,string empplantilla)
        {
            var isExisting = false;

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM ELEARNING_MAIN WHERE(ID = :CourseID) AND EXISTS(SELECT COURSE_ID FROM COURSE_DESIGNATION WHERE ELEARNING_MAIN.ID = COURSE_ID AND (PLANTILLA_ID = :PLANTILLA) )";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("PLANTILLA", OracleDbType.NVarchar2).Value = empplantilla;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        isExisting = true;

                    }

                }
            }
            return isExisting;
        }
        private bool NoneDesignation(string courseID) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM COURSE_DESIGNATION WHERE (COURSE_ID = : courseID) AND PLANTILLA = 'NONE'";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        return true;
                    }
                }
            }
            return false;

        }

        public bool isEnrolled(string courseID, string empID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LEARNING_EMP_COURSE WHERE (EMP_ID = :EMP_ID) AND (COURSE_ID = :COURSE_ID) AND ISDELETED = 0";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        return true;

                    }

                }
            }

            return false;
        }

        public string _ifDesignationNotAvailable(string empPlantillaID) {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT * FROM LK_PLANTILLA WHERE (ID = :ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = empPlantillaID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        return dt.Rows[0]["PLANTILLA"].ToString();

                    }

                }
            }
            return "NO DESIGNATION";
        }
        public string _FileExtensionReturn(string ID) {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT FILE_EXTENSION FROM ELEARNING_FILE WHERE (COURSE_ID = :ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        return dt.Rows[0]["FILE_EXTENSION"].ToString();

                    }

                }
            }

            return "";
        }
        public string _FileExtensionReturnInstruction(string ID)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT FILE_EXTENSION FROM COURSE_FILE WHERE (COURSE_INFO_ID = :ID)";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {

                        return dt.Rows[0]["FILE_EXTENSION"].ToString();

                    }

                }
            }

            return "";
        }



    }
}
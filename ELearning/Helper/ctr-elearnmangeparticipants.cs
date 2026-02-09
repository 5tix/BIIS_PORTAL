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
using System.Drawing;

namespace BIIS_PORTAL.ELearning.Helper
{
    public class ctr_elearnmangeparticipants
    {
        public Tuple<string, string, string, string,string,string> _PopupPopulating(string courseID, string empID)
        {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ELEARNING_MAIN.COURSE_NAME ,ELEARNING_MAIN.COURSE_DESC , COURSE_INFORMATION.SPEAKER , COURSE_INFORMATION.INFO, COURSE_BATCH.COURSE_DATE ,COURSE_BATCH.COURSE_DATE_TO FROM ELEARNING_MAIN,COURSE_INFORMATION,LEARNING_EMP_COURSE,COURSE_BATCH WHERE (ELEARNING_MAIN.ID = :COURSE_ID) AND COURSE_INFORMATION.COURSE_ID = ELEARNING_MAIN.ID AND (LEARNING_EMP_COURSE.EMP_ID =:EMP_ID) AND (LEARNING_EMP_COURSE.COURSE_ID = :COURSE_ID) AND COURSE_BATCH.COURSE_ID = LEARNING_EMP_COURSE.COURSE_ID AND COURSE_BATCH.BATCHNUMBER = LEARNING_EMP_COURSE.BATCHNUMBER";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;
                    cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empID;
                    cmd.Parameters.Add("COURSE_ID", OracleDbType.NVarchar2).Value = courseID;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {


                        return new Tuple<string, string, string, string, string, string>(dt.Rows[0]["COURSE_NAME"].ToString(), dt.Rows[0]["COURSE_DESC"].ToString(), dt.Rows[0]["SPEAKER"].ToString(), dt.Rows[0]["INFO"].ToString(), dt.Rows[0]["COURSE_DATE"].ToString(), dt.Rows[0]["COURSE_DATE_TO"].ToString());
                    }

                }
            }
            return new Tuple<string, string, string, string,string,string>("","","","","","");
        }

    }
}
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
    public class IOUserView
    {
        private string GridCardID;

        public string GridCardRequisite(string courseCard) {

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT COURSE_REQUISITE FROM ELEARNING_MAIN WHERE (ID = :CourseCode) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("CourseCode", OracleDbType.NVarchar2).Value = courseCard;

                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        GridCardID = dt.Rows[0]["COURSE_REQUISITE"].ToString();
                    }
                }
            }
            return GridCardID;
        }

    }
}
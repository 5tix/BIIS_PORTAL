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
using System.Threading.Tasks;

namespace BIIS_PORTAL.ELearning.HTTPHandler
{
    /// <summary>
    /// Summary description for LearnDescription
    /// </summary>
    public class LearnDescription : IHttpHandler
    {

        public void ProcessRequest(HttpContext context)
        {
            string id = context.Request.QueryString["id"].ToString();
            byte[] bytes;
            string contentType;
            string name = "Sample";
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT ID , FILE_BINARY , FILE_EXTENSION FROM ELEARNING_FILE WHERE (ID = :ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = id;
                    OracleDataReader dataReader = cmd.ExecuteReader();
                    dataReader.Read();
                    bytes = (byte[])dataReader["FILE_BINARY"];
                    contentType = dataReader["FILE_EXTENSION"].ToString();
                    conn.Close();
                }
            }
            context.Response.Clear();
            context.Response.Buffer = true;
            context.Response.AppendHeader("Content-Disposition", "attachment; filename=" + name);
            context.Response.ContentType = contentType;
            context.Response.BinaryWrite(bytes);
            context.Response.End();


        }

        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}
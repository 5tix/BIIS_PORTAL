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

namespace BIIS_PORTAL.ELearning.HTTPHandler
{
    /// <summary>
    /// Summary description for UserManual
    /// </summary>
    public class UserManual : IHttpHandler
    {

        public void ProcessRequest(HttpContext context)
        {

            byte[] bytes;
            string contentType;
            string name = "Sample";


            string constr = ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString;
            using (OracleConnection con = new OracleConnection(constr))
            {
                using (OracleCommand cmd = new OracleCommand())
                {
                    cmd.CommandText = "SELECT ID , FILE_BINARY , FILE_EXTENSION FROM LEARNING_FILE WHERE (SUB_TOPIC_ID = :ID) ";
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = "usermanual";
                    cmd.Connection = con;
                    con.Open();
                    using (OracleDataReader sdr = cmd.ExecuteReader())
                    {
                        sdr.Read();
                        bytes = (byte[])sdr["FILE_BINARY"];
                        contentType = sdr["FILE_EXTENSION"].ToString();
                        
                    }
                    con.Close();
                }
            }



            context.Response.Buffer = true;
            context.Response.Charset = "";

            if (context.Request.QueryString["download"] == "1")
            {
                var filename = DateTime.Now.ToString("MM-dd-yyyy");
                context.Response.AppendHeader("Content-Disposition", string.Format("{0}; filename={1}{2}", false ? "Inline" : "Attachment", "User-Manual", contentType));
            }
            context.Response.Cache.SetCacheability(HttpCacheability.NoCache);
            context.Response.ContentType = "application/pdf";
            context.Response.BinaryWrite(bytes);
            context.Response.Flush();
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
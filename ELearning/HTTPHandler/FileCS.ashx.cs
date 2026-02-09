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

namespace BIIS_PORTAL.ELearning
{
    /// <summary>
    /// Summary description for FileCS
    /// </summary>
    public class FileCS : IHttpHandler
    {
        private string TopicName;
        public void ProcessRequest(HttpContext context)
        {
            string id = context.Request.QueryString["id"].ToString();
            byte[] bytes;
            string contentType;
            string name = "Sample";
            

            string constr = ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString;
            using (OracleConnection con = new OracleConnection(constr))
            {
                using (OracleCommand cmd = new OracleCommand())
                {
                    cmd.CommandText = "SELECT ID , FILE_BINARY , FILE_EXTENSION FROM LEARNING_FILE WHERE (SUB_TOPIC_ID = :ID) ";
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = id;
                    cmd.Connection = con;
                    con.Open();
                    using (OracleDataReader sdr = cmd.ExecuteReader())
                    {
                        sdr.Read();
                        bytes = (byte[])sdr["FILE_BINARY"];
                        contentType = sdr["FILE_EXTENSION"].ToString();
                        //fileName = sdr["Name"].ToString();
                    }
                    con.Close();
                }
            }



            context.Response.Buffer = true;
            context.Response.Charset = "";

            if (context.Request.QueryString["download"] == "1")
            {
                var filename = DateTime.Now.ToString("MM-dd-yyyy");
                context.Response.AppendHeader("Content-Disposition", string.Format("{0}; filename={1}{2}", false ? "Inline" : "Attachment", FileName(id), contentType));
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

        private string FileName(string ID)
        {
            
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
            {
                conn.Open();
                string query = "SELECT TOPIC_DESC FROM LEARNING_SUB_TOPIC WHERE (ID = :ID) ";
                using (var cmd = new OracleCommand(query, conn))
                {
                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ID;
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        TopicName = dt.Rows[0]["TOPIC_DESC"].ToString();
                    }
                    else
                    {

                    }
                }
            }


            return TopicName;
        }
    }
}
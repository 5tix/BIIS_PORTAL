using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace BIIS_PORTAL.ELearning.HTTPHandler
{
    public partial class FileDownload : System.Web.UI.Page
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            try
            {
                if ((Request["ID"].ToString()) != null)
                {

                    using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                    {
                        conn.Open();
                        string query = "SELECT FILEATTACHMENT ,FILLEEX FROM COURSE_NOMINATION_DECLINE WHERE (ID = :ID)";
                        using (var cmd = new OracleCommand(query, conn))
                        {
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = (Request["ID"].ToString());
                            OracleDataReader reader = cmd.ExecuteReader();
                            var dt = new DataTable();
                            dt.Load(reader);
                            if (dt.Rows.Count > 0)
                            {
                                var attachmentfile = (byte[])dt.Rows[0]["FILEATTACHMENT"];



                                var filename = DateTime.Now.ToString("MM-dd-yyyy");
                                var filetype = dt.Rows[0]["FILLEEX"].ToString();
                                Response.Clear();
                                Response.ContentType = "application/" + filetype;

                                //Response.AddHeader("content-disposition",
                                //    string.Format("attachment; filename={0}.{1}", DateTime.Now.ToString("yyyyMMdd"), filename));
                                Response.AddHeader("Content-Disposition", string.Format("{0}; filename={1}{2}", false ? "Inline" : "Attachment", filename, filetype));
                                Response.AddHeader("content-length", attachmentfile.Length.ToString());

                                Response.BinaryWrite(attachmentfile);
                                Response.Flush();
                                Response.Close();
                            }




                        }

                    }


                }
            }
            catch (Exception ex)
            {

                string message = " : INVALID FILE : ";
                string script = "window.onload = function(){ alert('";
                script += message;
                script += "')};";
                ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                //Response.Redirect("default.aspx");
                Response.Write("<script>window.location = 'default.aspx';alert('NO FILE ATTACHMENT TO DOWNLOAD..');</script>");
            }
        }
    }
}
using Ionic.Zip;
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

namespace BIIS_PORTAL.E_Learning
{
    public partial class download_trn_attachment1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (Request["ID"] != null)
                {

                    using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
                    {
                        conn.Open();
                        string query = "SELECT ID, TRAINING_ID, ATTACHMENT, ATTACHMENT_NAME, ATTACHMENT_TYPE FROM TRAINING_ATTACHMENTS WHERE (ID = :ID)";
                        using (var cmd = new OracleCommand(query, conn))
                        {
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = Request["ID"];
                            OracleDataReader reader = cmd.ExecuteReader();
                            var dt = new DataTable();
                            dt.Load(reader);
                            if (dt.Rows.Count > 0)
                            {
                                var attachmentfile = (byte[])dt.Rows[0]["ATTACHMENT"];
                                var ID = dt.Rows[0]["ID"].ToString();
                                var filename = dt.Rows[0]["ATTACHMENT_NAME"].ToString();
                                var filetype = dt.Rows[0]["ATTACHMENT_TYPE"].ToString();
                                Response.Clear();
                                Response.ContentType = "application/" + filetype;
                                Response.AddHeader("Content-Disposition", string.Format("{0}; filename={1}", false ? "Inline" : "Attachment", filename));
                                Response.AddHeader("content-length", attachmentfile.Length.ToString());

                                Response.BinaryWrite(attachmentfile);
                                Response.Flush();
                                Response.Close();
                            }
                        }
                        conn.Close();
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
                Response.Redirect("userprofile.aspx");
            }
        }
    }
}
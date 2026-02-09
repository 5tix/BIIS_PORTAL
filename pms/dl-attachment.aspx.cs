using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.ecc.Helper;
using BIIS_PORTAL.ecc_approval.Helper;
using System.Data;
using System.Globalization;
using DevExpress.XtraPrinting;
using Dapper;
using System.IO;
using System.Collections;
using DevExpress.Web;
using System.Net;
using Newtonsoft.Json.Linq;
using System.Drawing;
using Newtonsoft.Json;
using DevExpress.XtraGrid;
using System.Windows.Forms;
using System.Net.NetworkInformation;
using BIIS_PORTAL.pms.cls;
using static BIIS_PORTAL.pms.cls.ProjConnection;
using static BIIS_PORTAL.pms.cls.ProjModel;
using static BIIS_PORTAL.pms.cls.ProjQuery;

namespace BIIS_PORTAL.pms
{
    public partial class dl_attachment : System.Web.UI.Page
    {
        ProjConnection pc = new ProjConnection();
        ProjModel pm = new ProjModel();
        ProjQuery pq = new ProjQuery();

        protected void Page_Init(object sender, EventArgs e)
        {
            try
            {
                if (Request["ID"] != null)
                {

                    using (var conn = pc.GetConnectionPMS())
                    {
                        conn.Open();
                        string query = "SELECT ID,ATTACHMENT,ATTACHMENT_TYPE,ATTACHMENT_NAME FROM PROJ_ATTACH WHERE (ID = :ID) ";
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
                Response.Redirect("default.aspx");
            }


        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }
    }
}
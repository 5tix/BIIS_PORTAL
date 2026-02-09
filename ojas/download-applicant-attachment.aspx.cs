using Ionic.Zip;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using System.IO;

namespace BIIS_PORTAL.oja
{
    public partial class download_applicant_attachment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
                return;
            string id = Request.QueryString["id"];
            string name = Request.QueryString["fullname"];
            if (String.IsNullOrEmpty(id) || string.IsNullOrEmpty(name))
                Response.End();
            var zf = new ZipFile();
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_OJAS_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.CommandText = string.Format("SELECT FILENAME, FILE_TYPE, FILE_BLOB FROM OJA_FILE WHERE USER_ID = '{0}' AND FILE_BLOB IS NOT NULL", id);
                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                zf.AddEntry(string.Format("{0}-{1}", dr[1], dr[0]), (byte[])dr[2]);
                            }
                        }
                    }
                    name = name.Replace('.', '_').Replace(',', '_').Replace(" ", "_");
                    var zipMS = new MemoryStream();
                    zf.Save(zipMS);
                    byte[] fileData = zipMS.GetBuffer();
                    zipMS.Seek(0, SeekOrigin.Begin);
                    zipMS.Flush();
                    Response.Clear();
                    Response.AddHeader("content-disposition", string.Format("attachment;filename={0}.zip", name));
                    Response.ContentType = "application/zip";
                    Response.BinaryWrite(fileData);
                    Response.End();
                }
                catch (Exception)
                {

                }
            }
        }
    }
}
using BIIS_PORTAL.IntelDivision.Table;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision
{
    public partial class download : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var reportId = Request.QueryString["reportId"];
            var fileDb = Request["fileDb"];
            var fileType = Request["fileType"];
       
            if (fileDb == "bailfile")
            {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
                {

                    var sql = "SELECT * FROM INTEL_REPORTING_FILE WHERE REPORT_ID = :REPORT_ID AND FILE_TYPE = :FILE_TYPE";
                    var data = new
                    {
                        REPORT_ID = reportId,
                        FILE_TYPE = fileType,
                    };

                    var res = conn.QueryFirstOrDefault<INTEL_REPORTING_FILE>(sql, data);
                   
                    if(res == null)
                    {
                        return;
                    }

                    if(res.FILE_BLOB == null)
                    {
                        return;
                    }
                    
                    try
                    {
                        using (var stream = new MemoryStream(res.FILE_BLOB))
                        {
                            Response.Clear();

                            Response.ContentType = "application/octet-stream";

                            Response.AddHeader("Content-Disposition", string.Format("attachment; filename={0}", res.FILE_NAME));

                            Response.OutputStream.Write(res.FILE_BLOB, 0, res.FILE_BLOB.Length);

                            Response.End();


                        }
                    }
                    catch (Exception ex)
                    {

                    }

                }

            }
            else if(fileDb == "reportingfile")
            {

            }


        }
    }
}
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
using BIIS_PORTAL.ELearning.Helper;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using DevExpress.XtraReports.UI;

namespace BIIS_PORTAL.ELearning
{
    public partial class NTEPrint : System.Web.UI.Page
    {
        private string fullname;
        protected void Page_Load(object sender, EventArgs e)
        {
            var empID = Request["EMP_ID"].ToString();
            string[] massPrint = empID.ToString().Split(",".ToCharArray());
            
            for (int a = 0; a < massPrint.Length; a++)
            {
                _EmpInfo(massPrint[a]);
                NTECertificate summary = new NTECertificate();
                summary.Parameters["xrnamedesignation"].Value = fullname;
                summary.Parameters["xrdate"].Value = DateTime.Now.ToString();
                using (MemoryStream ms = new MemoryStream())
                {
                    summary.ExportToPdf(ms, new PdfExportOptions() { ShowPrintDialogOnOpen = true });
                    WriteDocumentToResponse(ms.ToArray(), "pdf", true, "NTEReport.pdf");
                }
            }

            void WriteDocumentToResponse(byte[] documentData, string format, bool isInline, string fileName)
            {
                try
                {
                    string contentType;
                    string disposition = (isInline) ? "inline" : "attachment";
                    Response.Clear();
                    Response.ContentType = "application/" + ".pdf";
                    Response.AddHeader("Content-Disposition", String.Format("{0}; filename={1}", disposition, fileName));
                    Response.BinaryWrite(documentData);
                    Response.Flush();
                    Response.Close();
                    
                }
                catch(Exception ex) { }
              


            }
            void _EmpInfo(string empIDs) {
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["_ELearningConnection_Local"].ConnectionString))
                {
                    conn.Open();
                    string query = "SELECT * FROM LEARNING_EMP_COURSE WHERE (EMP_ID = :EMP_ID) ";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        cmd.Parameters.Add("EMP_ID", OracleDbType.NVarchar2).Value = empIDs;
                        OracleDataReader reader = cmd.ExecuteReader();
                        var dt = new DataTable();
                        dt.Load(reader);
                        if (dt.Rows.Count > 0)
                        {

                            fullname = dt.Rows[0]["FULLNAME"].ToString();


                        }
                        else
                        {

                        }
                    }
                }
            }

        }
    }
}
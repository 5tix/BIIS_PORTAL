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
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.personal_record.Helper;

namespace BIIS_PORTAL.personal_record.report
{
    public partial class MedicalGenerate : System.Web.UI.Page
    {
        connectionstring constring = new connectionstring();
        personalcode Icode = new personalcode();

        protected void Page_Load(object sender, EventArgs e)
        {

            //string USER_ID = "39E45C8BA0BC49ED81D3EE3364FAF427";
            //USER_ID = "39E45C8BA0BC49ED81D3EE3364FAF427";

            try
            {
                string USER_ID = Session["USER_ID"].ToString();
                var empID = USER_ID;
                var items = DapperProfileInformation(empID);
                MedicalReport summary = new MedicalReport();
                summary.Parameters["NAME"].Value = items.FULLNAME;
                summary.Parameters["BIRTHDATE"].Value = items.BIRTHDATE.ToString("MMMM dd, yyyy");
                summary.Parameters["ADDRESS"].Value = items.PERMA_ADDRESS;
                summary.Parameters["USER_ID"].Value = empID;
                using (MemoryStream ms = new MemoryStream())
                {
                    summary.ExportToPdf(ms, new PdfExportOptions() { ShowPrintDialogOnOpen = true });
                    WriteDocumentToResponse(ms.ToArray(), "pdf", true, "MedicalRecord.pdf");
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
                    catch (Exception ex) { }
                }
            } catch (Exception ex) { }

           
           
        }
        public (string FULLNAME, DateTime BIRTHDATE, string PERMA_ADDRESS) DapperProfileInformation(string USER_ID)
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = "SELECT FULLNAME , BIRTHDATE , PERMA_ADDRESS FROM PDS_PERSONAL WHERE  USER_ID = : USER_ID";
                return connection.Query<(string, DateTime, string)>(query, new { USER_ID }).FirstOrDefault();
            }
        }

    }
}
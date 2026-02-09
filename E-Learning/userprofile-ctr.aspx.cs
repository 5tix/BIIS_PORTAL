using Dapper.Oracle;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using RestSharp;
using Dapper;
using BIIS_PORTAL.personal_record.Helper;
using DevExpress.Web;

namespace BIIS_PORTAL.E_Learning
{
    public partial class userprofile_ctr : System.Web.UI.Page
    {
        string USER_ID;
        protected void Page_Load(object sender, EventArgs e)
        {
            USER_ID = Session["USER_ID"].ToString();
        }


        protected void CTRUserprofile_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            string abc = cboUserCTR.Value.ToString();
            //employee_info_ctr.SelectParameters["USER_ID"].Name = abc;
            //personalinfoctrgrid.DataBind();
            //TrainingDatasource.SelectParameters["USER_ID"].Name = abc;
            //TrainingDatasource.DataBind();
            TabPages1.Enabled = true;
           
        }


        protected void uploadAll_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            string uploadID = ((ASPxUploadControl)sender).ID;

            if (uploadID == "uploadDocument")
            {
                Session["uploadDOCUMENTS"] = e.UploadedFile.FileBytes;
            }


            e.CallbackData = e.UploadedFile.FileName;
        }

        protected async void UploadCallback_Callback(object source, CallbackEventArgs e)
        {
            await InsertDocumentAsync();
            await InsertDocumentLogsAsync();
        }


        private async Task InsertDocumentAsync()
        {
            string filename = hffile["documentname"].ToString();
            string userID = cboUserCTR.Value.ToString();
            string documentType = DocumentUploadcmb.Value.ToString();
            string fullname = cboUserCTR.Text;


            var model = new JAFModel()
            {
                USER_ID = userID,
                FULLNAME = fullname,
                DATE_CREATED = DateTime.Now,
                UP_BY = USER_ID,
                UP_DATE = DateTime.Now,
                DOCUMENT_NAME = filename,
                DOCUMENT_TYPE = documentType,
                FILE_BLOB = (byte[])Session["uploadDOCUMENTS"]

            };

            using (IDbConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                await connection.ExecuteAsync("INSERT INTO CTR_EMP_DOCS (USER_ID, FULLNAME, DOCUMENT_TYPE, FILE_BLOB, DOCUMENT_NAME, DATE_CREATED, UP_BY, UP_DATE, ISDELETED) VALUES (:USER_ID, :FULLNAME, :DOCUMENT_TYPE, :FILE_BLOB, :DOCUMENT_NAME, :DATE_CREATED, :UP_BY, :UP_DATE, 0)", model);
            }

        }

        private async Task InsertDocumentLogsAsync()
        {
            string filename = hffile["documentname"].ToString();
            string userID = cboUserCTR.Value.ToString();
            string documentType = DocumentUploadcmb.Value.ToString();
            string fullname = cboUserCTR.Text;


            var model = new JAFModel()
            {
                USER_ID = userID,
                FULLNAME = fullname,
                DATE_CREATED = DateTime.Now,
                UP_BY = USER_ID,
                UP_DATE = DateTime.Now,
                DOCUMENT_NAME = filename,
                DOCUMENT_TYPE = documentType,
                FILE_BLOB = (byte[])Session["uploadDOCUMENTS"]

            };

            using (IDbConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                await connection.ExecuteAsync("INSERT INTO CTR_EMP_DOCS_LOGS (USER_ID, FULLNAME, DOCUMENT_TYPE, FILE_BLOB, DOCUMENT_NAME, DATE_CREATED, UP_BY, UP_DATE, ISDELETED) VALUES (:USER_ID, :FULLNAME, :DOCUMENT_TYPE, :FILE_BLOB, :DOCUMENT_NAME, :DATE_CREATED, :UP_BY, :UP_DATE , 1)", model);
            }

        }

        protected async void gridAddDoc_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            var docID = e.Keys[0].ToString();
            var docUpdate = e.NewValues["DOCUMENT_TYPE"].ToString();
            await UpdateDocumentAsync(docID,docUpdate);
            gridAddDoc.DataBind();
            e.Cancel = true;
            gridAddDoc.CancelEdit();
        }

        public async Task UpdateDocumentAsync(string docID, string docUpdate)
        {
            
                using (IDbConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
                {
                    await connection.ExecuteAsync("UPDATE CTR_UPLOADDOCUMENT_TYPE SET DOCUMENT_TYPE = :DOCUMENT_TYPE WHERE ID = :ID", new { DOCUMENT_TYPE = docUpdate, ID = docID});
                }
           
        }

        protected void ctrtrainingdocgrdview2_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var tempStepId = (sender as ASPxGridView).GetMasterRowKeyValue();

            TrainingAttachmentDatasource.SelectParameters["TRAINING_ID"].DefaultValue = tempStepId.ToString();
           
        }
        
        protected async void grdvwDocuments_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO CTR_EMP_DOCS_LOGS (ID, USER_ID, FULLNAME, DOCUMENT_TYPE, FILE_BLOB, DOCUMENT_NAME, DATE_CREATED, UP_BY, UP_DATE, ISDELETED) VALUES (:ID, :USER_ID, :FULLNAME, :DOCUMENT_TYPE, :FILE_BLOB, :DOCUMENT_NAME, :DATE_CREATED, :UP_BY, :UP_DATE, :ISDELETED)");
                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":ID", OracleDbType.Varchar2).Value = e.Values["ID"];
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = e.Values["USER_ID"];
                    cmd.Parameters.Add(":FULLNAME", OracleDbType.Varchar2).Value = e.Values["FULLNAME"];
                    cmd.Parameters.Add(":DOCUMENT_TYPE", OracleDbType.Varchar2).Value = e.Values["DOCUMENT_TYPE1"];
                    cmd.Parameters.Add(":FILE_BLOB", OracleDbType.Blob).Value = e.Values["FILE_BLOB"];
                    cmd.Parameters.Add(":DOCUMENT_NAME", OracleDbType.Varchar2).Value = e.Values["DOCUMENT_NAME"];
                    cmd.Parameters.Add(":DATE_CREATED", OracleDbType.Date).Value = e.Values["DATE_CREATED"];
                    cmd.Parameters.Add(":UP_BY", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":UP_DATE", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":ISDELETED", OracleDbType.Varchar2).Value = 2;
                    cmd.ExecuteNonQuery();
                }
            }
        }

    }


    internal class JAFModel
    {
        public string ID { get; set; }
        public string USER_ID { get; set; }
        public string FULLNAME { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public string UP_BY { get; set; }
        public DateTime UP_DATE { get; set; }
        public string DOCUMENT_NAME { get; set; }
        public string DOCUMENT_TYPE { get; set; }
        public byte[] FILE_BLOB { get; set; }
    }
}
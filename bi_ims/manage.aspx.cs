using Dapper;
using Dapper.Oracle;
using DevExpress.Web;
using iTextSharp.text.pdf;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Drawing;
using System.Globalization;
using System.IO;
using System.Threading.Tasks;
using System.Web.Script.Services;
using System.Web.Services;

namespace BIIS_PORTAL.bi_ims
{
    public partial class manage : System.Web.UI.Page
    {
        byte[] CombineByteArrays(byte[] first, byte[] second)
        {
            var files = new List<byte[]> { first, second };
            using (var ms = new MemoryStream())
            {
                using (var doc = new iTextSharp.text.Document())
                {
                    using (var copy = new PdfSmartCopy(doc, ms))
                    {
                        doc.Open();
                        foreach (var file in files)
                        {
                            using (var reader = new PdfReader(file))
                            {
                                PdfReader.unethicalreading = true;
                                copy.AddDocument(reader);
                            }
                        }
                    }
                }
                return ms.ToArray();
            }
        }

        void AddError(Dictionary<GridViewColumn, string> errors, GridViewColumn column, string errorText)
        {
            if (errors.ContainsKey(column)) return;
            errors[column] = errorText;
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static bool IsReferenceNoExist(string referenceNo)
        {
            var isRefenceNoExist = Repository.IsReferenceNoExistAsync(referenceNo, IsDeleted.No).Result;
            return isRefenceNoExist;
        }

        [WebMethod]
        [ScriptMethod(ResponseFormat = ResponseFormat.Json)]
        public static bool IsTitleExist(string title)
        {
            var isTitleExist = Repository.IsTitleExistAsync(title, IsDeleted.No).Result;
            return isTitleExist;
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            //Session["FULLNAME"] = "AGURO, KEEN DAVID L.";
            //Session["USER_ID"] = Guid.NewGuid().ToString("N").ToUpper();
            gvManageIssuance.DataSource = await Repository.GetIssuancesAsync(IsDeleted.No);
            gvManageIssuance.DataBind();
        }

        protected void gvManageIssuance_CancelRowEditing(object sender, DevExpress.Web.Data.ASPxStartRowEditingEventArgs e)
        {
            Session.Remove("PDF_FILES_EDIT");
            Session.Remove("PDF_FILES_EDIT_TYPE");
        }

        protected async void gvManageIssuance_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            try
            {
                if (Session["PDF_FILES_EDIT"] == null && Session["PDF_FILES_EDIT_TYPE"] == null)
                {
                    Session["PDF_FILES_EDIT"] = await Repository.LoadPdfAsync(e.NewValues["Id"].ToString(), IsDeleted.No);
                    Session["PDF_FILES_EDIT_TYPE"] = e.NewValues["AttachmentFileType"].ToString();
                }


                var model = new Issuance
                {
                    Id = e.NewValues["Id"].ToString(),
                    ReferenceNo = e.NewValues["ReferenceNo"].ToString(),
                    Title = e.NewValues["Title"].ToString(),
                    DocumentType = e.NewValues["DocumentType"].ToString(),
                    DateEffectivity = Convert.ToDateTime(e.NewValues["DateEffectivity"], CultureInfo.InvariantCulture),
                    AttachmentFile = (byte[])Session["PDF_FILES_EDIT"],
                    AttachmentFileName = e.NewValues["Title"].ToString() + Session["PDF_FILES_EDIT_TYPE"].ToString(),
                    AttachmentFileType = e.NewValues["AttachmentFileType"].ToString(),
                    Status = e.NewValues["Status"].ToString(),
                    IsDeleted = IsDeleted.No,
                    LockFieldVersion = Convert.ToInt32(e.NewValues["LockFieldVersion"])
                };
                var modifyRecordLog = new ModifyRecordLog()
                {
                    IssuanceId = e.NewValues["Id"].ToString(),
                    UserId = Session["USER_ID"].ToString(),
                    FullName = Session["FULLNAME"].ToString(),
                    Action = "UPDATE:",
                    OldValues = "OLD VALUES:",
                    NewValues = "NEW VALUES:"
                };
                if (await Repository.UpdateIssuanceAsync(model) > 0)
                {
                    foreach (var newValueKeys in e.NewValues.Keys)
                    {
                        if (e.OldValues[newValueKeys].ToString() != e.NewValues[newValueKeys].ToString())
                        {
                            modifyRecordLog.Action += $" {newValueKeys}";
                            modifyRecordLog.OldValues += $" {e.OldValues[newValueKeys].ToString()}";
                            modifyRecordLog.NewValues += $" {e.NewValues[newValueKeys].ToString()}";
                        }
                    }
                    await Repository.InsertModifyRecordLogAsync(modifyRecordLog);
                    gvManageIssuance.JSProperties["cpGridViewManageIssuanceResultMessage"] = "Record successfully updated!";
                }
                else
                {
                    gvManageIssuance.JSProperties["cpGridViewManageIssuanceResultMessage"] = "Your request could not be completed. Please refresh the page!";
                }

                e.Cancel = true;
                gvManageIssuance.CancelEdit();
            }
            catch (Exception)
            {
                gvManageIssuance.JSProperties["cpGridViewManageIssuanceResultMessage"] = "Your request could not be completed. Please try again later!";
            }
        }

        protected async void gvManageIssuance_RowValidating(object sender, DevExpress.Web.Data.ASPxDataValidationEventArgs e)
        {
            if (e.OldValues["ReferenceNo"].ToString() != e.NewValues["ReferenceNo"].ToString())
            {
                var isReferenceNoExist = await Repository.IsReferenceNoExistAsync(e.NewValues["ReferenceNo"].ToString(), IsDeleted.No);
                if (isReferenceNoExist)
                    AddError(e.Errors, gvManageIssuance.Columns["ReferenceNo"], "Reference No. must be unique.");
            }
            if (e.OldValues["Title"].ToString() != e.NewValues["Title"].ToString())
            {
                var isTitleExist = await Repository.IsTitleExistAsync(e.NewValues["Title"].ToString(), IsDeleted.No);
                if (isTitleExist)
                    AddError(e.Errors, gvManageIssuance.Columns["Title"], "Title must be unique.");
            }
        }

        protected void gvManageIssuance_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "Status")
                if (e.CellValue.ToString() == "INACTIVE")
                    e.Cell.ForeColor = Color.Red;
        }

        protected void ucEditAttachmentFile_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (Session["PDF_FILES_EDIT"] == null)
                Session["PDF_FILES_EDIT"] = e.UploadedFile.FileBytes;
            else
                Session["PDF_FILES_EDIT"] = CombineByteArrays((byte[])Session["PDF_FILES_EDIT"], e.UploadedFile.FileBytes);

            Session["PDF_FILES_EDIT_TYPE"] = Path.GetExtension(e.UploadedFile.FileName);
            e.CallbackData = e.UploadedFile.FileName;
        }

        protected async void cpAddRecord_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                switch (e.Parameter)
                {
                    case "Clear":
                        Session.Remove("PDF_FILES_INSERT");
                        Session.Remove("PDF_FILES_INSERT_TYPE");
                        cpAddRecord.JSProperties["cpAddRecordDisplayLabelMessage"] = false;
                        break;
                    case "Submit":
                        var issuanceId = Guid.NewGuid().ToString("N");
                        var model = new Issuance
                        {
                            Id = issuanceId,
                            ReferenceNo = txtReferenceNo.Text,
                            Title = txtTitle.Text,
                            DocumentType = cmbDocumentType.Value.ToString(),
                            DateEffectivity = dtpDateEffectivity.Date,
                            AttachmentFile = (byte[])Session["PDF_FILES_INSERT"],
                            AttachmentFileName = txtTitle.Text + Session["PDF_FILES_INSERT_TYPE"].ToString(),
                            AttachmentFileType = Session["PDF_FILES_INSERT_TYPE"].ToString(),
                            Status = cmbStatus.Value.ToString(),
                            CreatedBy = Session["FULLNAME"].ToString(),
                            UserId = Session["USER_ID"].ToString()
                        };

                        var modifyRecordLog = new ModifyRecordLog
                        {
                            IssuanceId = issuanceId,
                            UserId = Session["USER_ID"].ToString(),
                            FullName = Session["FULLNAME"].ToString(),
                            Action = "INSERT"
                        };
                        await Repository.InsertIssuanceAsync(model);
                        await Repository.InsertModifyRecordLogAsync(modifyRecordLog);
                        Session.Remove("PDF_FILES_INSERT");
                        Session.Remove("PDF_FILES_INSERT_TYPE");
                        lblMessage.CssClass = "green-text";
                        lblMessage.Visible = true;
                        lblMessage.Text = "Successfully saved!";
                        cpAddRecord.JSProperties["cpAddRecordDisplayLabelMessage"] = true;
                        break;
                }
            }
            catch (Exception exception)
            {
                lblMessage.CssClass = "red-text";
                lblMessage.Visible = true;
                lblMessage.Text = "Your request could not be completed. Please try again later!";
                cpAddRecord.JSProperties["cpAddRecordDisplayLabelMessage"] = true;
            }
        }

        protected void ucAddFile_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (Session["PDF_FILES_INSERT"] == null)
                Session["PDF_FILES_INSERT"] = e.UploadedFile.FileBytes;
            else
                Session["PDF_FILES_INSERT"] = CombineByteArrays((byte[])Session["PDF_FILES_INSERT"], e.UploadedFile.FileBytes);

            Session["PDF_FILES_INSERT_TYPE"] = Path.GetExtension(e.UploadedFile.FileName);
            e.CallbackData = e.UploadedFile.FileName;
        }
    }
    public class ConnectionString
    {
        public static string GetConnectionString(string connectionName = "BI_IMS")
        {
            return ConfigurationManager.ConnectionStrings[connectionName].ConnectionString;
        }
    }

    public class Repository
    {
        public static async Task<IEnumerable<Issuance>> GetIssuancesAsync(IsDeleted isDeleted)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "SELECT ID Id, REFERENCE_NO ReferenceNo, TITLE Title, DOCUMENT_TYPE DocumentType, DATE_EFFECTIVITY DateEffectivity, ATTACHMENT_FILE_NAME AttachmentFileName, ATTACHMENT_FILE_TYPE AttachmentFileType, STATUS Status, CREATED_BY CreatedBy, USER_ID UserId, DATE_CREATED DateCreated, LOCKFIELD_VER LockFieldVersion FROM ISSUANCES WHERE IS_DELETED = :P_IS_DELETED";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_IS_DELETED", isDeleted, OracleMappingType.Byte);
                return await connection.QueryAsync<Issuance>(query, parameters);
            }
        }

        public static async Task<IEnumerable<Issuance>> GetIssuancesByStatusAsync(string status, IsDeleted isDeleted)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "SELECT ID Id, REFERENCE_NO ReferenceNo, TITLE Title, DOCUMENT_TYPE DocumentType, DATE_EFFECTIVITY DateEffectivity, ATTACHMENT_FILE_NAME AttachmentFileName, ATTACHMENT_FILE_TYPE AttachmentFileType, STATUS Status, CREATED_BY CreatedBy, USER_ID UserId, DATE_CREATED DateCreated FROM ISSUANCES WHERE STATUS = UPPER(:P_STATUS) AND IS_DELETED = :P_IS_DELETED";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_STATUS", status, OracleMappingType.Varchar2);
                parameters.Add("P_IS_DELETED", isDeleted, OracleMappingType.Byte);
                return await connection.QueryAsync<Issuance>(query, parameters);
            }
        }

        public static async Task<int> InsertIssuanceAsync(Issuance issuance)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "INSERT INTO ISSUANCES (ID, REFERENCE_NO, TITLE, DOCUMENT_TYPE, DATE_EFFECTIVITY, ATTACHMENT_FILE, ATTACHMENT_FILE_NAME, ATTACHMENT_FILE_TYPE, STATUS, CREATED_BY, USER_ID) VALUES (:P_ID, :P_REFERENCE_NO, UPPER(:P_TITLE), :P_DOCUMENT_TYPE, :P_DATE_EFFECTIVITY, :P_ATTACHMENT_FILE, :P_ATTACHMENT_FILE_NAME, :P_ATTACHMENT_FILE_TYPE, :P_STATUS, :P_CREATED_BY, :P_USER_ID)";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_ID", issuance.Id, OracleMappingType.Varchar2);
                parameters.Add("P_REFERENCE_NO", issuance.ReferenceNo, OracleMappingType.Varchar2);
                parameters.Add("P_TITLE", issuance.Title, OracleMappingType.Varchar2);
                parameters.Add("P_DOCUMENT_TYPE", issuance.DocumentType, OracleMappingType.Varchar2);
                parameters.Add("P_DATE_EFFECTIVITY", issuance.DateEffectivity, OracleMappingType.Date);
                parameters.Add("P_ATTACHMENT_FILE", issuance.AttachmentFile, OracleMappingType.Blob);
                parameters.Add("P_ATTACHMENT_FILE_NAME", issuance.AttachmentFileName, OracleMappingType.Varchar2);
                parameters.Add("P_ATTACHMENT_FILE_TYPE", issuance.AttachmentFileType, OracleMappingType.Varchar2);
                parameters.Add("P_STATUS", issuance.Status, OracleMappingType.Varchar2);
                parameters.Add("P_CREATED_BY", issuance.CreatedBy, OracleMappingType.Varchar2);
                parameters.Add("P_USER_ID", issuance.UserId, OracleMappingType.Varchar2);
                return await connection.ExecuteAsync(query, parameters);
            }
        }

        public static async Task<byte[]> LoadPdfAsync(string id, IsDeleted isDeleted)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "SELECT ATTACHMENT_FILE FROM ISSUANCES WHERE ID = :P_ID AND IS_DELETED = :P_IS_DELETED";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_ID", id, OracleMappingType.Varchar2);
                parameters.Add("P_IS_DELETED", isDeleted, OracleMappingType.Byte);
                return await connection.ExecuteScalarAsync<byte[]>(query, parameters);
            }
        }

        public static async Task<bool> IsReferenceNoExistAsync(string referenceNo, IsDeleted isDeleted)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "SELECT COUNT(1) FROM ISSUANCES WHERE REFERENCE_NO = :P_REFERENCE AND IS_DELETED = :P_IS_DELETED";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_REFERENCE", referenceNo, OracleMappingType.Varchar2);
                parameters.Add("P_IS_DELETED", isDeleted, OracleMappingType.Byte);
                return await connection.ExecuteScalarAsync<bool>(query, parameters);
            }
        }

        public static async Task<bool> IsTitleExistAsync(string title, IsDeleted isDeleted)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "SELECT COUNT(1) FROM ISSUANCES WHERE TITLE = :P_TITLE AND IS_DELETED = :P_IS_DELETED";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_TITLE", title, OracleMappingType.Varchar2);
                parameters.Add("P_IS_DELETED", isDeleted, OracleMappingType.Byte);
                return await connection.ExecuteScalarAsync<bool>(query, parameters);
            }
        }

        public static async Task<Issuance> GetIssuanceAsync(string id, IsDeleted isDeleted)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "SELECT ID Id, REFERENCE_NO ReferenceNo, TITLE Title, DOCUMENT_TYPE DocumentType, DATE_EFFECTIVITY DateEffectivity, ATTACHMENT_FILE AttachmentFile, ATTACHMENT_FILE_NAME AttachmentFileName, ATTACHMENT_FILE_TYPE AttachmentFileType, STATUS Status, CREATED_BY CreatedBy, USER_ID UserId, DATE_CREATED DateCreated FROM ISSUANCES WHERE ID = :P_ID AND IS_DELETED = :P_IS_DELETED";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_ID", id, OracleMappingType.Varchar2);
                parameters.Add("P_IS_DELETED", isDeleted, OracleMappingType.Byte);
                return await connection.QuerySingleOrDefaultAsync<Issuance>(query, parameters);
            }
        }

        public static async Task<int> UpdateIssuanceAsync(Issuance issuance)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "UPDATE ISSUANCES SET REFERENCE_NO = :P_REFERENCE_NO, TITLE = :P_TITLE, DOCUMENT_TYPE = :P_DOCUMENT_TYPE, DATE_EFFECTIVITY = :P_DATE_EFFECTIVITY, ATTACHMENT_FILE = :P_ATTACHMENT_FILE, ATTACHMENT_FILE_NAME = :P_ATTACHMENT_FILE_NAME, ATTACHMENT_FILE_TYPE = :P_ATTACHMENT_FILE_TYPE, STATUS = :P_STATUS, LOCKFIELD_VER = LOCKFIELD_VER + 1 WHERE ID = :P_ID AND IS_DELETED = :P_IS_DELETED AND LOCKFIELD_VER = :P_LOCKFIELD_VER";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_REFERENCE_NO", issuance.ReferenceNo, OracleMappingType.Varchar2);
                parameters.Add("P_TITLE", issuance.Title, OracleMappingType.Varchar2);
                parameters.Add("P_DOCUMENT_TYPE", issuance.DocumentType, OracleMappingType.Varchar2);
                parameters.Add("P_DATE_EFFECTIVITY", issuance.DateEffectivity, OracleMappingType.Date);
                parameters.Add("P_ATTACHMENT_FILE", issuance.AttachmentFile, OracleMappingType.Blob);
                parameters.Add("P_ATTACHMENT_FILE_NAME", issuance.AttachmentFileName, OracleMappingType.Varchar2);
                parameters.Add("P_ATTACHMENT_FILE_TYPE", issuance.AttachmentFileType, OracleMappingType.Varchar2);
                parameters.Add("P_STATUS", issuance.Status, OracleMappingType.Varchar2);
                parameters.Add("P_ID", issuance.Id, OracleMappingType.Varchar2);
                parameters.Add("P_IS_DELETED", issuance.IsDeleted, OracleMappingType.Byte);
                parameters.Add("P_LOCKFIELD_VER", issuance.LockFieldVersion, OracleMappingType.Int32);
                return await connection.ExecuteAsync(query, parameters);
            }
        }

        public static async Task<int> InsertModifyRecordLogAsync(ModifyRecordLog modifyRecordLog)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "INSERT INTO MODIFY_RECORD_LOGS (ISSUANCE_ID, USER_ID, FULLNAME, ACTION, OLD_VALUES, NEW_VALUES) VALUES (:P_ISSUANCE_ID, :P_USER_ID, :P_FULLNAME, :P_ACTION, :P_OLD_VALUES, :P_NEW_VALUES)";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_ISSUANCE_ID", modifyRecordLog.IssuanceId, OracleMappingType.Varchar2);
                parameters.Add("P_USER_ID", modifyRecordLog.UserId, OracleMappingType.Varchar2);
                parameters.Add("P_FULLNAME", modifyRecordLog.FullName, OracleMappingType.Varchar2);
                parameters.Add("P_ACTION", modifyRecordLog.Action, OracleMappingType.Varchar2);
                parameters.Add("P_OLD_VALUES", modifyRecordLog.OldValues, OracleMappingType.Varchar2);
                parameters.Add("P_NEW_VALUES", modifyRecordLog.NewValues, OracleMappingType.Varchar2);
                return await connection.ExecuteAsync(query, parameters);
            }
        }

        public static async Task<int> InsertViewRecordLogAsync(ViewRecordLog viewRecordLog)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "INSERT INTO VIEW_RECORD_LOGS (ISSUANCE_ID, USER_ID, FULLNAME, ACTION) VALUES (:P_ISSUANCE_ID, :P_USER_ID, :P_FULLNAME, :P_ACTION)";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_ISSUANCE_ID", viewRecordLog.IssuanceId, OracleMappingType.Varchar2);
                parameters.Add("P_USER_ID", viewRecordLog.UserId, OracleMappingType.Varchar2);
                parameters.Add("P_FULLNAME", viewRecordLog.FullName, OracleMappingType.Varchar2);
                parameters.Add("P_ACTION", viewRecordLog.Action, OracleMappingType.Varchar2);
                return await connection.ExecuteAsync(query, parameters);
            }
        }

        public static async Task<IEnumerable<ViewRecordLog>> GetViewRecordLogsByIssuanceAsync(string issuanceId, IsDeleted isDeleted)
        {
            using (IDbConnection connection = new OracleConnection(ConnectionString.GetConnectionString()))
            {
                string query = "SELECT ID Id, ISSUANCE_ID IssuanceId, USER_ID UserId, FULLNAME FullName, ACTION Action, DATE_CREATED DateCreated FROM VIEW_RECORD_LOGS WHERE ISSUANCE_ID = :P_ISSUANCE_ID AND IS_DELETED = :P_IS_DELETED";
                var parameters = new OracleDynamicParameters();
                parameters.Add("P_ISSUANCE_ID", issuanceId, OracleMappingType.Varchar2);
                parameters.Add("P_IS_DELETED", isDeleted, OracleMappingType.Byte);
                return await connection.QueryAsync<ViewRecordLog>(query, parameters);
            }
        }
    }

    public class ViewRecordLog
    {
        public string Id { get; set; }
        public string IssuanceId { get; set; }
        public string UserId { get; set; }
        public string FullName { get; set; }
        public string Action { get; set; }
        public DateTime DateCreated { get; set; }
        public IsDeleted IsDeleted { get; set; }
    }

    public class ModifyRecordLog
    {
        public string Id { get; set; }
        public string IssuanceId { get; set; }
        public string UserId { get; set; }
        public string FullName { get; set; }
        public string Action { get; set; }
        public string OldValues { get; set; }
        public string NewValues { get; set; }
        public DateTime DateCreated { get; set; }
        public IsDeleted IsDeleted { get; set; }
    }
    public class Issuance
    {
        public string Id { get; set; }
        public string ReferenceNo { get; set; }
        public string Title { get; set; }
        public string DocumentType { get; set; }
        public DateTime DateEffectivity { get; set; }
        public byte[] AttachmentFile { get; set; }
        public string AttachmentFileName { get; set; }
        public string AttachmentFileType { get; set; }
        public string Status { get; set; }
        public string CreatedBy { get; set; }
        public string UserId { get; set; }
        public DateTime DateCreated { get; set; }
        public IsDeleted IsDeleted { get; set; }
        public int LockFieldVersion { get; set; }
    }

    public enum IsDeleted : byte
    {
        No,
        Yes
    }
}
using BIIS_PORTAL.Index_Digitization.Control;
using BIIS_PORTAL.Index_Digitization.Helper;
using BIIS_PORTAL.Index_Digitization.IRepository;
using BI_INDEX.CL.Interface;
using BI_INDEX.CL.Repository;
using Dapper;
using Dapper.Oracle;
using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Collections;

namespace BIIS_PORTAL.Index_Digitization.Admin
{
    public partial class index_main : System.Web.UI.Page
    {
        private static ConnectionString constring;
        private static IndexCode indexCode;
        private static IControl control;
        private readonly IProfileInformation _ProfileInformation;
        private readonly IReport _Report;
        int numberToString = 0;
        string UID;
        static string PROFILEID;
        static string USERID = null;
        static string FULLNAME = null;
        int certImageCount = 0;
        IList<byte[]> UploadedFileByte;
        IList<string> UploadedFileExtension;
        static List<IndexFileReturnValue> UploadingFileList = new List<IndexFileReturnValue>();
        private static Boolean isFileUploaded = false;
        public index_main()
        {
            constring = new ConnectionString();
            indexCode = new IndexCode();
            control = new IControl();
            _ProfileInformation = new ProfileInformation();
            UploadedFileByte = new List<byte[]>();
            UploadedFileExtension = new List<string>();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            MainGrid.DataSource = await _ProfileInformation.GetIndexInformation();
            MainGrid.DataBind();

            if (Session["USER_ID"] != null)
            {
                USERID = Session["USER_ID"].ToString();
                FULLNAME = Session["FULLNAME"].ToString();
            }
            else
            {
                USERID = "SYSTEM ADMIN";
                FULLNAME = "SYSTEM ADMIN";
            }

        }

        protected void FileUploader_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            isFileUploaded = true;
            //LIST
            var x = new IndexFileReturnValue()
            {
                ID = System.Guid.NewGuid().ToString(),
                PROFILEID = "",
                FILE_BINARY = e.UploadedFile.FileBytes,
                FILE_EXTENSION = Path.GetExtension(e.UploadedFile.FileName),
                BY_USERID = USERID,
                BY_FULLNAME = FULLNAME,
                BY_DATE = DateTime.Now
            };
            UploadingFileList.Add(x);
        }
        protected async void ProfileInformation_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            await indexCode.InsertInfomation(PopulateProfilevalue(), PopulateDocumentvalue());
            if (isFileUploaded)
                await InsertFileInformation(UID);


            isFileUploaded = false;
            UploadingFileList.Clear();
            ClearFields();
        }
        protected async void PersonInformation_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

            Session["PROFILEID"] = e.Parameter.ToString();
            var ProfileTask = control.GetProfileInformationPage(e.Parameter.ToString());
            var DocumentTask = control.GetDocumentInformationPage(e.Parameter.ToString());
            var result = await Task.WhenAll(ProfileTask, DocumentTask);


            Personal_Information_Page.DataSource = result[0];
            Personal_Information_Page.DataBind();
            Document_Information_Page.DataSource = result[1];
            Document_Information_Page.DataBind();
            InformationLogs.DataBind();
            FileDocumentGrid.DataBind();
            CertificateGrid.DataBind();

            PROFILEID = Session["PROFILEID"].ToString();


        }
        protected async void UpdateInformation_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            await indexCode.UpdateInformation(PopulateUpdateProfileValue(e.Parameter.ToString()), PopulatUpdateeDocumentvalue());
        }

        public async Task<int> InsertFileInformation(string UID)
        {
            foreach (var x in UploadingFileList)
                x.PROFILEID = UID;

            using (IDbConnection connection = constring.GetConnection())
                return await connection.ExecuteAsync(sql: "INSERT INTO DOCUMENT_FILE (ID , PROFILEID , FILE_BINARY , FILE_EXTENSION , BY_USERID,BY_FULLNAME,BY_DATE) VALUES (:ID , :PROFILEID , :FILE_BINARY , :FILE_EXTENSION , :BY_USERID, :BY_FULLNAME, :BY_DATE) ", UploadingFileList);
        }
        public async Task<int> UpdateFileInformation(string UID)
        {
            foreach (var x in UploadingFileList)
                x.ID = UID;

            using (IDbConnection connection = constring.GetConnection())
                return await connection.ExecuteAsync(sql: "UPDATE DOCUMENT_FILE SET FILE_BINARY = :FILE_BINARY , FILE_EXTENSION = :FILE_EXTENSION WHERE (ID = :ID)", UploadingFileList);
        }
        protected async void FIleuploadUpdate_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (isFileUploaded)
                if (!String.IsNullOrWhiteSpace(e.Parameter.ToString()))
                    await UpdateFileInformation(e.Parameter.ToString());
                else
                    await InsertFileInformation(PROFILEID);

            isFileUploaded = false;
            UploadingFileList.Clear();

        }
        protected async void FileDocumentGrid_DataBinding(object sender, EventArgs e)
        {
            FileDocumentGrid.DataSource = await control.GetFileInformation(Session["PROFILEID"].ToString());
        }

        protected async void InformationLogs_DataBinding(object sender, EventArgs e)
        {
            InformationLogs.DataSource = await control.GetProfileLogs(Session["PROFILEID"].ToString());
        }

        protected void DocumentFileUpdate_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["DocumentID"] = e.Parameter.ToString();
        }
        protected async void CertificateFileUpdate_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            //await InsertCertificateInformation(e.Parameter.ToString(), IndexOrderInformation());
        }

        protected async void CertificateGrid_DataBinding(object sender, EventArgs e)
        {
            CertificateGrid.DataSource = await control.GetCertificateInformation(Session["PROFILEID"].ToString());
        }

        protected async void CertDocumentUpdate_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            await UpdateCertficateInformation(FileCertificateInformation(e.Parameter.ToString()), IndexOrderInformation());
        }
        protected async void checkFile_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            var result = await indexCode.checkFileExist(e.Parameter.ToString());
            e.Result = result.ToString();
        }
        IndexOrderReceipt IndexOrderInformation()
        {

            var index = new IndexOrderReceipt
            {
                ORMNO = txtmisc.Text,
                ORMDATE = Convert.ToDateTime(ordatemisc.Text),
                ORENO = txtexpr.Text,
                OREDATE = Convert.ToDateTime(ordateexpr.Text)
            };
            return index;
        }

        protected async void popupCertificateUpdate_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["UploadFileByte"] = null;
            Session["UploadFileExtension"] = null;

            ASPxFormLayout5.DataSource = await control.GetFeeInformationAsync(PROFILEID);
            ASPxFormLayout5.DataBind();
        }

        protected async void NewUploadFileCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (isFileUploaded)
                if (e.Parameter.ToString() != "null")
                    await UpdateFileInformation(e.Parameter.ToString());
                else
                    await InsertFileInformation(PROFILEID);

            isFileUploaded = false;
            UploadingFileList.Clear();
        }
        protected void CertificateUploadControl_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid || UploadedFileByte.Count > 2)
                return;

            UploadedFileByte.Add(e.UploadedFile.FileBytes);
            UploadedFileExtension.Add(Path.GetExtension(e.UploadedFile.FileName));
            //LIST
            Session["UploadFileByte"] = UploadedFileByte;
            Session["UploadFileExtension"] = UploadedFileExtension;
        }
        IndexCertificateModel FileCertificateInformation(string UID)
        {
            List<byte[]> ByteList = (List<byte[]>)Session["UploadFileByte"];
            List<string> FileName = (List<string>)Session["UploadFileExtension"];
            if (ByteList == null)
                return null;

            var model = new IndexCertificateModel
            {
                PROFILEID = UID,
                FILE_BLOB1 = ByteList[0],
                FILE_BLOB2 = ByteList[1],
                FILE_EXTENSION = FileName[0],
                BY_USERID = USERID,
                BY_FULLNAME = FULLNAME
            };
            return model;
        }
        public async Task InsertCertificateInformation(IndexCertificateModel file, IndexOrderReceipt model)
        {
            if (file == null)
                return;

            using (IDbConnection connection = constring.GetConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    try
                    {
                        connection.ExecuteAsync(sql: "INSERT INTO CERTIFICATE (PROFILEID , FILE_BLOB1 , FILE_BLOB2 ,FILE_EXTENSION, BY_USERID,BY_FULLNAME) VALUES (:PROFILEID , :FILE_BLOB1 , :FILE_BLOB2 ,:FILE_EXTENSION, :BY_USERID, :BY_FULLNAME)", param: file);

                        model.PROFILE_ID = file.PROFILEID;
                        model.BY_UID = USERID;
                        model.BY_NAME = FULLNAME;
                        connection.ExecuteAsync("INSERT INTO FEE_INFO (PROFILE_ID , ORMNO , ORMDATE , ORENO , OREDATE , BY_UID , BY_NAME) VALUES (:PROFILE_ID , :ORMNO , :ORMDATE , :ORENO , :OREDATE , :BY_UID , :BY_NAME)", model);

                        await Task.Run(() => transaction.Commit());
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        throw;
                    }
                }
            }
            Session["UploadFileByte"] = null;
            Session["UploadFileExtension"] = null;
        }
        public async Task UpdateCertficateInformation(IndexCertificateModel file, IndexOrderReceipt model)
        {
            if (file == null)
                return;

            using (IDbConnection connection = constring.GetConnection())
            {
                connection.Open();
                using (var transaction = connection.BeginTransaction())
                {
                    try
                    {
                        connection.ExecuteAsync(sql: "UPDATE CERTIFICATE SET FILE_BLOB1 = :FILE_BLOB1 , FILE_BLOB2 = :FILE_BLOB2 , FILE_EXTENSION = :FILE_EXTENSION WHERE (ID = :PROFILEID)", file);

                        model.PROFILE_ID = PROFILEID;
                        connection.ExecuteAsync("UPDATE FEE_INFO SET ORMNO = :ORMNO , ORMDATE = :ORMDATE , ORENO = :ORENO , OREDATE = :OREDATE WHERE (PROFILE_ID  = :PROFILE_ID)", model);

                        await Task.Run(() => transaction.Commit());
                    }
                    catch (Exception ex)
                    {
                        transaction.Rollback();
                        throw;
                    }
                }
            }
            Session["UploadFileByte"] = null;
            Session["UploadFileExtension"] = null;
        }

        protected async void CertFIleActionCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            await InsertCertificateInformation(FileCertificateInformation(e.Parameter.ToString()), IndexOrderInformation());
        }
        #region FIELDS
        void ClearFields()
        {
            tblssrn.Text = string.Empty;
            ASPxTextBox1.Text = string.Empty;
            ASPxTextBox2.Text = string.Empty;
            ASPxTextBox3.Text = string.Empty;
            btngender.Text = string.Empty;
            ASPxComboBox1.Text = string.Empty;
            ASPxComboBox4.Text = string.Empty;
            ASPxDateEdit1.Text = string.Empty;
            ASPxTextBox6.Text = string.Empty;
            ASPxTextBox4.Text = string.Empty;
            ASPxTextBox12.Text = string.Empty;
            ASPxTextBox13.Text = string.Empty;
            ASPxTextBox5.Text = string.Empty;
            ASPxDateEdit3.Text = string.Empty;
            ASPxComboBox3.Text = string.Empty;
            ASPxTextBox7.Text = string.Empty;
            ASPxComboBox8.Text = string.Empty;
            ASPxDateEdit5.Text = string.Empty;
            ASPxTextBox8.Text = string.Empty;
        }
        IndexProfileReturnValue PopulateUpdateProfileValue(string ID)
        {
            var ProfileModel = new IndexProfileReturnValue()
            {
                ID = ID,
                FIRSTNAME = ASPxTextBox10.Text,
                MIDDLENAME = ASPxTextBox11.Text,
                LASTNAME = ASPxTextBox14.Text,
                GENDER = ASPxComboBox2.Text,
                NATIONALITY = ASPxComboBox5.Text,
                CIVIL_STATUS = ASPxComboBox6.Text,
                BIRTH_DATE = Convert.ToDateTime(ASPxDateEdit4.Text),
                PLACE_OF_BIRTH = ASPxTextBox15.Text,
                ADDRESS = ASPxTextBox16.Text,
            };
            return ProfileModel;
        }
        IndexDocumentReturnValue PopulatUpdateeDocumentvalue()
        {

            var DocumentMode = new IndexDocumentReturnValue()
            {
                SSRN = ASPxTextBox9.Text,
                ACR_NO = ASPxTextBox17.Text,
                ICR_NO = ASPxTextBox18.Text,
                IDENTIFICATION_CERTIFICATE = ASPxTextBox19.Text,
                CITIZENSHIP = ASPxComboBox10.Text,
                EXPIRY_VISA = Convert.ToDateTime(ASPxDateEdit6.Text),
                VISA_TYPE = ASPxComboBox7.Text,
                PASSPORT_NO = ASPxTextBox20.Text,
                PASSPORT_ISSUANCE = ASPxComboBox9.Text,
                PASSPORT_EXPIRY = Convert.ToDateTime(ASPxDateEdit8.Text),
                NAME_SPOUSE = ASPxTextBox21.Text
            };

            return DocumentMode;
        }
        IndexProfileReturnValue PopulateProfilevalue()
        {
            UID = System.Guid.NewGuid().ToString();

            var ProfileModel = new IndexProfileReturnValue()
            {
                ID = UID,
                FIRSTNAME = ASPxTextBox1.Text,
                MIDDLENAME = ASPxTextBox2.Text,
                LASTNAME = ASPxTextBox3.Text,
                GENDER = btngender.Text,
                NATIONALITY = ASPxComboBox1.Text,
                CIVIL_STATUS = ASPxComboBox4.Text,
                BIRTH_DATE = Convert.ToDateTime(ASPxDateEdit1.Text),
                PLACE_OF_BIRTH = ASPxTextBox6.Text,
                ADDRESS = ASPxTextBox6.Text,
                BY_USERID = USERID,
                BY_FULLNAME = FULLNAME,
            };
            return ProfileModel;
        }

        IndexDocumentReturnValue PopulateDocumentvalue()
        {

            var DocumentMode = new IndexDocumentReturnValue()
            {
                SSRN = tblssrn.Text,
                ACR_NO = ASPxTextBox12.Text,
                ICR_NO = ASPxTextBox13.Text,
                IDENTIFICATION_CERTIFICATE = ASPxTextBox5.Text,
                CITIZENSHIP = tblNature.Text,
                EXPIRY_VISA = Convert.ToDateTime(ASPxDateEdit3.Text),
                VISA_TYPE = ASPxComboBox3.Text,
                PASSPORT_NO = ASPxTextBox7.Text,
                PASSPORT_ISSUANCE = ASPxComboBox8.Text,
                PASSPORT_EXPIRY = Convert.ToDateTime(ASPxDateEdit5.Text),
                NAME_SPOUSE = ASPxTextBox8.Text,
                BY_USERID = USERID,
                BY_FULLNAME = FULLNAME,
            };

            return DocumentMode;
        }

        #endregion

    }
}
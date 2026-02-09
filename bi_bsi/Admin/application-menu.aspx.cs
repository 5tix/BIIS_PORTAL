using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Services;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class application_menu : System.Web.UI.Page
    {
        static IMenuCommand _menucommand;
        static List<FileModel> _filebyte = new List<FileModel>();
        static string FolderID;
        static string User_id;
        static string Fullname;
        static string Emp_no;
        public application_menu()
        {
            _menucommand = new MenuServices();
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            Fullname = Session["FULLNAME"] == null ? "BOLA, JULIUS JOHN C." : Convert.ToString(Session["FULLNAME"]);
            User_id = Session["USER_ID"] == null ? "SYSTEM ERROR" : Convert.ToString(Session["USER_ID"]);
            Emp_no = Session["EMP_NO"] == null ? "BOLA, JULIUS JOHN C." : Convert.ToString(Session["EMP_NO"]);
        }

        protected async void AddfolderCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            await _menucommand.AddFolderAsync(folderModel());
        }
        protected void ASPxUploadControl4_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            _filebyte.Add(new FileModel
            {
                FILE_BLOB = e.UploadedFile.FileBytes,
                FILE_NAME = e.UploadedFile.FileName,
                FILE_TYPE = Path.GetExtension(e.UploadedFile.FileName),
                UP_UID = User_id,
                UP_NAME = Fullname
            });
        }

        protected async void ASPxCallbackPanel1_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (_filebyte == null)
                return;


            var folderID = Convert.ToString(e.Parameter);
            foreach (var x in _filebyte)
            {
                x.FOLDER_ID = folderID;
                x.REMARKS = txtRemarks.Text;
            }

            await _menucommand.AddFileAsync(_filebyte);
            _filebyte.Clear();
        }
        protected async void FileListGrid_DataBinding(object sender, EventArgs e)
        {
            FileListGrid.DataSource = await _menucommand.GetFileInformation(FolderID);
        }
        protected void FileListGridCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            FolderID = Convert.ToString(e.Parameter);
            FileListGrid.DataBind();
        }

        protected void ClearListCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            _filebyte.Clear();
        }

        protected async void FileInformationCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var folderID = Convert.ToString(e.Parameter);
            var res = await _menucommand.GetFolderInformation(folderID);

            FolderNameH.Value = res.FOLDER_NAME;
            Remarks.Value = res.REMARKS;
            Created.Value = res.UP_NAME;
            Date.Value = res.UP_DATE.ToString("MMMM dd, yyyy hh:mm:ss tt");
        }

        protected async void DeleteFolderCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            var folderID = Convert.ToString(e.Parameter);
            await _menucommand.DeletFolderAsync(folderID);
        }
        FolderModel folderModel()
        {
            return new FolderModel
            {
                FOLDER_NAME = foldername.Text,
                UP_UID = User_id,
                UP_NAME = Fullname
            };
        }
    }
}
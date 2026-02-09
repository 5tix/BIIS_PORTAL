using DevExpress.Web;
using System;

namespace BIIS_PORTAL.rdufm
{
    public partial class file_manager_support : System.Web.UI.Page
    {
        MyCustomProviderOptions ProviderOptions { get; set; }
        protected void Page_Init(object sender, EventArgs e)
        {
            flmngrSupport.CustomFileSystemProvider = CreateCustomFileSystemProvider();
        }
        private FileSystemProviderBase CreateCustomFileSystemProvider()
        {
            ProviderOptions = new MyCustomProviderOptions();
            MyCustomFileSystemProvider provider = new MyCustomFileSystemProvider(flmngrSupport.Settings.RootFolder, ProviderOptions);
            return provider;
        }
        protected void flmngrSupport_FileUploading(object source, DevExpress.Web.FileManagerFileUploadEventArgs e)
        {
            ProviderOptions.AllowOverwrite = Convert.ToBoolean(HiddenField["overwrite"]);
        }

    }
    public class MyCustomFileSystemProvider : PhysicalFileSystemProvider
    {
        MyCustomProviderOptions ProviderOptions { get; set; }
        public MyCustomFileSystemProvider(string rootFolder, MyCustomProviderOptions providerOptions)
            : base(rootFolder)
        {
            ProviderOptions = providerOptions;
        }
        public override bool Exists(FileManagerFile file)
        {
            if (ProviderOptions.AllowOverwrite)
                return false;
            return base.Exists(file);
        }
        public override void UploadFile(FileManagerFolder folder, string fileName, System.IO.Stream content)
        {
            base.UploadFile(folder, fileName, content);
            ProviderOptions.AllowOverwrite = false;
        }
    }
    public class MyCustomProviderOptions
    {
        public bool AllowOverwrite { get; set; }
    }
}
using DevExpress.Pdf;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_au
{
    public partial class PdfViewerUserControl : System.Web.UI.UserControl
    {
        byte[] _pdfData;
        string _pdfFilePath;
        public PdfViewerUserControl()
        {
            _pdfData = null;
            _pdfFilePath = "";
            DocumentProcessor = new PdfDocumentProcessor();
        }

        protected PdfDocumentProcessor DocumentProcessor { get; }

        public Unit Width
        {
            get => dvPdfViewer.Width;
            set => dvPdfViewer.Width = value;
        }

        public Unit Height
        {
            get => dvPdfViewer.Height;
            set => dvPdfViewer.Height = value;
        }

        public string PdfFilePath
        {
            get => _pdfFilePath;
            set
            {
                try
                {
                    _pdfFilePath = value;
                    if (!String.IsNullOrEmpty(value))
                    {
                        DocumentProcessor.LoadDocument(Server.MapPath(value), true);
                        BindDataView();
                    }
                }
                catch (Exception ex)
                {
                    ShowError(String.Format("File Loading Failed: {0}", ex.Message));
                }
            }
        }

        public byte[] PdfData
        {
            get
            {
                return _pdfData;
            }
            set
            {
                try
                {
                    _pdfData = value;
                    if (value != null)
                    {
                        using (MemoryStream stream = new MemoryStream(value))
                        {
                            DocumentProcessor.LoadDocument(stream, true);
                            BindDataView();
                        }
                    }
                }
                catch (Exception ex)
                {
                    ShowError(String.Format("File Loading Failed: {0}", ex.Message));
                }
            }
        }

        protected void BindDataView()
        {
            if (DocumentProcessor.Document != null)
            {
                List<PdfPageItem> data = new List<PdfPageItem>();
                for (int pageNumber = 1; pageNumber <= DocumentProcessor.Document.Pages.Count; pageNumber++)
                {
                    data.Add(new PdfPageItem()
                    {
                        PageNumber = pageNumber
                    });
                }
                dvPdfViewer.DataSource = data;
                dvPdfViewer.DataBind();
            }
            lbErrorMessage.Text = String.Empty;
        }

        protected class PdfPageItem
        {
            public int PageNumber
            {
                get;
                set;
            }
        }

        protected void ShowError(string message)
        {
            dvPdfViewer.DataSource = null;
            dvPdfViewer.DataBind();
            lbErrorMessage.Text = message;
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void bimPdfPage_DataBinding(object sender, EventArgs e)
        {
            if (sender is ASPxBinaryImage image)
            {
                if (image.NamingContainer is DataViewItemTemplateContainer container)
                {
                    int pageNumber = (int)container.EvalDataItem("PageNumber");

                    using (Bitmap bitmap = DocumentProcessor.CreateBitmap(pageNumber, 900))
                    {
                        using (var stream = new MemoryStream())
                        {
                            bitmap.Save(stream, ImageFormat.Png);
                            image.ContentBytes = stream.ToArray();
                        }
                    }
                }
            }
        }
    }
}
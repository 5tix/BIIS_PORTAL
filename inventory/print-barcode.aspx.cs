using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.item_reports
{
    public partial class print_barcode : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var _barcode = new barcodeprint();
            _barcode.text_barcode.Text = Session["barcode_serialno"].ToString();
            _barcode.bryear.Text = Session["BARCODE_MODEL"].ToString();
            _barcode.CreateDocument();
            ASPxDocumentViewer1.Report = _barcode;
        }
    }
}
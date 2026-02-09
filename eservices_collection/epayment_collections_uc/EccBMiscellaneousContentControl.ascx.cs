using System;
using DevExpress.Web;

namespace BIIS_PORTAL.eservices_collection.epayment_collections_uc
{
    public partial class EccBMiscellaneousContentControl : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void gvEccBMiscCollections_OnCustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "PAYOR_NAME") return;
            var firstName = Convert.ToString((e.GetListSourceFieldValue("FIRSTNAME")));
            var middleName = Convert.ToString((e.GetListSourceFieldValue("MIDDLENAME")));
            var lastName = Convert.ToString((e.GetListSourceFieldValue("LASTNAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }

        public ASPxGridView GvEccBMiscCollections => gvEccBMiscCollections;
    }
}
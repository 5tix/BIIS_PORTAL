using System;
using DevExpress.Web;

namespace BIIS_PORTAL.eservices_collection.epayment_collections_uc
{
    public partial class VisaWaiverMiscellanousContentControl : System.Web.UI.UserControl
    {
        public ASPxGridView GvVisaWaiverMiscCollections => gvVisaWaiverMiscCollections;

        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void gvVisaWaiverMiscCollections_OnCustomUnboundColumnDatamnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "PAYOR_NAME") return;
            var firstName = Convert.ToString((e.GetListSourceFieldValue("FIRSTNAME")));
            var middleName = Convert.ToString((e.GetListSourceFieldValue("MIDDLENAME")));
            var lastName = Convert.ToString((e.GetListSourceFieldValue("LASTNAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }
    }
}
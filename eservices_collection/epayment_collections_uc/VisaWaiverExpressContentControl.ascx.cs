using System;
using DevExpress.DataAccess.Sql;
using DevExpress.Web;

namespace BIIS_PORTAL.eservices_collection.epayment_collections_uc
{
    public partial class VisaWaiverExpressContentControl : System.Web.UI.UserControl
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void gvVisaWaiverExpressCollections_OnCustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "PAYOR_NAME") return;
            var firstName = Convert.ToString((e.GetListSourceFieldValue("FIRSTNAME")));
            var middleName = Convert.ToString((e.GetListSourceFieldValue("MIDDLENAME")));
            var lastName = Convert.ToString((e.GetListSourceFieldValue("LASTNAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }

        public ASPxGridView GvVisaWaiverExpressCollections => gvVisaWaiverExpressCollections;
    }
}
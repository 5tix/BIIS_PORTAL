using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.eservices.maintenance
{
    public partial class requirements : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ASPxGridView1_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            try
            {
                //e.NewValues["IS_DELETED"] = "0";
                e.NewValues["DATE_CREATED"] = DateTime.Now;
            }
            catch
            {

            }
        }

        protected void ASPxGridView1_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

        }

        protected void ASPxGridView1_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "IS_DELETED")
            {
                if (e.GetValue("IS_DELETED").ToString() == "1")
                {
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ff0000");
                }
                else if (e.GetValue("IS_DELETED").ToString() == "0")
                {
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#004e00");
                }
            }
        }
    }
}
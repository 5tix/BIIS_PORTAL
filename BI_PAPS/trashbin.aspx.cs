using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.BI_PAPS
{
    public partial class trashbin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ColoredStatus_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                try
                {
                    if (Convert.ToString(e.GetValue("STATUS").ToString()) == "CANCELLED")
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#D3D3D3");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#000000");
                    }
                }

                catch (Exception ee)
                {

                }
            }
        }
    }
}
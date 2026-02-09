using DevExpress.Data.Filtering;
using DevExpress.Export;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.BI_OA
{
    public partial class oa : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DateTime datetoday = DateTime.Today;
            if (!IsPostBack)
            {
                //gvmainindividual.FilterExpression = "[APPOINTMENT_DATE] >= #" + datetoday.Date + "# AND [APPOINTMENT_DATE] < #" + datetoday.AddDays(1) + "#";
                var tablecolumn = gvmainindividual.Columns["APPOINTMENT_DATE"] as GridViewDataColumn;
                var datefilter = new OperandProperty(tablecolumn.FieldName);
                var query = datefilter >= datetoday.Date & datefilter < datetoday.AddDays(1);

                gvmainindividual.FilterExpression = query.ToString();
                gvmaingroup.FilterExpression = query.ToString();
            }
            gvmainindividual.DataBind();
            gvmaingroup.DataBind();
            
        }
    }
}
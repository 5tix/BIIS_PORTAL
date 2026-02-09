using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv3
{
    public partial class service_records : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (cmboffloc.Value != null)
            {
                sqlmain.SelectParameters["UNIT_ID"].DefaultValue = cmboffloc.Value.ToString();
                sqlmain.SelectParameters["DATE1"].DefaultValue = destart.Date.ToString();
                sqlmain.SelectParameters["DATE2"].DefaultValue = deend.Date.ToString();
                gvmain.DataBind();

                sqlsub1.SelectParameters["UNIT_ID"].DefaultValue = cmboffloc.Value.ToString();
                sqlsub1.SelectParameters["DATE1"].DefaultValue = destart.Date.ToString();
                sqlsub1.SelectParameters["DATE2"].DefaultValue = deend.Date.ToString();
                gvsub1.DataBind();

                sqlsub2.SelectParameters["UNIT_ID"].DefaultValue = cmboffloc.Value.ToString();
                sqlsub2.SelectParameters["DATE1"].DefaultValue = destart.Date.ToString();
                sqlsub2.SelectParameters["DATE2"].DefaultValue = deend.Date.ToString();
                gvsub2.DataBind();
            }
        }

        protected void cbpopenwindow_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            Session["MSRSV3DATE1"] = destart.Date;
            Session["MSRSV3DATE2"] = deend.Date;
        }
    }
}
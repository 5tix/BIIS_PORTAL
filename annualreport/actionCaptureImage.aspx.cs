using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class actionCaptureImage : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (cmboffloc.Text != "")
            {
                sqlmainlist.SelectParameters["OFFLOC_ID"].DefaultValue = cmboffloc.Value.ToString();
                sqlmainlist.SelectParameters["DATE1"].DefaultValue = destart.Date.ToString();
                sqlmainlist.SelectParameters["DATE2"].DefaultValue = destart.Date.ToString();
                gvmain.DataBind();
            }
        }

        protected void gvmain_CustomColumnDisplayText(object sender, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (gvmain.VisibleRowCount > 0)
            {
                if (e.Column.FieldName == "STATUS")
                {
                    if (e.Value.ToString() == "3")//for evaluation
                    {
                        e.DisplayText = "FOR EVALUATION";
                    }
                    else if (e.Value.ToString() == "5")//for payment
                    {
                        e.DisplayText = "FOR PAYMENT";
                    }
                    else if (e.Value.ToString() == "9")//released
                    {
                        e.DisplayText = "RELEASED";
                    }
                }
            }
        }
    }
}
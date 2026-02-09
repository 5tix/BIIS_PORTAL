using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class cash_report_xor : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_LOC_CODE"] == null)
            {
                if (Session["USER_LOC_CODE"] == null)
                {
                    lblofficename.Text = "No Office Location.";
                }
            }
            else
            {
                lblofficename.Text = Session["USER_LOC_NAME"].ToString();
                if (destartdate.Date.ToString() == "")
                {
                    destartdate.Date = DateTime.Now;
                }
                else
                {
                    sqlmainlist.SelectParameters["OR_DATE"].DefaultValue = destartdate.Date.ToString();
                    gvmainlist.DataBind();
                }
            }
        }

        protected void cbpshowprint_Callback(object sender, CallbackEventArgsBase e)
        {
            hfappdata["date"] = destartdate.Text;
        }
    }
}
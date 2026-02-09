using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class cash_report_ra : System.Web.UI.Page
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
                if (destartdate.Date.ToString() == "")
                {
                    destartdate.Date = DateTime.Now;
                }
                lblofficename.Text = Session["USER_LOC_NAME"].ToString();
                sqlmainlist.SelectParameters["OFFLOC_ID"].DefaultValue = Session["USER_LOC_CODE"].ToString();
                sqlmainlist.SelectParameters["OR_DATE"].DefaultValue = destartdate.Date.ToString();
                gvmainlist.DataBind();
            }
        }
        protected void gvmainlist_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["MD_APPID"] = (sender as ASPxGridView).GetMasterRowKeyValue();
        }
    }
}
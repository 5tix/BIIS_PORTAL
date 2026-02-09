using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class annualReporteeList : System.Web.UI.Page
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
                    deenddate.Date = DateTime.Now;
                }
                string datetimeselect1 = Request.QueryString["a"];
                string datetimeselect2 = Request.QueryString["b"];
                lblofficename.Text = Session["USER_LOC_NAME"].ToString();
                sqlmainlist.SelectParameters["OFFLOC_ID"].DefaultValue = Session["USER_LOC_CODE"].ToString();
                sqlmainlist.SelectParameters["DATE1"].DefaultValue = destartdate.Date.ToString();
                sqlmainlist.SelectParameters["DATE2"].DefaultValue = deenddate.Date.ToString();
                gvmainlist.DataBind();
            }

        }

        protected void cbdatefilter_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
        }

        protected void cbpshowprint_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            hfappdata["date1"] = destartdate.Text;
            hfappdata["date2"] = deenddate.Text;
        }
    }
}
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class cash_report : System.Web.UI.Page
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

                if (cmbcashierlist.Value != null)
                {
                    lblofficename.Text = Session["USER_LOC_NAME"].ToString();
                    sqlmainlist.SelectParameters["OFFLOC_ID"].DefaultValue = Session["USER_LOC_CODE"].ToString();
                    sqlmainlist.SelectParameters["OR_BY"].DefaultValue = cmbcashierlist.Value.ToString();
                    sqlmainlist.SelectParameters["DATE1"].DefaultValue = destartdate.Date.ToString();

                    sqlcashierlist.SelectParameters["OFFLOC_ID"].DefaultValue = Session["USER_LOC_CODE"].ToString();
                    gvmainlist.DataBind();
                }
                else
                {
                    lblofficename.Text = Session["USER_LOC_NAME"].ToString();
                    sqlmainlist.SelectParameters["OFFLOC_ID"].DefaultValue = Session["USER_LOC_CODE"].ToString();
                    sqlmainlist.SelectParameters["OR_BY"].DefaultValue = "";
                    sqlmainlist.SelectParameters["DATE1"].DefaultValue = destartdate.Date.ToString();

                    sqlcashierlist.SelectParameters["OFFLOC_ID"].DefaultValue = Session["USER_LOC_CODE"].ToString();
                    gvmainlist.DataBind();
                }
            }
        }

        protected void cbpshowprint_Callback(object sender, CallbackEventArgsBase e)
        {
            ASPxSummaryItem summaryItem1 = gvmainlist.TotalSummary.First(i => i.Tag == "OTHERS");
            ASPxSummaryItem summaryItem2 = gvmainlist.TotalSummary.First(i => i.Tag == "FINES");
            ASPxSummaryItem summaryItem3 = gvmainlist.TotalSummary.First(i => i.Tag == "LRF");
            ASPxSummaryItem summaryItem4 = gvmainlist.TotalSummary.First(i => i.Tag == "TOTAL");

            hfappdata["cashierid"] = cmbcashierlist.Value.ToString();
            hfappdata["cashiername"] = cmbcashierlist.Text;
            hfappdata["date"] = destartdate.Text;

            hfappdata["sm1"] = gvmainlist.GetTotalSummaryValue(summaryItem1).ToString();
            hfappdata["sm2"] = gvmainlist.GetTotalSummaryValue(summaryItem2).ToString();
            hfappdata["sm3"] = gvmainlist.GetTotalSummaryValue(summaryItem3).ToString();
            hfappdata["sm4"] = gvmainlist.GetTotalSummaryValue(summaryItem4).ToString();
        }
    }
}
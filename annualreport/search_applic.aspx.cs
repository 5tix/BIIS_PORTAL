using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class search_applic : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_LOC_CODE"] == null || Session["USER_ARIS_TELLER_CODE"] == null)
            {

                if (Session["USER_LOC_CODE"] == null)
                {
                    lblofficename.Text = "No Office Location.";
                }
                if (Session["USER_ARIS_TELLER_CODE"] == null)
                {
                    lbltellercode.Text = "No Teller Code.";
                }
            }
            else
            {
                string test = Session["FULLNAME"].ToString();

                lblofficename.Text = Session["USER_LOC_NAME"].ToString();
                lbltellercode.Text = "TELLER CODE: " + Session["USER_ARIS_TELLER_CODE"].ToString();
                sqlmainlist.SelectParameters["OFFLOC_ID"].DefaultValue = Session["USER_LOC_CODE"].ToString();
            }
        }

        protected void cbgetvalues_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            string a = null;
            if(hfvalues["j"] != null)
            {
                a = hfvalues["j"].ToString();
            }else
            {
                a = "";
            }

            string[] values = new string[] {
                hfvalues["c"].ToString(),
                hfvalues["d"].ToString(),
                hfvalues["e"].ToString(),
                hfvalues["f"].ToString(),
                hfvalues["g"].ToString(),
                hfvalues["h"].ToString(),
                hfvalues["i"].ToString(),
                a,
                hfvalues["k"].ToString(),
                hfvalues["l"].ToString()
            };

            Session["ARIS_CASH_VAL"] = values;
        }
    }
}
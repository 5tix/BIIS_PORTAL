using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class cash_report_all : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (cmboffloc.Value != null)
            {
                sqlmisclist.SelectParameters["OFFLOC_ID"].DefaultValue = cmboffloc.Value.ToString();
                sqlmisclist.SelectParameters["OR_DATE1"].DefaultValue = destart.Date.ToString();
                sqlmisclist.SelectParameters["OR_DATE2"].DefaultValue = deend.Date.ToString();

                sqlexplist.SelectParameters["OFFLOC_ID"].DefaultValue = cmboffloc.Value.ToString();
                sqlexplist.SelectParameters["OR_DATE1"].DefaultValue = destart.Date.ToString();
                sqlexplist.SelectParameters["OR_DATE2"].DefaultValue = deend.Date.ToString();

                sqlcount.SelectParameters["OR_DATE1"].DefaultValue = destart.Date.ToString();
                sqlcount.SelectParameters["OR_DATE2"].DefaultValue = deend.Date.ToString();

                gvmisc.DataBind();
                gvexpr.DataBind();
                gvcount.DataBind();
            }
        }
    }
}
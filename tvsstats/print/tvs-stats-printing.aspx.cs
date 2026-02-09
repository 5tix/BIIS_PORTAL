using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.tvsstats.print
{
    public partial class tvs_stats_printing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            tvsprint xtrareport = new tvsprint();
            if (Session["tvstxtheader"] != null)
            {
                xtrareport.txtheader.Text = String.Format("TVS EXTENSION STATS/REPORT AS OF {0}", Session["tvstxtheader"].ToString());
                xtrareport.txtmisc.Text = Session["tvstxtmisc"].ToString();
                xtrareport.txtexpr.Text = Session["tvstxtexpr"].ToString();
                xtrareport.txtlsvve.Text = Session["tvstxtlsvve"].ToString();
                xtrareport.txtwaiver.Text = Session["tvstxtwaiver"].ToString();
                xtrareport.txtfinetotal.Text = Session["tvstxtfinetotal"].ToString();
                xtrareport.fineadmin.Text = Session["tvsfineadmin"].ToString();
                xtrareport.fineannual.Text = Session["tvsfineannual"].ToString();
                xtrareport.finemonthly.Text = Session["tvsfinemonthly"].ToString();
                xtrareport.finevisa.Text = Session["tvsfinevisa"].ToString();
                xtrareport.txtallpaid.Text = Session["tvstxtallpaid"].ToString();
                xtrareport.txtallacr.Text = Session["tvstxtallacr"].ToString();

                xtrareport.CreateDocument();
                dv_msr.OpenReport(xtrareport);
            }
        }
    }
}
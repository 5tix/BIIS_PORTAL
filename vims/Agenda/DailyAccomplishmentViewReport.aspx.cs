using System;
using System.Collections.Generic;
using BIIS_PORTAL.vims.Agenda.Model;

namespace BIIS_PORTAL.vims.Agenda
{
    public partial class DailyAccomplishmentViewReport : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            List<AggendaList> agndList = (List<AggendaList>)Session["DailyAccomplishmentList"];
            xrDailyAccomplishmentReport accomplishmentReport = new xrDailyAccomplishmentReport();

            accomplishmentReport.DataSource = agndList;

            ASPxWdv_DailyAccomplishmentRprt.OpenReport(accomplishmentReport);
        }
    }
}
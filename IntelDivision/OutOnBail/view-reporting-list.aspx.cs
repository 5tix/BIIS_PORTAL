using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision
{
    public partial class view_reporting_list : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                GridviewRecords.DataSourceID = null;

                if (!IsPostBack)
                {


                    // GENERATE REPORTING HISTORY >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                    var connStr = ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString;

                    var activeReportees = Modules.Module1.GetActiveReportee(connStr);

                    foreach (var a in activeReportees)
                    {
                        Modules.Module1.GenerateReporting(a, connStr, Session["USER_ID"]);
                    }

                    // <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
                }

            }
            else
            {
                GridviewRecords.DataSource = dsRecords;
            }
        }
    }
}
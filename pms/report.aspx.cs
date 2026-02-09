using BIIS_PORTAL.XtraReport.PMS;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.pms
{
    public partial class report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {

                //if (Session["USER_ID"] == null)
                //{
                //    //e.Cancel = true;
                //    return;
                //}
                //else
                //{

                //}

                var report = new projectReport();

                report.lblDToday.Text = "Printed by " + Session["FULLNAME"] + "(" + DateTime.Today.ToShortDateString() + ")";
                report.sqlDataSource1.ConnectionName = ConfigurationManager.ConnectionStrings["BI_MISD_PMS_XTRAREPORT"].Name;
                report.Parameters[0].Value = Session["selectedID"]; //"a93dbf12-a883-4f39-ba21-282ba235e035";
                report.CreateDocument();
                ASPxDocumentViewer1.Report = report;


            }
        }
    }
}
using System;

namespace BIIS_PORTAL.payroll
{
    public partial class create_reports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        //protected void clbckpnlShowReport_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        //{
        //    string selReport = e.Parameter;

        //    if (selReport == "GSISDV")
        //    {
        //        var rprt = new BIIS_PORTAL.XtraReport.PAYROLL.disbursement_gsis();
        //        rprt.Parameters["USER_ID"].Value = Session["PAYSLIP_PARAM_USER_ID"];
        //        rprt.Parameters["PERIOD"].Value = Convert.ToDateTime("3/30/2018 12:00:00 AM");
        //        webdocvwrPayrollReport.OpenReport(rprt);
        //    }
        //}
    }
}
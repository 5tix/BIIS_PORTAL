using System;
using System.Globalization;

namespace BIIS_PORTAL.payroll
{
    public partial class generate_payslip : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            DateTime payslipPeriod;
            payslipPeriod = Convert.ToDateTime(DateTime.ParseExact(Request.QueryString["pp"] + " 12:00:00", "MM/dd/yyyy hh:mm:ss", CultureInfo.InvariantCulture));
            if (Request.QueryString["t"] == "basic")
            {
                var rprtPayslip = new payslip();
                rprtPayslip.Parameters["USER_ID"].Value = Session["PAYSLIP_PARAM_USER_ID"];
                rprtPayslip.Parameters["PERIOD"].Value = payslipPeriod;
                webdocvwrPayslip.OpenReport(rprtPayslip);
            }
            else if (Request.QueryString["t"] == "ot")
            {
                var rprtPayslip = new payslip_ot();
                rprtPayslip.Parameters["USER_ID"].Value = Session["PAYSLIP_PARAM_USER_ID"];
                rprtPayslip.Parameters["PERIOD"].Value = payslipPeriod;
                webdocvwrPayslip.OpenReport(rprtPayslip);
            }
        }
    }
}
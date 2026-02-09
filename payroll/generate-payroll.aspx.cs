using System;
using System.Globalization;

namespace BIIS_PORTAL.payroll
{
    public partial class generate_payroll : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            DateTime payrollPeriod;            
            payrollPeriod = Convert.ToDateTime(DateTime.ParseExact(Request.QueryString["pp"] + " 12:00:00", "MM/dd/yyyy hh:mm:ss", CultureInfo.InvariantCulture));

            var rprtPayroll = new PAYROLL.pyrl_basic();
            rprtPayroll.Parameters["PERIOD"].Value = payrollPeriod;
            rprtPayroll.Name = "Payroll_"+  Request.QueryString["pp"].Replace("/","-");
            webdocvwrPayroll.OpenReport(rprtPayroll);
        }
    }
}
using DevExpress.Web;
using System;
using System.Collections.Generic;

namespace BIIS_PORTAL.payroll
{
    public partial class create_payslip : System.Web.UI.Page
    {

        protected void clbckGetUSERIDBasic_Callback(object source, CallbackEventArgs e)
        {
            Session["PAYSLIP_PARAM_USER_ID"] = string.Empty;
            List<object> fieldValues = grdvwEmployeesBasic.GetSelectedFieldValues("USER_ID");
            if (fieldValues.Count < 1)
            {
                e.Result = "0";
                return;
            }
            Session["PAYSLIP_PARAM_USER_ID"] = fieldValues.ToArray();
            e.Result = "1";
        }

        protected void clbckGetUSERIDOT_Callback(object source, CallbackEventArgs e)
        {
            Session["PAYSLIP_PARAM_USER_ID"] = string.Empty;
            List<object> fieldValues = grdvwEmployeesOT.GetSelectedFieldValues("USER_ID");
            if (fieldValues.Count < 1)
            {
                e.Result = "0";
                return;
            }
            Session["PAYSLIP_PARAM_USER_ID"] = fieldValues.ToArray();
            e.Result = "1";
        }

        protected void cmbxPayPeriodBasic_SelectedIndexChanged(object sender, EventArgs e)
        {
            datasrcEmployeesBasic.SelectCommand = String.Format("SELECT USER_ID, FULLNAME FROM EMP_INFO WHERE USER_ID IN (SELECT DISTINCT USER_ID FROM PYRL_PAYSLIP WHERE TRUNC(PERIOD) = TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')))", cmbxPayPeriodBasic.Value);
            datasrcEmployeesBasic.DataBind();
        }

        protected void cmbxPayPeriodOT_SelectedIndexChanged(object sender, EventArgs e)
        {
            datasrcEmployeesOT.SelectCommand = String.Format("SELECT USER_ID, FULLNAME FROM EMP_INFO WHERE USER_ID IN (SELECT DISTINCT USER_ID FROM PYRL_PAYSLIP_OT WHERE TRUNC(PERIOD) = TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')))", cmbxPayPeriodOT.Value);
            datasrcEmployeesOT.DataBind();
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }
    }

}
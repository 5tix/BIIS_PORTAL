using System;

namespace BIIS_PORTAL.payroll
{
    public partial class generate_report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["t"] == "GSISDV")
            {
                var rprt = new BIIS_PORTAL.payroll.disbursement_basic();
                //rprt.Parameters["USER_ID"].Value = Session["PAYSLIP_PARAM_USER_ID"];
                //rprt.Parameters["PERIOD"].Value = Convert.ToDateTime("3/30/2018 12:00:00 AM");
                webdocvwrPayrollReport.Visible = true;
                webdocvwrPayrollReport.OpenReport(rprt);
            }
            else if (Request.QueryString["t"] == "LBPDV")
            {
                var rprt = new BIIS_PORTAL.payroll.disbursement_lbp();
                //rprtPayslip.Parameters["USER_ID"].Value = Session["PAYSLIP_PARAM_USER_ID"];
                //rprtPayslip.Parameters["PERIOD"].Value = Convert.ToDateTime("3/21/2018 12:00:00 AM");
                webdocvwrPayrollReport.Visible = true;
                webdocvwrPayrollReport.OpenReport(rprt);
            }
            else if (Request.QueryString["t"] == "GSISRMT")
            {
                datasrcGSISRemit.SelectCommand = "SELECT NULL AS BPNO, PDS_PERSONAL.LASTNAME AS \"LastName\", PDS_PERSONAL.FIRSTNAME AS \"FirstName\", SUBSTR(PDS_PERSONAL.MIDDLENAME, 1, 1) AS MI, NULL AS PREFIX, PDS_PERSONAL.EXTNAME AS APPELALLATION, PDS_PERSONAL.BIRTHDATE AS \"BirthDate\", PYRL_EMP_RATES.CRN, PYRL_EMP_RATES.MON_SAL AS \"Basic Monthly Salary\", PYRL_EMP_RATES.EFFECT_DATE AS \"Effectivity Date\", SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413' THEN AMOUNT END) AS PS, (PYRL_EMP_RATES.MON_SAL * .12) AS GS, 100 AS EC, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-15' THEN AMOUNT END) AS CONSOLOAN, 0 AS ECARDPLUS, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-03' THEN AMOUNT END) AS SALARY_LOAN, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-13' THEN AMOUNT END) AS CASH_ADV, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-06' THEN AMOUNT END) AS EMRGYLN, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-17' THEN AMOUNT END) AS EDUC_ASST, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-11' THEN AMOUNT END) AS ELA, 0 AS SOS, 0 AS PLREG, 0 AS PLOPT, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-05' THEN AMOUNT END) AS REL, 0 AS LCH_DCS, 0 AS STOCK_PURCHASE, 0 AS OPT_LIFE, 0 AS CEAP, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-09' THEN AMOUNT END) AS EDU_CHILD, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-07' THEN AMOUNT END) AS GENESIS, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-08' THEN AMOUNT END) AS GENPLUS, 0 AS GENFLEXI, 0 AS GENSPCL, SUM(CASE WHEN PYRL_PAYSLIP.SHORT_CODE = '413-12' THEN AMOUNT END) AS HELP FROM PDS_PERSONAL INNER JOIN PYRL_EMP_RATES ON PDS_PERSONAL.USER_ID = PYRL_EMP_RATES.USER_ID INNER JOIN PYRL_PAYSLIP ON PDS_PERSONAL.USER_ID = PYRL_PAYSLIP.USER_ID GROUP BY PDS_PERSONAL.LASTNAME, PDS_PERSONAL.FIRSTNAME, PDS_PERSONAL.MIDDLENAME, PDS_PERSONAL.EXTNAME, PDS_PERSONAL.BIRTHDATE, PYRL_EMP_RATES.CRN, PYRL_EMP_RATES.MON_SAL, PYRL_EMP_RATES.EFFECT_DATE, PYRL_EMP_RATES.MON_SAL ORDER BY PDS_PERSONAL.LASTNAME";
                grdvwGSISRemit.DataBind();
                grdvwGSISRemit.Visible = true;
                //rprtPayslip.Parameters["USER_ID"].Value = Session["PAYSLIP_PARAM_USER_ID"];
                //rprtPayslip.Parameters["PERIOD"].Value = Convert.ToDateTime("3/21/2018 12:00:00 AM");
                webdocvwrPayrollReport.Visible = false;
            }
        }

        protected void grdvwGSISRemit_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "grdvwParticulars";
            xportr.FileName = "1804_CENTRAL_OFFICE_1000013774";

            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }
    }
}
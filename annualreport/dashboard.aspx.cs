using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.annualreport.models;
using static BIIS_PORTAL.annualreport.models.EvaluationModel;
using static BIIS_PORTAL.annualreport.models.EvaluationClass;
using static BIIS_PORTAL.annualreport.models.EvaluationQuery;
using static BIIS_PORTAL.annualreport.models.GenerateID;

namespace BIIS_PORTAL.annualreport
{
    public partial class dashboard : System.Web.UI.Page
    {
        EvaluationModel em = new EvaluationModel();
        EvaluationClass ec = new EvaluationClass();
        EvaluationQuery eq = new EvaluationQuery();

        protected void Page_Load(object sender, EventArgs e)
        {
            getCounts("");
        }

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            getCounts(cmbLocation.Value.ToString());
        }

        private void getCounts(string locCode)
        {
            lblTotalTransLoc.Text = cmbLocation.Text;
            lblTotalTrans.Text = getTotalTransactionCount("9", locCode).ToString("N0"); //TOTAL TRANSACTION
            //lblTotalTransPayment.Text = getTotalTransactionCount("5", "").ToString("N0"); //TOTAL FOR PAYMENT
            lblTotalPersonal.Text = getTotalTransactionInDetailsCount("PERSONAL", locCode).ToString("N0");
            lblTotalPersonalMR.Text = getTotalTransactionInDetailsCount("PERSONAL W/ MR", locCode).ToString("N0");
            lblTotalExempted.Text = getTotalTransactionInDetailsCount("EXEMPTED", locCode).ToString("N0");
            lblTotalExemptedMR.Text = getTotalTransactionInDetailsCount("EXEMPTED W/ MR", locCode).ToString("N0");

            lblTotalRep.Text = getTotalTransactionInDetailsCount("REPRESENTATIVE", locCode).ToString("N0");
            lblTotalRepMR.Text = getTotalTransactionInDetailsCount("REPRESENTATIVE W/ MR", locCode).ToString("N0");
            lblTotalRepMinor.Text = getTotalTransactionInDetailsCount("REPRESENTATIVE (MINOR & SENIOR CITIZEN)", locCode).ToString("N0");
            lblTotalRepMRMinor.Text = getTotalTransactionInDetailsCount("REPRESENTATIVE W/ MR (MINOR & SENIOR CITIZEN)", locCode).ToString("N0");

            //string tempLocName = cmbLocation.TextField.ToString();
            
        }

        private int getTotalTransactionCount(string StatusCode, string locCode)
        {
            int cnt = 0;

            if (string.IsNullOrEmpty(locCode) == true)
            {
                //all
                cnt = Convert.ToInt32(ec.sinQuery("SELECT COUNT(1) FROM APPS WHERE STATUS ='" + StatusCode +"'"));
            }
            else
            {
                //specific location
                cnt = Convert.ToInt32(ec.sinQuery("SELECT COUNT(1) FROM APPS WHERE STATUS ='" + StatusCode + "' AND OFFLOC_ID='" + locCode + "'"));
            }

            return cnt;
        }

        private int getTotalTransactionInDetailsCount(string PaymentType, string locCode)
        {
            int cnt = 0;

            if (string.IsNullOrEmpty(locCode) == true)
            {
                //all
                cnt = Convert.ToInt32(ec.sinQuery("SELECT COUNT(1) FROM APPS a INNER JOIN ARIS_DETAILS ad ON a.ID = ad.APP_ID WHERE a.STATUS='9' AND ad.PAYMENT_TYPE='" + PaymentType + "'"));
            }
            else
            {
                //specific location
                cnt = Convert.ToInt32(ec.sinQuery("SELECT COUNT(1) FROM APPS a INNER JOIN ARIS_DETAILS ad ON a.ID = ad.APP_ID WHERE a.STATUS='9' AND a.OFFLOC_ID='" + locCode + "' AND ad.PAYMENT_TYPE='" + PaymentType + "'"));
            }

            return cnt;
        }


    }
}
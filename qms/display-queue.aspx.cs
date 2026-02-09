using System;
using DevExpress.Web;

namespace BIIS_PORTAL.qms
{
    public partial class display_queu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) {

                cmbxTransaction.DataSource = null;
                cmbxTransaction.DataSourceID = null;
            }
        }
        protected void cbPanelBigScreen_Callback(object sender, CallbackEventArgsBase e)
        {
            string transOfficeID = "";
            if (cmbxTransaction.Value != null)
                transOfficeID = cmbxTransaction.Value.ToString();
            string rn = DateTime.Now.ToString("MM/dd/yyyy");
            datasrcServing.SelectCommand = string.Format("SELECT ID, WINDOW, Q_NO, FULLNAME FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND Q_STATUS LIKE '%SERVING%' ORDER BY Q_NO", transOfficeID, rn);
            datasrcServing.DataBind();
            if (Session["BUKAKE"] != null)
                if ((Convert.ToDecimal((Session["BUKAKE"])) != grdvwServing.VisibleRowCount) && (grdvwServing.VisibleRowCount != 0))
                    cbPanelBigScreen.JSProperties["cpBuzz"] = "true";
            Session["BUKAKE"] = grdvwServing.VisibleRowCount;

            datasrcWaiting.SelectCommand = string.Format("SELECT ID, Q_NO, FULLNAME FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND Q_STATUS IN ('FOR RELEASING', 'FOR RECEIVING') ORDER BY Q_NO", transOfficeID, rn);
            datasrcWaiting.DataBind();
        }
        protected void cbPanelBigScreen_Load(object sender, EventArgs e)
        {
            cbPanelBigScreen.JSProperties["cpBuzz"] = null;
        }
    }
}
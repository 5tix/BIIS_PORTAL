using DevExpress.Web;
using Oracle.DataAccess.Client;
using System;
using System.Configuration;

namespace BIIS_PORTAL.qms
{
    public partial class call_number : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }     

        protected void grdvwForReceiv_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if ((string)e.NewValues["Q_STATUS"] != "FOR RECEIVING - SERVING")               
                e.NewValues["WINDOW"] = "";
        }

        protected void grdvwForReleas_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if ((string)e.NewValues["Q_STATUS"] != "FOR RELEASING - SERVING")
                e.NewValues["WINDOW"] = "";            
        }

        protected void cmbxTransaction_SelectedIndexChanged(object sender, EventArgs e)
        {
            string transOfficeID = cmbxTransaction.Value.ToString();
            string rn = DateTime.Now.ToString("MM/dd/yyyy");

            datasrcForReceiv.SelectCommand = string.Format("SELECT ID, WINDOW, Q_NO, FULLNAME, SEX, BIRTHDATE, DATE_CREATED, UP_DATE, Q_STATUS FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND Q_STATUS IN ('FOR RECEIVING', 'FOR RECEIVING - SERVING') ORDER BY Q_NO", transOfficeID, rn);

            datasrcForReleas.SelectCommand = string.Format("SELECT ID, WINDOW, Q_NO, FULLNAME, SEX, BIRTHDATE, DATE_CREATED, UP_DATE, Q_STATUS FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND Q_STATUS IN ('FOR RELEASING', 'FOR RELEASING - SERVING') ORDER BY Q_NO", transOfficeID, rn);

            datasrcReleased.SelectCommand = string.Format("SELECT ID, WINDOW, Q_NO, FULLNAME, SEX, BIRTHDATE, DATE_CREATED, UP_DATE, Q_STATUS FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND Q_STATUS IN ('RELEASED') ORDER BY Q_NO", transOfficeID, rn);

            datasrcCancelled.SelectCommand = string.Format("SELECT ID, WINDOW, Q_NO, FULLNAME, SEX, BIRTHDATE, DATE_CREATED, UP_DATE, Q_STATUS FROM Q_MAIN WHERE TRANS_OFFICE_ID = '{0}' AND TRUNC(Q_DATE) = TRUNC(TO_DATE('{1}', 'MM/dd/yyyy')) AND Q_STATUS IN ('CANCELLED') ORDER BY Q_NO", transOfficeID, rn);

            datasrcWindowReceiving.SelectCommand = string.Format("SELECT ID, WINDOW FROM WINDOW WHERE PHASE = 'RECEIVING' AND TRANS_OFFICE_ID = '{0}'", transOfficeID);
            datasrcWindowReceiving.DataBind();

            datasrcWindowReleasing.SelectCommand = string.Format("SELECT ID, WINDOW FROM WINDOW WHERE PHASE = 'RELEASING' AND TRANS_OFFICE_ID = '{0}'", transOfficeID);
            datasrcWindowReleasing.DataBind();
        }

    }
}
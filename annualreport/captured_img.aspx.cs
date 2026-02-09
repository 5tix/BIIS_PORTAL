using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using System.Web.Services;
using System.Web.Script.Serialization;

namespace BIIS_PORTAL.annualreport
{
    public partial class captured_img : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST - LAYDIA, Z";
            //TEST

            if (!IsPostBack)
            {
                string user_loc_code = null;
                if (Session["USER_LOC_CODE"] != null) user_loc_code = Session["USER_LOC_CODE"].ToString();

                if (string.IsNullOrEmpty(user_loc_code) == false)
                {
                    CardView.DataBind();
                }
                //else lblUserLocation.Text = "LOCATION NOT FOUND";
            }
        }

        protected void CardView_DataBinding(object sender, EventArgs e)
        {
            sqlCapturedDS.SelectCommand = getCapturedImage();
            CardView.DataSource = sqlCapturedDS;
            sqlCapturedDS.DataBind();
        }

        private string getCapturedImage()
        {
            string locCode = null;
            try
            {
                locCode = cmbLocation.Value.ToString();
            }
            catch (Exception ex)
            {
                locCode = null;
            }

            string strQuery = "SELECT a.ID, a.OFFLOC_ID, l.LOCATION_NAME, a.REF_NO, a.ICARD_NO, a.STATUS, b.STATUS_DESC, ap.LASTNAME, ap.FIRSTNAME, TO_CHAR(ap.DOB,'Mon DD, YYYY') AS DOB, ap.CITZ, ap.SEX, aac.CAPTURED_IMAGE, aa.USER_FULLNAME, TO_CHAR(aac.CREATED,'Mon DD, YYYY') AS CREATED FROM APPS a   INNER JOIN APP_PROFILES ap ON a.ID = ap.APP_ID  INNER JOIN APP_ACTION_CAPTURE aac ON a.ID = aac.APP_ID INNER JOIN BI_PORTAL.LOCATION l ON a.OFFLOC_ID = l.LOCATION_CODE INNER JOIN APP_STATUS b ON a.STATUS = b.ID INNER JOIN APP_ACTIONS aa ON aa.ID = aac.APP_ACTION_ID ";

            if (string.IsNullOrEmpty(locCode) == false)
            {
                strQuery += "WHERE a.OFFLOC_ID = '" + locCode + "'";
            }
            strQuery += " ORDER BY aac.CREATED DESC";

            return strQuery;
        }



        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            CardView.DataBind();
        }
    }
}
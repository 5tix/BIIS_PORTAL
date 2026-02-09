using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.eServices_report
{
    public partial class _default : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            //SQL_FOR_PAYMENTS.SelectCommand = string.Format("SELECT APP_PROFILES.LASTNAME, APP_PROFILES.FIRSTNAME,APP_PROFILES.MIDDLENAME, APP_PROFILES.DOB,APP_PROFILES.CITZ,APP_PROFILES.SEX,APP_PROFILES.PASSPORT_NO,APP_PROFILES.CREATED, APPS.OR_ID FROM APP_PROFILES FULL OUTER JOIN APPS ON APP_PROFILES.PROFILE_ID = APPS.PROFILE_ID WHERE APP_NAME = '' AND STATUS = '5'", TRANSACTIONTYPE.Text);
            //GRID_FOR_PAYMENT.DataSourceID = "SQL_FOR_PAYMENTS";
            //GRID_FOR_PAYMENT.DataBind();

        }
    }
}
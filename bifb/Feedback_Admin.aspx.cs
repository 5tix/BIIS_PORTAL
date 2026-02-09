using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using System.Data;

namespace BIIS_PORTAL.bifb
{
    public partial class Feedback_Admin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            

        }

        protected void cbchangeLocation_Callback(object source, CallbackEventArgs e)
        {

        }

        protected void grdvwDetailed_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            string filter = cmbxLocation.Text;
            grdvwDetailed.SettingsExport.FileName = filter + " " + dateeditmain.Text + "-" + dateeditmain2.Text;
        }


    }
}
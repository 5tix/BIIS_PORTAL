using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.OVERIDE
{
	public partial class override_logs : System.Web.UI.Page
	{
		protected void Page_Load(object sender, EventArgs e)
		{

            //sql_vaislogs.SelectCommand = string.Format("SELECT * FROM BIVAIS_LOGS WHERE USERNAME = '{0}'", user_fullname.Value);
            //grid_vaislogs.DataSourceID = "sql_vaislogs";

		}

        protected void cb_serch_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            //sql_vaislogs.SelectCommand = string.Format("SELECT * FROM BIVAIS_LOGS WHERE USERNAME = '{0}'", user_fullname.Value);
            //grid_vaislogs.DataSourceID = "sql_vaislogs";

           
        }

    
	}
}
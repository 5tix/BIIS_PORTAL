using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.batchdero
{
    public partial class dero_batch_stats : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {

                sql_list_application.SelectCommand = string.Format("SELECT * FROM TEMP_BATCH_DERO WHERE USER_ID = '{0}' AND ( DATE_CREATED BETWEEN TO_DATE('{1}', 'MM/DD/YYYY') AND TO_DATE('{2}', 'MM/DD/YYYY'))", Session["USER_ID"], date_from.Text, date_to.Text);
                grid_details.DataSourceID = "sql_list_application";
                grid_details.DataBind();

                Session["DATE_FROM"] = date_from.Text;
                Session["DATE_TO"] = date_to.Text;
            }
        }

        protected void cb_print_atbo_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

        }
    }
}
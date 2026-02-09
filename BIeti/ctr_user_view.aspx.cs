using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.BIeti
{
    public partial class ctr_user_view : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            data_employee.SelectCommand = string.Format("SELECT * FROM CTR_TRAINING_INFO WHERE EMP_USER_ID = '{0}'", Session["USER_ID"]);
            user_training_grid.DataSourceID = "data_employee";
            user_training_grid.DataBind();
        }
        protected void cb_view_image_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var ID_IMAGE = user_training_grid.GetRowValues(user_training_grid.FocusedRowIndex, "ID").ToString();
            sql_image.SelectCommand = string.Format("SELECT CERT_IMAGE, IMAGE_TYPE FROM CTR_TRAINING_CERT WHERE EMP_IMG_ID = '{0}'", ID_IMAGE);
            imageslider_view.DataSourceID = "sql_image";
            imageslider_view.DataBind();
        }
    }
}
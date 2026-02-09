using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.service_record
{
    public partial class data_search : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void grid_employeeinfo_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["UP_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void cb_print_service_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            List<object> value_remarks = grid_remarks.GetSelectedFieldValues(new string[] { "REMARKS" });
            Session["service_data"] = emp_name.Value;
            Session["value_remarks"] = value_remarks;

            //Session["remarks"] = txt_remarks.Value;
        }
        protected void grid_employeeinfo_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

        }
        protected void grid_employeeinfo_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {

        }
        protected void grid_remarks_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["UP_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void grid_remarks_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

        }
    }
}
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

namespace BIIS_PORTAL.biiprep
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void grdvwTeller_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["OR_SEQ"] = "";
            e.NewValues["ORMISC_SEQ"] = "0";
            e.NewValues["OREXPR_SEQ"] = "0";
            e.NewValues["OFF_RECEIPT_CODE"] = "005";
            e.NewValues["USER_ID"] = Session["USER_ID"];
            e.NewValues["FULLNAME"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
        }

        protected void grdvwTeller_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }

        protected void grdvwTeller_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
        }

        protected void grdvwTeller_RowDeleted(object sender, DevExpress.Web.Data.ASPxDataDeletedEventArgs e)
        {

        }

    }
}
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.RIMS
{
    public partial class rims_disposition_maintenance : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void grid_rec_maintenance_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {

            var cbo = grid_rec_maintenance.FindEditRowCellTemplateControl((DevExpress.Web.GridViewDataColumn)grid_rec_maintenance.Columns[2], "cbo1") as DevExpress.Web.ASPxComboBox;
            e.NewValues["APPLIC_CODE"] = cbo.SelectedItem.GetFieldValue("APPLIC_CODE");
            e.NewValues["RECORD_TITLE_DESCRIPTION"] = cbo.SelectedItem.GetFieldValue("APPLIC_DESC");

            
            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
            e.NewValues["RETENTION_TOTAL"] = int.Parse(e.NewValues["RETENTION_ACTIVE"].ToString()) + int.Parse(e.NewValues["RETENTION_STORAGE"].ToString());

        }

        protected void grid_rec_maintenance_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            e.NewValues["UP_BY_USERID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
            e.NewValues["RETENTION_TOTAL"] = int.Parse(e.NewValues["RETENTION_ACTIVE"].ToString()) + int.Parse(e.NewValues["RETENTION_STORAGE"].ToString());

        }
        protected void grid_rec_maintenance_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {

        }
    }
}
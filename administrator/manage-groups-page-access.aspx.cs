using DevExpress.Web;
using System;

namespace BIIS_PORTAL.administrator
{
    public partial class manage_groups_page_access : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void gridviewGroupsPageAccess_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["USER_GROUPS_ID"] = cboGroup.Value;
        }
        protected void gridviewGroupsPageAccess_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewGroupsPageAccess_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
        }
        protected void gridviewGroupsPageAccess_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if (e.Column.FieldName != "PAGE_ID")
                return;
            SqlDataSourcePage.SelectCommand = string.Format("SELECT ID, PARENT_ID, PAGE_NAME, PAGE_ADDRESS FROM WEB_CONTENT WHERE ID NOT IN (SELECT PAGE_ID FROM USER_GROUPS_PAGE_ACCESS WHERE USER_GROUPS_ID = '{0}') ORDER BY PAGE_NAME", cboGroup.Value);
        }
        protected void gridviewGroupsPageAccess_CommandButtonInitialize(object sender, ASPxGridViewCommandButtonEventArgs e)
        {
            if (cboGroup.Value == null)
                e.Visible = false;
        }
    }
}
using System;

namespace BIIS_PORTAL.administrator
{
    public partial class manage_user_groups : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void gridviewUserGroups_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["USER_ID"] = cboUser.Value;
        }
        protected void gridviewUserGroups_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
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
        protected void gridviewUserGroups_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
        }
        protected void gridviewUserGroups_CommandButtonInitialize(object sender, DevExpress.Web.ASPxGridViewCommandButtonEventArgs e)
        {
            if (cboUser.Value == null)
                e.Visible = false;
        }
        protected void gridviewUserGroups_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if (e.Column.FieldName != "USER_GROUPS_ID")
                return;
            SqlDataSourceGroup.SelectCommand = string.Format("SELECT ID, GROUP_NAME, GROUP_DESC, GROUP_ACCESS_TYPE FROM USER_GROUPS WHERE ID NOT IN (SELECT USER_GROUPS_ID FROM USER_GROUPS_ASSIGN WHERE USER_ID = '{0}') ORDER BY GROUP_NAME", cboUser.Value);
        }
    }
}
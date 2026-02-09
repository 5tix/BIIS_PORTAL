using DevExpress.Web;
using System;


namespace BIIS_PORTAL.downgrading
{
    public partial class cancel_form : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            xportr.FileName = "Cancellation_Forfeiture_List_" + DateTime.Now.ToString("yyyyMMdd");
        }
        protected void txtUserID_Init(object sender, EventArgs e)
        {
            ASPxTextBox txtUserID = (ASPxTextBox)sender;
            txtUserID.Text = Session["USER_ID"].ToString();
        }
        protected void txtFullName_Init(object sender, EventArgs e)
        {
            ASPxTextBox txtFullName = (ASPxTextBox)sender;
            txtFullName.Text = Session["FULLNAME"].ToString();
        }
        protected void txtUpdate_Init(object sender, EventArgs e)
        {
            ASPxDateEdit txtUpdate = (ASPxDateEdit)sender;
            txtUpdate.Value = DateTime.Today;
        }
        protected void grdvwCancellation_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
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
        protected void grdvwCancellation_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["CREATED_BY"] = Session["FULLNAME"];
            e.NewValues["DATE_CREATED"] = DateTime.Now;
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void grdvwCancellation_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }
    }
}
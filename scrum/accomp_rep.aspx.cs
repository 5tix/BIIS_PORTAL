using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Threading;
using DevExpress.Web;
using BIIS_PORTAL.vims.Agenda.Helper;
using System.Configuration;
using BIIS_PORTAL.Helper;
using Dapper;
using DevExpress.Web.Data;
using System.ComponentModel;
using DevExpress.XtraEditors.Drawing;

namespace BIIS_PORTAL.Scram
{
    public partial class accomp_rep : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {


            //Print Form
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);
            if (!IsPostBack)
                grid.ExpandAll();

            ASPxComboBox aSPxComboBox = new ASPxComboBox();
            ASPxComboBox comboBox = aSPxComboBox;
            comboBox.ID = "ASPxComboBox1";
            // Add the created control to the page
            Page.Form.Controls.Add(comboBox);

            //Pop-up Table
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grid);

            if (!IsPostBack)
                grid.StartEdit(2);

            //chkShowAsModal.Theme = DemoHelper.Instance.Theme;
            //chkMemoLocation.Theme = DemoHelper.Instance.Theme;
        }
        protected void chkMemoLocation_CheckedChanged(object sender, EventArgs e)
        {
            GridViewDataColumn column = grid.Columns["REMARKS"] as GridViewDataColumn;
            if (column == null) return;
            if (chkMemoLocation.Checked)
            {
                column.EditFormSettings.VisibleIndex = 100;
                column.EditFormSettings.ColumnSpan = 3;
            }
            else
            {
                column.EditFormSettings.VisibleIndex = 2;
                column.EditFormSettings.ColumnSpan = 1;
            }
            if (grid.IsEditing)
            {
                int prevIndex = grid.EditingRowVisibleIndex;
                grid.CancelEdit();
                grid.StartEdit(prevIndex < 0 ? 0 : prevIndex);
            }

    
            //ASPxCheckBox1.Theme = DemoHelper.Instance.Theme;
            if (IsCallback)
            {
                // Intentionally pauses server-side processing,
                // to demonstrate the Loading Panel functionality.
                Thread.Sleep(500);
            }
        }
        //ADD
        protected void gridviewGroupsPageAccess_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["USER_ID"] = Session["USER_ID"];
            e.NewValues["FIRST_NAME"] = Session["FIRST_NAME"];
            e.NewValues["LAST_NAME"] = Session["LAST_NAME"];
        }

        //UPDATE
        protected void gridviewGroupsPageAccess_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["USER_ID"] = Session["USER_ID"];
            e.NewValues["FIRST"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        //DELETE
        protected void gridviewGroupsPageAccess_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
        }

        //Progress Bar
        public partial class ASPxProgressBar_ProgressBar : Page
        {            

        }

        //Validations

    }
}
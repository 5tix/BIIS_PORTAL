using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.medical
{
    public partial class vaccine_records : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //gridHealthDeclarationDetails.DataSourceID = "";
            }
            else
            {
                //gridHealthDeclarationDetails.DataSourceID = "sqldtHealthDeclarationDetails";
            }
        }

        protected void cmbEmp_ValueChanged(object sender, EventArgs e)
        {
            //var selectedUserId = cmbEmp.Value.ToString();
            //sqldtHealthDeclaration.SelectParameters["USER_ID"].DefaultValue = selectedUserId;
        }

        protected void cmbEmp_SelectedIndexChanged(object sender, EventArgs e)
        {
            var selectedUserId = cmbEmp.Value.ToString();
            Session["selectedUserId"] = selectedUserId;
            sqldtHealthDec.SelectParameters["USER_ID"].DefaultValue = selectedUserId;
            sqldtVaccRec.SelectParameters["USER_ID"].DefaultValue = selectedUserId;


        }

        protected void gridVaccRec_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            try
            {
                e.NewValues["ID"] = System.Guid.NewGuid().ToString();
                e.NewValues["USER_ID"] = cmbEmp.Value.ToString();
                e.NewValues["CREATED_BY_DATE"] = DateTime.Now;
                e.NewValues["CREATED_BY_ID"] = Session["USER_ID"];
            }
            catch
            {

            }
        }

        protected void gridVaccRec_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            try
            {
                e.NewValues["UP_BY_DATE"] = DateTime.Now;
                e.NewValues["UP_BY_ID"] = Session["USER_ID"];
            }
            catch
            {

            }
        }

        protected void gridHealthDeclarationDetails_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var tempSelectedDate = (sender as ASPxGridView).GetMasterRowKeyValue();

            var temp = Convert.ToDateTime(tempSelectedDate);

            //Session["SEL_OR_APP_ID"] = (sender as ASPxGridView).GetMasterRowKeyValue();
            sqldtHealthDeclarationDetails.SelectParameters["USER_ID"].DefaultValue = Session["selectedUserId"].ToString();
            sqldtHealthDeclarationDetails.SelectParameters["BY_DATE"].DefaultValue = temp.ToString("MMddyyyy");
        }
    }
}
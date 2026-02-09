using BIIS_PORTAL.Helper;
using DATA_ENCRYPTION;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Configuration;
using static BIIS_PORTAL.Helper.BISystemCentralHelper;
using System.Linq;
namespace BIIS_PORTAL.admin
{
    public partial class manage_users : System.Web.UI.Page
    {

        BISystemCentralHelper biService = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                return;
            }


            Search();

        }


        void Search()
        {
            var btnEditSearch = gridviewUserAccounts.Toolbars[0].Items.FindByName("txtSearchTB").FindControl("txtSearch") as ASPxButtonEdit;
            var value = btnEditSearch.Text;

            var helper = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
            var res = helper.FindUserAccountByName(Session["USER_ACCOUNT_TOKEN"].ToString(), value);
            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                gridviewUserAccounts.DataSource = res.Data;
                gridviewUserAccounts.DataBind();
            }

        }

        protected void gridviewUserAccounts_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            

            var oldStatus = (bool)e.OldValues["IsEnabled"];
            var newStatus = (bool)e.NewValues["IsEnabled"];
            var userId = e.Keys["UserId"].ToString();

            if (oldStatus == newStatus)
                return;
            
            var helper = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
            var res = helper.ChangeUserAccountStatus(Session["USER_ACCOUNT_TOKEN"].ToString(), userId, newStatus);

            if(res.StatusCode == System.Net.HttpStatusCode.OK)
            { 
                
                return;
            }
            else
            {
                throw new Exception(res.StatusCode.ToString());
            }
        }

        protected void gridviewUserAccounts_RowUpdated(object sender, DevExpress.Web.Data.ASPxDataUpdatedEventArgs e)
        {
            if (e.Exception.Message == "Specified method is not supported.")
            {
                Search();
                e.ExceptionHandled = true;
            }
                
        }

        protected void gridviewUserAccounts_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            var helper = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
            var userId= gridviewUserAccounts.GetRowValues(gridviewUserAccounts.FocusedRowIndex, "UserId").ToString();
            var res = helper.ResetAccountCredentials(Session["USER_ACCOUNT_TOKEN"].ToString(), userId);
            if (res.StatusCode != System.Net.HttpStatusCode.OK)
                throw new Exception(res.StatusCode.ToString());

            Search();
           
        }
    }
}
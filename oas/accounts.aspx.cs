using BIIS_PORTAL.oas.Repositories;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.oas
{
    public partial class accounts : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            gvAccounts.DataSource = await UserRepository.GetAllAsync();
            gvAccounts.DataBind();
        }

        protected void pageControl_ActiveTabChanged(object source, DevExpress.Web.TabControlEventArgs e)
        {
            switch (pageControl.ActiveTabPage.Name)
            {
                case "Accounts":
                    Response.Redirect("~/oas/accounts.aspx");
                    break;
            }
        }

        protected async void gvAccounts_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            switch (e.Parameters)
            {
                case "ActivateAccount":
                    var fieldValues = gvAccounts.GetSelectedFieldValues("Id");
                    int count = 0;
                    foreach (var fieldValue in fieldValues)
                    {
                        var user = await UserRepository.GetByIdAsync(fieldValue.ToString());
                        user.IS_CONFIRMED = Oas.Domain.GlobalFields.NoYes.Yes;
                        await UserRepository.UpdateAsync(user);
                        count++;
                    }
                    gvAccounts.JSProperties["cpUpdateStatusMessage"] = $"{count} {(count > 1 ? "records" : "record")} successfully updated!";
                    break;
            }
        }

        protected void gvUserTransactions_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var gvMasterDetail = (ASPxGridView)sender;
            string id = gvMasterDetail.GetMasterRowKeyValue().ToString();
            gvMasterDetail.DataSource = Task.Run(async () => await TransactionRepository.GetAllByUserIdAsync(id)).Result;
        }
    }
}
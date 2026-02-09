using BIIS_PORTAL.oas.Repositories;
using DevExpress.Web;
using Microsoft.AspNet.Identity;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.oas
{
    public partial class ManageAccounts : System.Web.UI.Page
    {
        private readonly IPasswordHasher _passwordHasher;

        public ManageAccounts()
        {
            _passwordHasher = new PasswordHasher();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            gvAccounts.DataSource = await UserRepository.GetAllAsync();
            gvAccounts.DataBind();
        }

        protected void gvAccounts_CustomUnboundColumnData(object sender, DevExpress.Web.ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "FULLNAME") return;
            var firstName = Convert.ToString((e.GetListSourceFieldValue("ProfileInformation.FIRSTNAME")));
            var middleName = Convert.ToString((e.GetListSourceFieldValue("ProfileInformation.MIDDLENAME")));
            var lastName = Convert.ToString((e.GetListSourceFieldValue("ProfileInformation.LASTNAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }

        protected void gvUserTransactions_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var gvMasterDetail = (ASPxGridView)sender;
            string id = gvMasterDetail.GetMasterRowKeyValue().ToString();
            gvMasterDetail.DataSource = TransactionRepository.GetAllByUserIdAsync(id).Result;
        }

        protected async void gvAccounts_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e)
        {
            List<object> ids = gvAccounts.GetSelectedFieldValues("Id");
            int count = 0;
            foreach (string id in ids)
            {
                Oas.Domain.Models.User user = await UserRepository.GetByIdAsync(id);
                user.IS_CONFIRMED = Oas.Domain.GlobalFields.NoYes.Yes;
                await UserRepository.UpdateAsync(user);
                count++;
            }
            gvAccounts.JSProperties["cpUpdateStatusMessage"] = $"{count} record/s successfully activated!";
        }

        protected async void cpChangePassword_Callback(object sender, CallbackEventArgsBase e)
        {
            try
            {
                string id = Convert.ToString(hdnId.Get("id"));
                Oas.Domain.Models.User user = await UserRepository.GetByIdAsync(id);
                if (user == null)
                {
                    cpChangePassword.JSProperties["cpChangePasswordResultMessage"] = "Error has been occurred please contact the administrator.";
                    return;
                }

                user.PASSWORD = _passwordHasher.HashPassword(txtNewPassword.Text);
                await UserRepository.UpdateAsync(user);
                cpChangePassword.JSProperties["cpChangePasswordResultMessage"] = "Password successfully changed.";
            }
            catch (Exception exception)
            {
                cpChangePassword.JSProperties["cpChangePasswordResultMessage"] = "Error has been occurred please contact the administrator.";
            }
        }
    }
}
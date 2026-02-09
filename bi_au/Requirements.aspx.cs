using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Biau.Domain.Models;
using Biau.Infrastructure.Repositories;

namespace BIIS_PORTAL.bi_au
{
    public partial class Requirements : System.Web.UI.Page
    {
        private readonly AccrRequirementsRepository _accrRequirementsRepository;
        private readonly CategoryTypeRepository _categoryTypeRepository;

        public Requirements()
        {
            _accrRequirementsRepository = new AccrRequirementsRepository();
            _categoryTypeRepository = new CategoryTypeRepository();
        }
        protected async void Page_Load(object sender, EventArgs e)
        {
            gvRequirements.DataSource = await _accrRequirementsRepository.GetAllAsync();
            gvRequirements.DataBind();
        }

        protected async void cmbCategoryType_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (string.IsNullOrEmpty(e.Parameter)) return;
            var applicationTypeId = Convert.ToInt32(e.Parameter);
            cmbCategoryType.DataSource = await _categoryTypeRepository.GetAllByApplicationTypeIdAsync(applicationTypeId);
            cmbCategoryType.DataBind();
        }

        protected async void cpAddRequirement_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                var model = new AccrRequirements
                {
                    APPLICATION_TYPE_ID = Convert.ToInt32(cmbApplicationType.Value),
                    CATEGORY_TYPE_ID = Convert.ToInt32(cmbCategoryType.Value),
                    REQUIREMENT_CATEGORY_ID = Convert.ToInt32(cmbRequirementCategory.Value),
                    FORM_NAME = Convert.ToString(cmbFormName.Value),
                    IS_REQUIRED = Convert.ToBoolean(cbIsRequired.Value)
                };
                await _accrRequirementsRepository.InsertAsync(model);
                lblMessage.CssClass = "green-text";
                lblMessage.Text = @"Record successfully inserted!";

            }
            catch (Exception)
            {
                lblMessage.CssClass = "red-text";
                lblMessage.Text = @"Error occurred, please contact system administrator.";
            }

            lblMessage.Visible = true;
        }

        protected async void gvRequirements_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            try
            {
                var val = e.Parameters.Split(';');
                string action = Convert.ToString(val[0]);
                int id = Convert.ToInt32(val[1]);
                switch (action)
                {
                    case "Delete":
                        await _accrRequirementsRepository.DeleteByIdAsync(id);
                        gvRequirements.JSProperties["cpGvRequirementsMessage"] = "Record successfully deleted!";
                        break;
                }
            }
            catch (Exception)
            {
                gvRequirements.JSProperties["cpGvRequirementsMessage"] = "Error occurred, please contact system administrator.";
            }
        }

        protected async void gvRequirements_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            try
            {
                int id = Convert.ToInt32(e.NewValues["ID"]);
                var accreditationRequirement = await _accrRequirementsRepository.GetByIdAsync(id);
                if (accreditationRequirement != null)
                {
                    accreditationRequirement.APPLICATION_TYPE_ID = Convert.ToInt32(e.NewValues["APPLICATION_TYPE_ID"]);
                    accreditationRequirement.CATEGORY_TYPE_ID = Convert.ToInt32(e.NewValues["CATEGORY_TYPE_ID"]);
                    accreditationRequirement.REQUIREMENT_CATEGORY_ID = Convert.ToInt32(e.NewValues["REQUIREMENT_CATEGORY_ID"]);
                    accreditationRequirement.FORM_NAME = Convert.ToString(e.NewValues["FORM_NAME"]);
                    accreditationRequirement.IS_REQUIRED = Convert.ToBoolean(e.NewValues["IS_REQUIRED"]);
                    await _accrRequirementsRepository.UpdateAsync(accreditationRequirement);
                    gvRequirements.JSProperties["cpGvRequirementsMessage"] = "Record successfully updated!";
                }
            }
            catch (Exception)
            {
                gvRequirements.JSProperties["cpGvRequirementsMessage"] = "Error occurred, please contact system administrator";
            }
            e.Cancel = true;
            gvRequirements.CancelEdit();
        }
    }
}
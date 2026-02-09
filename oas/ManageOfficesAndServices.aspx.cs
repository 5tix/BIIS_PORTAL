using BIIS_PORTAL.oas.Repositories;
using DevExpress.Web;
using Oas.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.oas
{
    public partial class ManageOfficesAndServices : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            gvOffices.DataBind();
            gvServices.DataBind();
        }

        protected async void gvOffices_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            try
            {
                Office office = await OfficeRepository.GetByOfficeIdAsync(Convert.ToString(e.OldValues["OFFICE_ID"]));
                if (office != null)
                {
                    office.LOCATION_CODE = Convert.ToString(e.NewValues["LOCATION_CODE"]);
                    office.OFFICE_NAME = Convert.ToString(e.NewValues["OFFICE_NAME"]);
                    office.ADDRESS = Convert.ToString(e.NewValues["ADDRESS"]);
                    office.MAX_BUSINESS_DAYS = Convert.ToInt32(e.NewValues["MAX_BUSINESS_DAYS"]);
                    await OfficeRepository.UpdateAsync(office);
                }
                gvOffices.JSProperties["cpResultMessage"] = "Record successfully updated!";

            }
            catch (Exception exception)
            {
                gvOffices.JSProperties["cpResultMessage"] = "Error occurred, please contact system administrator.";
            }
            e.Cancel = true;
            gvOffices.CancelEdit();
        }

        protected async void gvOffices_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            try
            {
                var model = new Office
                {
                    LOCATION_CODE = Convert.ToString(e.NewValues["LOCATION_CODE"]),
                    OFFICE_NAME = Convert.ToString(e.NewValues["OFFICE_NAME"]),
                    ADDRESS = Convert.ToString(e.NewValues["ADDRESS"]),
                    MAX_BUSINESS_DAYS = Convert.ToInt32(e.NewValues["MAX_BUSINESS_DAYS"])
                };
                await OfficeRepository.InsertAsync(model);
                gvOffices.JSProperties["cpResultMessage"] = "Record successfully inserted!";

            }
            catch (Exception exception)
            {
                gvOffices.JSProperties["cpResultMessage"] = "Error occurred, please contact system administrator.";
            }

            e.Cancel = true;
            gvOffices.CancelEdit();
        }

        protected async void gvServices_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            try
            {
                var model = new Service
                {
                    APPLIC_CODE = Convert.ToString(e.NewValues["APPLIC_CODE"]),
                    SERVICE_NAME = Convert.ToString(e.NewValues["SERVICE_NAME"]),
                    SERVICE_LOCATION = Convert.ToString(e.NewValues["SERVICE_LOCATION"]),
                };
                await ServiceRepository.InsertAsync(model);
                gvServices.JSProperties["cpResultMessage"] = "Record successfully inserted!";
            }
            catch (Exception exception)
            {
                gvServices.JSProperties["cpResultMessage"] = "Error occurred, please contact system administrator.";
            }
            e.Cancel = true;
            gvOffices.CancelEdit();
        }

        protected async void gvServices_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            try
            {
                Service service = await ServiceRepository.GetByServiceIdAsync(Convert.ToString(e.OldValues["SERVICE_ID"]));
                if (service != null)
                {
                    service.APPLIC_CODE = Convert.ToString(e.NewValues["APPLIC_CODE"]);
                    service.SERVICE_NAME = Convert.ToString(e.NewValues["SERVICE_NAME"]);
                    service.SERVICE_LOCATION = Convert.ToString(e.NewValues["SERVICE_LOCATION"]);
                    await ServiceRepository.UpdateAsync(service);
                }
                gvServices.JSProperties["cpResultMessage"] = "Record successfully updated!";
            }
            catch (Exception exception)
            {
                gvServices.JSProperties["cpResultMessage"] = "Error occurred, please contact system administrator.";
            }
            e.Cancel = true;
            gvOffices.CancelEdit();
        }

        protected void gvAssignedServices_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var gvAssignedServices = (ASPxGridView)sender;
            var officeId = Convert.ToString(gvAssignedServices.GetMasterRowKeyValue());
            gvAssignedServices.DataSource = Task.Run(async () => await OfficeServiceRepository.GetAllByOfficeIdAsync(officeId)).Result;
        }

        protected async void cpAssignService_Callback(object sender, CallbackEventArgsBase e)
        {
            try
            {
                var officeServices = new List<OfficeService>();
                int recordAdded = 0;
                foreach (var tbOfficeToken in Convert.ToString(tbOffice.Value).Split(','))
                {
                    foreach (var tbServiceToken in Convert.ToString(tbService.Value).Split(','))
                    {
                        foreach (var tbAccountType in Convert.ToString(tbAccountType.Value).Split(','))
                        {
                            var model = new OfficeService
                            {
                                OFFICE_ID = tbOfficeToken,
                                SERVICE_ID = tbServiceToken,
                                ACCOUNT_TYPE_ID = tbAccountType,
                                HAS_SPECIFIC_SLOTS = Convert.ToByte(cbSpecificSlots.Value)
                            };

                            bool isRecordExist = await OfficeServiceRepository.IsRecordExistAsync(model);

                            if (isRecordExist)
                                continue;

                            officeServices.Add(model);
                            recordAdded++;
                        }
                    }
                }

                await OfficeServiceRepository.BulkInsertAsync(officeServices);
                lblMessage.CssClass = "green-text";
                lblMessage.Text = $@"{recordAdded} record/s successfully inserted!";
            }
            catch (Exception exception)
            {
                lblMessage.CssClass = "red-text";
                lblMessage.Text = "Error has been occurred please contact the administrator";
            }

            lblMessage.ClientVisible = true;
        }

        protected async void gvOffices_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            try
            {
                await OfficeRepository.DeleteByOfficeIdAsync(Convert.ToString(e.Values["OFFICE_ID"]));
                gvServices.JSProperties["cpResultMessage"] = "Record successfully deleted!";
            }
            catch (Exception exception)
            {
                gvServices.JSProperties["cpResultMessage"] = "Error occurred, please contact system administrator.";
            }
            e.Cancel = true;
            gvOffices.CancelEdit();
        }

        protected async void gvServices_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            try
            {
                await ServiceRepository.DeleteByServiceIdAsync(Convert.ToString(e.Values["SERVICE_ID"]));
                gvServices.JSProperties["cpResultMessage"] = "Record successfully deleted!";
            }
            catch (Exception exception)
            {
                gvServices.JSProperties["cpResultMessage"] = "Error occurred, please contact system administrator.";
            }
            e.Cancel = true;
            gvOffices.CancelEdit();
        }

        protected async void gvAssignedServices_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            var gvAssignedServices = (ASPxGridView)sender;
            try
            {
                await OfficeServiceRepository.DeleteByIdAsync(Convert.ToString(e.Values["ID"]));
                gvAssignedServices.JSProperties["cpResultMessage"] = "Record successfully deleted!";
            }
            catch (Exception exception)
            {
                gvAssignedServices.JSProperties["cpResultMessage"] = "Error occurred, please contact system administrator.";
            }

            e.Cancel = true;
            gvAssignedServices.CancelEdit();
        }

        protected async void gvOffices_DataBinding(object sender, EventArgs e)
        {
            gvOffices.DataSource = await OfficeRepository.GetAllAsync();
        }

        protected async void gvServices_DataBinding(object sender, EventArgs e)
        {
            gvServices.DataSource = await ServiceRepository.GetAllAsync();
        }
    }
}
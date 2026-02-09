using BIIS_PORTAL.oas.Repositories;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.oas
{
    public partial class WalkInAppointments : System.Web.UI.Page
    {

        private async Task PopulateGridViewAsync()
        {
            gvWalkInAppointments.DataSource = await WalkInAppointmentsRepository.GetAllByAppointmentDateFromAndAppointmentDateToAsync(deFrom.Date, deTo.Date);
            gvWalkInAppointments.DataBind();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                var today = DateTime.Now;
                deFrom.Date = today;
                deTo.Date = today;
            }

            await PopulateGridViewAsync();
        }

        protected async void cpWalkInAppointment_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                switch (Convert.ToString(e.Parameter))
                {
                    case "Search":
                        await PopulateGridViewAsync();
                        break;
                }
            }
            catch (Exception)
            {
                cpWalkInAppointment.JSProperties["cpWalkInAppointmentMessage"] = "Your request could not be completed. Please try again later!";
            }
        }
    }
}
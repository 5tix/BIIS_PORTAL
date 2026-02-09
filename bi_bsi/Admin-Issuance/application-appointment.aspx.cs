using BIIS_PORTAL.bi_bsi.RequestCommand;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_bsi.Admin_Issuance
{
    public partial class application_appointment : System.Web.UI.Page
    {
        private static readonly BaseModel baseModel = new BaseModel();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        //E-SERVICES CALENDAR
        [WebMethod]
        public static string GetAppointments(string ServiceID)
        {
            string OfficeID = "7a76b81f-973b-4066-8186-1c37c5c09e94";
            var js = new JavaScriptSerializer();
            return js.Serialize(baseModel.GetAppointmentAsync(ServiceID, OfficeID).GetAwaiter().GetResult());
        }
    }
}
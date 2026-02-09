using BIIS_PORTAL.oas.Repositories;
using Oas.Domain.Models;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Threading.Tasks;
using System.Web.Http;

namespace BIIS_PORTAL.Controllers.Api
{
    public class AppointmentController : ApiController
    {

        [HttpGet]
        public async Task<IHttpActionResult> GetAllAppointmentsByOfficeIdServiceIdAndAccountTypeId(string officeId, string serviceId, string accountTypeId)
        {
            var appointments = new List<Appointment>();
            OfficeService officeService = await OfficeServiceRepository.GetByOfficeIdServiceIdAndAccountTypeIdAsync(officeId, serviceId, accountTypeId);

            if (officeService == null)
                return Ok(appointments);

            if (officeService.HAS_SPECIFIC_SLOTS == Oas.Domain.GlobalFields.NoYes.Yes)
            {
                appointments = await AppointmentRepository.GetAllByOfficeIdServiceIdAndAccountTypeIdAsync(officeId, serviceId, accountTypeId);
                return Ok(appointments);
            }

            appointments = await AppointmentRepository.GetAllByOfficeIdAndAccountTypeIdAsync(officeId, accountTypeId);
            return Ok(appointments);
        }
    }
}

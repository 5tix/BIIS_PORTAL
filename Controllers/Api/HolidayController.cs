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
    public class HolidayController : ApiController
    {

        public async Task<IHttpActionResult> GetAllByOfficeId(string officeId)
        {
            List<Holiday> holidays = await HolidayRepository.GetAllByOfficeIdAsync(officeId);
            return Ok(holidays);
        }
    }
}

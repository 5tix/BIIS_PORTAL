using BIIS_PORTAL.DAL.Interface.Common;
using BIIS_PORTAL.DAL.Models.BI_AR;
using BIIS_PORTAL.DAL.Repository.Common;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.DAL.Repository.BI_AR
{
    public class AnnualReportRepository : BaseRepository<ArisProfile>
    {
        public AnnualReportRepository(IUnitOfWork uow) : base(uow)
        {

        }
    }
}
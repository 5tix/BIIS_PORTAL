using BIIS_PORTAL.DAL.Interface.Common;
using BIIS_PORTAL.DAL.Models.BI_ARP;
using BIIS_PORTAL.DAL.Repository.Common;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.DAL.Repository.BI_ARP
{
    public class ProfileRepository : BaseRepository<Profile>
    {
        public ProfileRepository(IUnitOfWork uow) : base(uow)
        {
          
        }
    }
}
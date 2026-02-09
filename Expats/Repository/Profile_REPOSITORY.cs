using BIIS_PORTAL.Expats.Repository.Tables;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Expats.Repository
{
    public class Profile_REPOSITORY : BaseRepository<Profile>
    {
        public Profile_REPOSITORY(IUnitofWork uow) : base(uow)
        {

        }

    }


    public interface IProfile_REPOSITORY
    {
        Task<bool> AddAsync(Profile entity);
        Task<bool> DeleteAsync(Profile entity);
        Task<IEnumerable<Profile>> GetAllAsync();
        Task<Profile> GetByIdAsync(string Id);
        Task<bool> UpdateAsync(Profile entity);
    }
}
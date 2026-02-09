using Dapper;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.oas.Repositories
{
    public class UserRepository : BaseRepository
    {
        public static async Task<Oas.Domain.Models.User> GetByIdAsync(string id)
        {
            return await WithConnection(async connection =>
                await connection.QuerySingleOrDefaultAsync<Oas.Domain.Models.User>("SELECT * FROM USERS WHERE ID = :ID",
                    new { ID = id }));
        }


        public static async Task UpdateAsync(Oas.Domain.Models.User model)
        {
            await WithConnection(async connection =>
                await connection.ExecuteAsync(
                    "UPDATE USERS SET PASSWORD = :PASSWORD, IS_CONFIRMED = :IS_CONFIRMED WHERE ID = :ID", model));
        }

        public static async Task<List<Oas.Domain.Models.User>> GetAllAsync()
        {
            return await WithConnection(async connection =>
            {
                IEnumerable<Oas.Domain.Models.User> users = await connection.QueryAsync<Oas.Domain.Models.User, Oas.Domain.Models.ProfileInformation, Oas.Domain.Models.User>("SELECT * FROM USERS A INNER JOIN PROFILE_INFORMATION B ON A.ID = B.USER_ID WHERE A.IS_DELETED = 0",
                    (user, profileInformation) =>
                    {
                        user.ProfileInformation = profileInformation;
                        return user;
                    }, splitOn: "PROFILE_ID");
                return users.ToList();
            });
        }
    }
}
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.ojas.Repositories
{
    public class BaseRepository
    {
        protected static async Task<T> WithConnectionAsync<T>(Func<IDbConnection, Task<T>> getData, string connectionName = null, IDbConnection connection = null)
        {
            try
            {
                if (connection != null) return await getData(connection);

                using (connection =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["BI_OJAS_DB"].ConnectionString))
                {
                    return await getData(connection);
                }
            }
            catch (TimeoutException exception)
            {
                throw new Exception("WithConnection method experienced a database timeout \n" + exception.Message, exception);
            }
            catch (OracleException exception)
            {
                throw new Exception("WithConnection method experienced a database exception (not a timeout) \n" + exception.Message, exception);
            }
        }
    }
}
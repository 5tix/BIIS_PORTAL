using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;

namespace BIIS_PORTAL.bi_ims.Repositories
{
    public class BaseRepository
    {
        /// <summary>
        /// This method is responsible for ensuring that the connection is opened and closed safely and also ensures that we are always using an asynchronous connection.
        /// We open and close the connection with each method since SQL is going to manage our connection pooling and optimize this for us anyway
        /// We'll use a delegate here that matches a method that takes an argument of type IDbConnection and returns a Task of type T.
        /// </summary>
        /// <typeparam name="T"></typeparam>
        /// <param name="getData">Delegate that matches a method that takes an argument of type IDbConnection and returns a Task of type T</param>
        /// <returns>Task of type T - we'll be using this to build and execute our query</returns>
        protected static async Task<T> WithConnectionAsync<T>(Func<IDbConnection, Task<T>> getData, string connectionStringName = "BI_IMS")
        {
            try
            {
                using (IDbConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings[connectionStringName].ConnectionString))
                {
                    return await getData(connection);
                }
            }
            catch (OracleException exception)
            {
                throw new Exception("WithConnection() experienced a database exception (not a timeout)", exception);
            }
            catch (Exception exception)
            {
                throw new Exception("Exception has been occurred.", exception);
            }
        }
    }
}
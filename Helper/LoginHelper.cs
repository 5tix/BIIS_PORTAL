using Dapper;
using Microsoft.AspNet.Identity;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Helper
{
    public class LoginHelper
    {
        public static bool IsValidLoginCredentials(string username, string password)
        {
            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                var account = conn.QueryFirstOrDefault<dynamic>("SELECT * FROM USER_ACCOUNTS WHERE UPPER(USERNAME) = :USERNAME", new { USERNAME = username.ToUpper() });

                if (account == null)
                {
                    return false;
                }

                var ph = new PasswordHasher();
                PasswordVerificationResult phResult = ph.VerifyHashedPassword(account.PASSWORD, password);

                if (phResult == PasswordVerificationResult.Failed)
                {
                    return false;
                }
                else if (phResult == PasswordVerificationResult.SuccessRehashNeeded)
                {
                    return false;
                }

                return true;
               
            }
        }
    }
}
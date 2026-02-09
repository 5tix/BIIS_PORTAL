using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using BIIS_PORTAL.ecc_approval.Helper;
using Oracle.ManagedDataAccess.Client;
using RestSharp;

namespace BIIS_PORTAL.ecc.Helper
{
    public class cmn
    {
        ConnectionString Connstring = new ConnectionString();

        public string sinQuery(string query)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var cmd = new OracleCommand(query, conn))
                {
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var temp = dt.Rows[0][0].ToString();
                        return temp;
                    }
                    else return null;
                }
            }
        }

        
    }
}
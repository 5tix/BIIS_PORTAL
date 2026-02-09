using Dapper;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.Expats
{
    /// <summary>
    /// Summary description for GetBarangay
    /// </summary>
    public class GetBarangay : IHttpHandler
    {

        public void ProcessRequest(HttpContext context)
        {
           
            //string json = "";
            //object res;
            //using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_EXPATS"].ConnectionString))
            //{
            //    res = conn.Query<object>("SELECT \"LkPhBarangay\".\"Id\" AS BRGYID, UPPER(\"LkPhBarangay\".\"Barangay\") AS BRGY, \"LkPhBarangay\".\"CityMunicipalityId\" AS CITYID FROM \"LkPhBarangay\"  ORDER BY \"Barangay\"");
            //}

            //json = JsonConvert.SerializeObject(res);
            //context.Response.ContentType = "text/json";
            //context.Response.Write(json);
        }

        public bool IsReusable
        {
            get
            {
                return false;
            }
        }
    }
}
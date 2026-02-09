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
    /// Summary description for GetCities
    /// </summary>
    public class GetCities : IHttpHandler
    {

        public void ProcessRequest(HttpContext context)
        {
            //string json = "";
            //object res;
            //using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_EXPATS"].ConnectionString))
            //{
            //    res = conn.Query<object>("SELECT \"LkPhProvince\".\"Province\" as PROVINCE, \"LkPhCityMun\".\"Id\" as CITYID, \"LkPhCityMun\".\"CityMunicipality\" as CITY FROM \"LkPhProvince\"  INNER JOIN \"LkPhRegion\"  ON \"LkPhProvince\".\"RegionId\" = \"LkPhRegion\".\"Id\"  INNER JOIN \"LkPhCityMun\" ON \"LkPhCityMun\".\"ProvinceId\" = \"LkPhProvince\".\"Id\" ORDER BY \"LkPhCityMun\".\"CityMunicipality\"");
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
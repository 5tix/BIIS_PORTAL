using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using Dapper;
using System.Net.NetworkInformation;
using System.Net;
using System.IO;

namespace BIIS_PORTAL.pms.cls
{
    public class ProjConnection
    {
        public static OracleConnection GetConnectionPMSStatic()
        {
            //CONNECTION STRING FOR THE PROGRAM
            String connection = ConfigurationManager.ConnectionStrings["BI_MISD_PMS"].ToString();
            return new OracleConnection(connection);
        }

        public OracleConnection GetConnectionPMS()
        {
            //BI_VAIS_2_OracleDataAccessClient
            String connection = ConfigurationManager.ConnectionStrings["BI_MISD_PMS"].ToString();

            return new OracleConnection(connection);
        }
    }
}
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


namespace BIIS_PORTAL.E_Learning.cls
{
    public class ELConnection
    {
        public static OracleConnection GetConnectionEL_Static()
        {
            //CONNECTION STRING FOR THE PROGRAM
            String connection = ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ToString();
            return new OracleConnection(connection);
        }

        public OracleConnection GetConnectionEL()
        {
            //BI_VAIS_2_OracleDataAccessClient
            String connection = ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ToString();
            return new OracleConnection(connection);
        }
    }
}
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

namespace BIIS_PORTAL.annualreport.models
{
    public class EvaluationClass
    {
        public string URI_IcardAnnual = "http://172.15.0.128/icard-api/annual/";
        public string URI_Icard_GetInfo = "http://172.15.0.128/icard-api/annual/get_info?ACRNO=";
        public string URI_Icard_GetARLists = "http://172.15.0.128/icard-api/annual/get_ar_list?ACRNO=";
        public string URI_Icard_LoadNotes = "http://172.15.0.128/icard-api/annual/load_notes?ACRNO=";

        public static  OracleConnection GetConnectionVAIS2()
        {
            String connection = ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ToString();
            return new OracleConnection(connection);
        }

        public static OracleConnection GetConnection_Annrep_mastercq()
        {
            String connection = ConfigurationManager.ConnectionStrings["Annrep_mastercq_OracleDataAccessClient"].ToString();
            return new OracleConnection(connection);
        }

        public OracleConnection GetConnection()
        {
            String connection = ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ToString();
            return new OracleConnection(connection);
        }

        public string GetWR(string uri)
        {
            try
            {
                Ping myPing = new Ping();
                PingReply reply = myPing.Send("172.15.0.128", 1000);
                if (reply.Status == IPStatus.Success)
                {
                    HttpWebRequest request = (HttpWebRequest)WebRequest.Create(uri);
                    request.AutomaticDecompression = DecompressionMethods.GZip | DecompressionMethods.Deflate;

                    using (HttpWebResponse response = (HttpWebResponse)request.GetResponse())
                    using (Stream stream = response.GetResponseStream())
                    using (StreamReader reader = new StreamReader(stream))
                    {
                        return reader.ReadToEnd();
                    }
                }
                else
                {
                    return null;
                }
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        public string sinQuery(string query)
        {
            using (var connection = GetConnectionVAIS2())
            {
                connection.Open();
                var tempResult = connection.ExecuteScalar(query);
                connection.Close();
                return Convert.ToString(tempResult);
            }
        }

        public int CalculateAge(DateTime birthDay)
        {
            int years = DateTime.Now.Year - birthDay.Year;

            if ((birthDay.Month > DateTime.Now.Month) || (birthDay.Month == DateTime.Now.Month && birthDay.Day > DateTime.Now.Day))
                years--;

            return years;
        }

        public string GetFullnameSubstring(string strFullname)
        {
            string noSpaceFullname = strFullname.Replace(" ", "");
            int endLnameIndex = noSpaceFullname.IndexOf(",");
            string strLname = noSpaceFullname.Substring(0, endLnameIndex);
            string strFirstLetterName = noSpaceFullname.Substring(endLnameIndex + 1, 1);
            return strLname + strFirstLetterName;
        }

    }
}
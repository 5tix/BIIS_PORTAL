using Newtonsoft.Json.Linq;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.NetworkInformation;
using System.Web;
using static BIIS_PORTAL.annualreport.models.CashierModel;

namespace BIIS_PORTAL.annualreport.models
{
    public class CashierClass
    {
        public string removeCurrentYear(string inputYears)
        {
            string yearsNoSpace = inputYears.Replace(", ", ",");
            string[] years = yearsNoSpace.Split(',');
            string newYears = "";
            foreach (var x in years)
            {
                if (x != DateTime.Now.Year.ToString() && x != "")
                {
                    newYears = String.Format("{0}{1}{2}", newYears, x, ", ");
                }
            }
            return newYears;
        }


        public string getNewOR(string locationCode, string tellerCode)
        {
            //yy + userLocCode + appCode + currentSequence + GenerateCheckDigit(string.Concat(yy + userLocCode + currentSequence));
            string newID = "";
            string dateForID = DateTime.Now.ToString("yy");
            string appCode = "086";
            string idFormat = string.Format("M{0}{1}{2}{3}{4}", dateForID, locationCode, appCode, tellerCode, '%');

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT MAX(OR_ID) FROM APPS WHERE OR_ID LIKE :OR_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("OR_ID", idFormat);

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader.IsDBNull(0))
                            {
                                newID = string.Format("M{0}{1}{2}{3}{4}", dateForID, locationCode, appCode, tellerCode, "00001");
                            }
                            else
                            {
                                string sID = dbReader[0].ToString().Substring(12, 5);
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = string.Format("M{0}{1}{2}{3}{4}", dateForID, locationCode, appCode, tellerCode, iID.ToString("D5"));
                            }
                        }
                    }
                    dbConnect.Close();
                }
            }
            return newID;
        }

        public string getNewEOR(string locationCode, string tellerCode)
        {
            //yy + userLocCode + appCode + currentSequence + GenerateCheckDigit(string.Concat(yy + userLocCode + currentSequence));
            string newID = "";
            string dateForID = DateTime.Now.ToString("yy");
            string appCode = "086";
            string idFormat = string.Format("E{0}{1}{2}{3}{4}", dateForID, locationCode, appCode, tellerCode, '%');

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT MAX(EOR_ID) FROM APPS WHERE EOR_ID LIKE :EOR_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("EOR_ID", idFormat);

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader.IsDBNull(0))
                            {
                                newID = string.Format("E{0}{1}{2}{3}{4}", dateForID, locationCode, appCode, tellerCode, "00001");
                            }
                            else
                            {
                                string sID = dbReader[0].ToString().Substring(12, 5);
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = string.Format("E{0}{1}{2}{3}{4}", dateForID, locationCode, appCode, tellerCode, iID.ToString("D5"));
                            }
                        }
                    }
                    dbConnect.Close();
                }
            }
            return newID;
        }

        public bool checkIfPaid(string applicID)
        {
            bool ispaid = false;
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT STATUS FROM APPS WHERE STATUS = '9' AND ID = :APP_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("APP_ID", applicID);

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader.IsDBNull(0))
                            {
                                ispaid = false;
                            }
                            else
                            {
                                ispaid = true;
                            }
                        }
                    }
                    dbConnect.Close();
                }
            }
            return ispaid;
        }

        #region ICARD CODES
        public string GetWR(string uri)
        {
            try
            {
                Ping myPing = new Ping();
                PingReply reply = myPing.Send("172.15.0.127", 1000);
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

        public bool insertToDatatrail(iCardApplication appdata)
        {
            string tempParam = "process_ar?ACRNO=" + appdata.iCardNo + "&MORNO=" + appdata.mOrNo + "&EORNO=" + appdata.eOrno + "&OFFICER=" + appdata.assessorName + "&LOCATIONID=" + appdata.assessorLocation + "&rpt_YEAR=" + appdata.year + "&REMARKS=" + "n/a";
            //string tempParam = "process_ar?ACRNO=" + appdata.iCardNo + "&MORNO=" + "EXEMPTED" + "&EORNO=" + "EXEMPTED" + "&OFFICER=" + "TEST" + "&LOCATIONID=" + appdata.assessorLocation + "&rpt_YEAR=" + appdata.year + "&REMARKS=" + "n/a";
            string apiUrl = String.Format("http://172.15.0.127/icard-api/annual/{0}", tempParam);
            if (callDatatrailAPI(apiUrl))
            {
                return true;
            }
            else
            {
                return false;
            }
        }

        public bool cancelFromDatatrail(iCardApplication appdata)
        {
            string tempParam = "cancel_receipt?ACRNO=" + appdata.iCardNo + "&MORNO=" + appdata.mOrNo + "&OFFICER=" + appdata.tellerName + "&REMARKS=" + "Failed during payment. (System auto-cancel)";
            //string tempParam = "cancel_receipt?ACRNO=" + appdata.iCardNo + "&MORNO=" + appdata.mOrNo + "&OFFICER=" + appdata.tellerName + "&REMARKS=" + "Failed during payment. (System auto-cancel)";
            string apiUrl = String.Format("http://172.15.0.127/icard-api/annual/{0}", tempParam);
            if (callDatatrailAPI(apiUrl))
            {
                return true;
            }
            else
            {
                return false;
            }
        }

        private bool callDatatrailAPI(string url)
        {
            string tempJsonResp = GetWR(url);

            if (tempJsonResp != null)
            {
                if (tempJsonResp.Contains("SUCCESS") == true)
                {
                    //ANNUAL REPORT SUCCESSFULLY SAVED;
                    return true;
                }
                else
                {
                    //ERROR SAVING TO DATATRAIL API;
                    return false;
                }
            }
            else
            {
                //ERROR SAVING TO DATATRAIL API;
                return false;
            }
        }
        #endregion
    }
}
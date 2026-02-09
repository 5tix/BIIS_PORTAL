using Newtonsoft.Json.Linq;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Net;
using System.Net.NetworkInformation;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class reprint_or : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cbpgeticardname_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string tellername = hftransdetails["teller"].ToString();
            string[] splitname = tellername.Split(',');
            hftransdetails["teller"] = string.Format("{0}{1}", splitname[0], splitname[1].Substring(1, 1));

            string assessor = hftransdetails["assessor"].ToString();
            string[] splitname2 = assessor.Split(',');
            hftransdetails["assessor"] = string.Format("{0}{1}", splitname2[0], splitname2[1].Substring(1, 1));

            getIcardDetails(hftransdetails["icard"].ToString());
        }

        #region ICARD CODES
        public Boolean getIcardDetails(string icardno)
        {
            //TEST
            //cbPanelAction.Value = "200";
            //return true;
            string icardurl = String.Format("http://172.15.0.128/icard-api/annual/get_info?ACRNO={0}", icardno);
            string tempJsonResp = GetWR(icardurl);

            if (tempJsonResp != null)
            {
                //check if response contains error word
                if (tempJsonResp.Contains("Error") == false)
                {
                    try
                    {
                        dynamic data = JObject.Parse(tempJsonResp);
                        string test = data.FULLNAME;
                        hftransdetails["payor"] = test;
                        return true;
                    }
                    catch (Exception ex)
                    {
                        //cbPanelAction.Value = "400"; //ERROR
                        return false;
                    }
                }
                else
                {
                    //cbPanelAction.Value = "404"; //DATA NOT FOUND
                    return false;
                }
            }
            else
            {
                //cbPanelAction.Value = "400"; //ERROR
                return false;
            }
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
        #endregion
    }
}
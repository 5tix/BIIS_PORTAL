using DevExpress.Web;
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
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class applic_details : System.Web.UI.Page
    {

        string globalapplicid = null;
        string globalrefno = null;
        string globalopsno = null;
        string globalassessor = null;
        string globalprofileid = null;
        string globaltransid = null;
        string globalicardno = null;
        string globalpaymentyears = null;
        int globalhasexpress = 0;
        int globalhasmisc = 0;

        string userid = null;
        string userfullname = null;
        string orno = null;
        string eorno = null;
        string user_loc_code = null;
        string user_teller_code = null;
        protected void Page_Load(object sender, EventArgs e)
        {
            string[] values = Session["ARIS_CASH_VAL"] as string[];
            //user info
            userid = Session["USER_ID"].ToString();
            userfullname = Session["FULLNAME"].ToString();
            user_loc_code = Session["USER_LOC_CODE"].ToString();
            user_teller_code = Session["USER_ARIS_TELLER_CODE"].ToString();

            //client info
            globalapplicid = values[0];
            globalrefno = values[1];
            globalopsno = values[2];

            globalassessor = values[3];
            string[] splitname2 = globalassessor.Split(',');
            globalassessor = string.Format("{0}{1}", splitname2[0], splitname2[1].Substring(1, 1));

            globalprofileid = values[4];
            globaltransid = values[5];
            globalicardno = values[6];
            globalicardno = globalicardno.Replace(" ", "");
            globalpaymentyears = String.Format("{0}{1}", removethisyear(values[7]), DateTime.Now.Year.ToString());
            //globalpaymentyears = String.Format("{0}{1}", values[7], DateTime.Now.Year.ToString());
            sqlitemdetails.SelectParameters["APP_ID"].DefaultValue = globalapplicid;
            hfappdata["applicid"] = globalapplicid;
            globalhasexpress = Convert.ToInt32(values[8]);
            globalhasmisc = Convert.ToInt32(values[9]);

            lblofficename.Text = Session["USER_LOC_NAME"].ToString();
            lbltellercode.Text = "TELLER CODE: " + Session["USER_ARIS_TELLER_CODE"].ToString();

            lblapplicid.Text = "Applic No:  " + globalapplicid;
            lblopsno.Text = "OPS No:  " + globalopsno;
            lblrefno.Text = "Reference No:  " + globalrefno;
            tbicard.Text = globalicardno;
            tbyears.Text = globalpaymentyears;

            getIcardDetails(globalicardno);
        }

        private string removethisyear(string tempyears)
        {
            string ynospace = tempyears.Replace(", ", ",");
            string[] years = ynospace.Split(',');
            string newyears = "";
            foreach (var tyears in years)
            {
                if (tyears != DateTime.Now.Year.ToString() && tyears != "")
                {
                    newyears = String.Format("{0}{1}", newyears, tyears);
                    newyears = String.Format("{0}{1}", newyears, ", ");
                }
            }
            return newyears;
        }

        protected void cbpispaid_Callback(object sender, CallbackEventArgsBase e)
        {
            if (ispaidstat())
            {
                hfispaid["ispaid"] = "1";
            }
            else
            {
                hfispaid["ispaid"] = "0";
            }
        }

        protected void cbpupdatestatus_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            ASPxSummaryItem summaryItem = gvfees.TotalSummary.First(i => i.Tag == "TOTAL");
            hfappdata["success"] = "0";
            bool isdtsuccess = false;
            try
            {
                string[] splitname = userfullname.Split(',');
                string usernameformat = string.Format("{0}{1}", splitname[0], splitname[1].Substring(1, 1));

                if (globalhasmisc >= 1)
                {
                    orno = getNewOR();
                }
                if (globalhasexpress >= 1)
                {
                    eorno = getNewEOR();
                }
                string dbCommandString = null;
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        //update apps data
                        if (globalhasexpress < 1)
                        {
                            dbCommandString = "UPDATE APPS SET STATUS = '9', OR_ID = :OR_ID WHERE ID = :APPID";
                            using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                            {

                                dbCommand.Parameters.Add("OR_ID", orno);
                                dbCommand.Parameters.Add("APPID", globalapplicid);

                                dbCommand.ExecuteNonQuery();
                            }
                        }
                        else if (globalhasexpress >= 1)
                        {
                            dbCommandString = "UPDATE APPS SET STATUS = '9', OR_ID = :OR_ID, EOR_ID = :EOR_ID WHERE ID = :APPID";
                            using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                            {

                                dbCommand.Parameters.Add("OR_ID", orno);
                                dbCommand.Parameters.Add("EOR_ID", eorno);
                                dbCommand.Parameters.Add("APPID", globalapplicid);

                                dbCommand.ExecuteNonQuery();
                            }
                        }
                        //update app_fees data
                        dbCommandString = "UPDATE APP_FEES SET STATUS = 'PAID' WHERE APP_ID = :APPID AND STATUS IS NULL";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APPID", globalapplicid);

                            dbCommand.ExecuteNonQuery();
                        }
                        //update app_registration data
                        dbCommandString = "UPDATE ARIS_REGISTRATIONS SET STATUS = '9' WHERE ID = :PROFILE_ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("PROFILE_ID", globalprofileid);

                            dbCommand.ExecuteNonQuery();
                        }
                        //update aris_details data
                        dbCommandString = "UPDATE ARIS_DETAILS SET OR_BY = :OR_BY, OR_BY_USERNAME = :OR_BY_USERNAME, OR_BY_FULLNAME = :OR_BY_FULLNAME, OR_DATE = :OR_DATE, PAYOR_FULLNAME = :PAYOR_FULLNAME WHERE APP_ID = :APPID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("OR_BY", Session["USER_ID"]);
                            dbCommand.Parameters.Add("OR_BY_USERNAME", Session["USERNAME"]);
                            dbCommand.Parameters.Add("OR_BY_FULLNAME", Session["FULLNAME"]);
                            dbCommand.Parameters.Add("OR_DATE", DateTime.Now);
                            dbCommand.Parameters.Add("PAYOR_FULLNAME", tbfullname.Text);
                            dbCommand.Parameters.Add("APPID", globalapplicid);

                            dbCommand.ExecuteNonQuery();
                        }
                        //insert apps_action data
                        dbCommandString = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APP_ID", globalapplicid);
                            dbCommand.Parameters.Add("USER_ID", userid);
                            dbCommand.Parameters.Add("USER_FULLNAME", userfullname);
                            dbCommand.Parameters.Add("ACT_TAKEN", "ISSUED OFFICIAL RECEIPT (OR)");
                            dbCommand.Parameters.Add("REMARKS", String.Format("OR No.:{0} EOR No.:{1}", orno, eorno));
                            dbCommand.Parameters.Add("CREATED_BY", userid);

                            dbCommand.ExecuteNonQuery();
                        }

                        //update eservices.actions data
                        dbCommandString = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = '10' WHERE TRANSACTION_ID = :TRANSACTION_ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("TRANSACTION_ID", globaltransid);

                            dbCommand.ExecuteNonQuery();
                        }
                        //insert aris_payments data
                        if (globalpaymentyears.Length > 1)
                        {
                            string ynospace = globalpaymentyears.Replace(", ", ",");
                            string[] years = ynospace.Split(',');

                            foreach (var vyears in years)
                            {
                                dbCommandString = "INSERT INTO ARIS_PAYMENTS (APPLIC_ID, ICARD_NO, LOC_CODE, YEAR, TYPE, OR_NO, OFFICER_ID, OFFICER_FULLNAME, REMARKS) VALUES (:APPLIC_ID, :ICARD_NO, :LOC_CODE, :YEAR, :TYPE, :OR_NO, :OFFICER_ID, :OFFICER_FULLNAME, :REMARKS)";
                                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                                {
                                    dbCommand.Parameters.Add("APPLIC_ID", globalapplicid);
                                    dbCommand.Parameters.Add("ICARD_NO", globalicardno);
                                    dbCommand.Parameters.Add("LOC_CODE", user_loc_code);
                                    dbCommand.Parameters.Add("YEAR", vyears);
                                    dbCommand.Parameters.Add("TYPE", "NORMAL");
                                    dbCommand.Parameters.Add("OR_NO", orno);
                                    dbCommand.Parameters.Add("OFFICER_ID", userid);
                                    dbCommand.Parameters.Add("OFFICER_FULLNAME", userfullname);
                                    dbCommand.Parameters.Add("REMARKS", "");

                                    dbCommand.ExecuteNonQuery();
                                }
                            }
                            if (insertdt.Text == "true")
                            {
                                foreach (var vyears in years)
                                {
                                    isdtsuccess = inserttodatatrail(globalicardno, orno, eorno, globalassessor, user_loc_code, vyears, "na");
                                }
                            }
                            else
                            {
                                isdtsuccess = true;
                            }
                        }

                        if (isdtsuccess)
                        {
                            transQuery.Commit();
                            hfappdata["success"] = "1";
                        }
                        else
                        {
                            hfappdata["success"] = "2";
                        }
                    }
                    dbConnect.Close();
                }
                hfappdata["orno"] = orno;
                hfappdata["eorno"] = eorno;
                hfappdata["payor"] = tbfullname.Text;
                hfappdata["opsno"] = globalopsno;
                hfappdata["assessor"] = globalassessor;
                hfappdata["total"] = gvfees.GetTotalSummaryValue(summaryItem).ToString();
                hfappdata["hasexp"] = globalhasexpress;
                hfappdata["hasmisc"] = globalhasmisc;
                hfappdata["teller"] = usernameformat;
            }
            catch (Exception exex)
            {

            }
        }

        private bool ispaidstat()
        {
            bool ispaid = false;
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT STATUS FROM APPS WHERE STATUS = '9' AND ID = :APP_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("APP_ID", globalapplicid);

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

        private string getNewOR()
        {
            //yy + userLocCode + appCode + currentSequence + GenerateCheckDigit(string.Concat(yy + userLocCode + currentSequence));
            string newID = "";
            string dateForID = DateTime.Now.ToString("yy");
            string appCode = "086";
            string idFormat = string.Format("M{0}{1}{2}{3}{4}", dateForID, user_loc_code, appCode, user_teller_code, '%');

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
                                newID = string.Format("M{0}{1}{2}{3}{4}", dateForID, user_loc_code, appCode, user_teller_code, "00001");
                            }
                            else
                            {
                                string sID = dbReader[0].ToString().Substring(12, 5);
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = string.Format("M{0}{1}{2}{3}{4}", dateForID, user_loc_code, appCode, user_teller_code, iID.ToString("D5"));
                            }
                        }
                    }
                    dbConnect.Close();
                }
            }
            return newID;
        }

        private string getNewEOR()
        {
            //yy + userLocCode + appCode + currentSequence + GenerateCheckDigit(string.Concat(yy + userLocCode + currentSequence));
            string newID = "";
            string dateForID = DateTime.Now.ToString("yy");
            string appCode = "086";
            string idFormat = string.Format("E{0}{1}{2}{3}{4}", dateForID, user_loc_code, appCode, user_teller_code, '%');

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
                                newID = string.Format("E{0}{1}{2}{3}{4}", dateForID, user_loc_code, appCode, user_teller_code, "00001");
                            }
                            else
                            {
                                string sID = dbReader[0].ToString().Substring(12, 5);
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = string.Format("E{0}{1}{2}{3}{4}", dateForID, user_loc_code, appCode, user_teller_code, iID.ToString("D5"));
                            }
                        }
                    }
                    dbConnect.Close();
                }
            }
            return newID;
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
                        tbfullname.Text = data.FULLNAME;
                        tbdob.Text = data.BIRTHDATE;
                        tbsex.Text = data.GENDER;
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

        private bool inserttodatatrail(string icardno, string orno, string eorno, string user_name, string user_loc, string year, string remarks)
        {
            string tempParam = "process_ar?ACRNO=" + icardno + "&MORNO=" + orno + "&EORNO=" + eorno + "&OFFICER=" + user_name + "&LOCATIONID=" + user_loc + "&rpt_YEAR=" + year + "&REMARKS=" + remarks;
            string icardurl = String.Format("http://172.15.0.128/icard-api/annual/{0}", tempParam);
            string tempJsonResp = GetWR(icardurl);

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
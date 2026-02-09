using BIIS_PORTAL.annualreport.models;
using DevExpress.Web;
using Newtonsoft.Json;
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
using static BIIS_PORTAL.annualreport.models.CashierModel;

namespace BIIS_PORTAL.annualreport
{
    public partial class cashier : System.Web.UI.Page
    {
        CashierClass cc = new CashierClass();
        Cashier cashierdetails = new Cashier();
        ClientApplication appdetails = new ClientApplication();
        iCardApplication icardapi = new iCardApplication();

        protected void Page_Load(object sender, EventArgs e)
        {
            pcmain.ActiveTabIndex = 0;
            if (Session["USER_LOC_CODE"] == null || Session["USER_ARIS_TELLER_CODE"] == null)
            {
                //lblofficename.Text = "MAIN OFFICE";
                //lbltellercode.Text = "TELLER CODE: " + "004";
                //sqlmainlist.SelectParameters["OFFLOC_ID"].DefaultValue = "101";
                //cashierdetails.userID = "40B88D6566544755B2D3CC2E8A43B7B0";
                //cashierdetails.fullName = "ABERDE, ALBERT B.";
                //cashierdetails.locationCode = "101";
                //cashierdetails.tellerCode = "004";


                if (Session["USER_LOC_CODE"] == null)
                {
                    lblofficename.Text = "No Office Location.";
                }
                if (Session["USER_ARIS_TELLER_CODE"] == null)
                {
                    lbltellercode.Text = "No Teller Code.";
                }
                try
                {
                    if (hfvalues["iscallback"].ToString() == "true")
                    {
                        getrowvalues();
                    }
                }
                catch (Exception ex)
                {

                }
            }
            else
            {
                lblofficename.Text = Session["USER_LOC_NAME"].ToString();
                lbltellercode.Text = "TELLER CODE: " + Session["USER_ARIS_TELLER_CODE"].ToString();
                sqlmainlist.SelectParameters["OFFLOC_ID"].DefaultValue = Session["USER_LOC_CODE"].ToString();
                cashierdetails.userID = Session["USER_ID"].ToString();
                cashierdetails.fullName = Session["FULLNAME"].ToString();
                cashierdetails.locationCode = Session["USER_LOC_CODE"].ToString();
                cashierdetails.tellerCode = Session["USER_ARIS_TELLER_CODE"].ToString();

                sqlmainlist.SelectParameters["SPARAM"].DefaultValue = searchTB.Text;
                gvmainlist.DataBind();
                try
                {
                    if (hfvalues["iscallback"].ToString() == "true")
                    {
                        getrowvalues();
                    }
                }
                catch (Exception ex)
                {

                }
            }
        }

        private void getrowvalues()
        {
            string isotherops = hfvalues["isotherops"].ToString();
            string paymentyears = null;
            if (hfvalues["paymentyears"] != null)
            {
                paymentyears = hfvalues["paymentyears"].ToString();
            }
            else
            {
                paymentyears = "";
            }
            appdetails.applicID = hfvalues["applicid"].ToString();
            appdetails.referenceNo = hfvalues["refno"].ToString();
            appdetails.opsNo = hfvalues["opsno"].ToString();
            appdetails.fullName = hfvalues["opsby"].ToString();
            appdetails.profileID = hfvalues["profileid"].ToString();
            appdetails.transactionID = hfvalues["oltransno"].ToString();
            appdetails.icardNo = hfvalues["icardno"].ToString().Replace(" ", "");
            if (isotherops == "0")
            {
                appdetails.paymentYears = String.Format("{0}{1}", cc.removeCurrentYear(paymentyears), DateTime.Now.Year.ToString());
            }
            else
            {
                appdetails.paymentYears = String.Format("{0}", cc.removeCurrentYear(paymentyears));
                appdetails.paymentYears = appdetails.paymentYears.Substring(0, appdetails.paymentYears.Length - 2);
            }
            appdetails.hasExpress = Convert.ToInt32(hfvalues["hasexpr"].ToString());
            appdetails.hasMisc = Convert.ToInt32(hfvalues["hasmisc"].ToString());

            sqlitemdetails.SelectParameters["APP_ID"].DefaultValue = appdetails.applicID;
            hfappdata["applicid"] = appdetails.applicID;

            lblapplicid.Text = "Applic No:  " + appdetails.applicID;
            lblopsno.Text = "OPS No:  " + appdetails.opsNo;
            lblrefno.Text = "Reference No:  " + appdetails.referenceNo;
            tbicard.Text = appdetails.icardNo;
            tbyears.Text = appdetails.paymentYears;

            getIcardDetails(appdetails.icardNo);

        }

        protected void cbpispaid_Callback(object sender, CallbackEventArgsBase e)
        {
            if (cc.checkIfPaid(appdetails.applicID))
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
            string dbCommandString = null;
            string ynospace = appdetails.paymentYears.Replace(", ", ",");
            string[] years = ynospace.Split(',');
            int dtyearsfailcount = 0;
            hfappdata["success"] = "1";
            hfappdata["failyear"] = "";
            try
            {
                //get new or and mor
                if (appdetails.hasMisc >= 1)
                {
                    appdetails.orNumber = cc.getNewOR(cashierdetails.locationCode, cashierdetails.tellerCode);
                }
                if (appdetails.hasExpress >= 1)
                {
                    appdetails.expressNumber = cc.getNewEOR(cashierdetails.locationCode, cashierdetails.tellerCode);
                }
                //insert all data
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        //update apps data
                        if (appdetails.hasExpress < 1)
                        {
                            dbCommandString = "UPDATE APPS SET STATUS = '9', OR_ID = :OR_ID WHERE ID = :APPID";
                            using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                            {

                                dbCommand.Parameters.Add("OR_ID", appdetails.orNumber);
                                dbCommand.Parameters.Add("APPID", appdetails.applicID);
                                dbCommand.ExecuteNonQuery();
                            }
                        }
                        else if (appdetails.hasExpress >= 1)
                        {
                            dbCommandString = "UPDATE APPS SET STATUS = '9', OR_ID = :OR_ID, EOR_ID = :EOR_ID WHERE ID = :APPID";
                            using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                            {

                                dbCommand.Parameters.Add("OR_ID", appdetails.orNumber);
                                dbCommand.Parameters.Add("EOR_ID", appdetails.expressNumber);
                                dbCommand.Parameters.Add("APPID", appdetails.applicID);
                                dbCommand.ExecuteNonQuery();
                            }
                        }
                        //update app_fees data
                        dbCommandString = "UPDATE APP_FEES SET STATUS = 'PAID' WHERE APP_ID = :APPID AND STATUS IS NULL";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APPID", appdetails.applicID);
                            dbCommand.ExecuteNonQuery();
                        }
                        //update app_registration data
                        dbCommandString = "UPDATE ARIS_REGISTRATIONS SET STATUS = '9' WHERE ID = :PROFILE_ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("PROFILE_ID", appdetails.profileID);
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
                            dbCommand.Parameters.Add("APPID", appdetails.applicID);
                            dbCommand.ExecuteNonQuery();
                        }
                        //insert apps_action data
                        dbCommandString = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APP_ID", appdetails.applicID);
                            dbCommand.Parameters.Add("USER_ID", cashierdetails.userID);
                            dbCommand.Parameters.Add("USER_FULLNAME", cashierdetails.fullName);
                            dbCommand.Parameters.Add("ACT_TAKEN", "ISSUED OFFICIAL RECEIPT (OR)");
                            dbCommand.Parameters.Add("REMARKS", String.Format("OR No.:{0} EOR No.:{1}", appdetails.orNumber, appdetails.expressNumber));
                            dbCommand.Parameters.Add("CREATED_BY", cashierdetails.userID);
                            dbCommand.ExecuteNonQuery();
                        }
                        //update eservices.actions data
                        dbCommandString = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = '10' WHERE TRANSACTION_ID = :TRANSACTION_ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("TRANSACTION_ID", appdetails.transactionID);

                            dbCommand.ExecuteNonQuery();
                        }
                        //insert loop
                        foreach (var vyears in years)
                        {
                            //insert aris_payments data
                            dbCommandString = "INSERT INTO ARIS_PAYMENTS (APPLIC_ID, ICARD_NO, LOC_CODE, YEAR, TYPE, OR_NO, OFFICER_ID, OFFICER_FULLNAME, REMARKS) VALUES (:APPLIC_ID, :ICARD_NO, :LOC_CODE, :YEAR, :TYPE, :OR_NO, :OFFICER_ID, :OFFICER_FULLNAME, :REMARKS)";
                            using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                            {
                                dbCommand.Parameters.Add("APPLIC_ID", appdetails.applicID);
                                dbCommand.Parameters.Add("ICARD_NO", appdetails.icardNo);
                                dbCommand.Parameters.Add("LOC_CODE", cashierdetails.locationCode);
                                dbCommand.Parameters.Add("YEAR", vyears);
                                dbCommand.Parameters.Add("TYPE", "NORMAL");
                                dbCommand.Parameters.Add("OR_NO", appdetails.orNumber);
                                dbCommand.Parameters.Add("OFFICER_ID", cashierdetails.userID);
                                dbCommand.Parameters.Add("OFFICER_FULLNAME", cashierdetails.fullName);
                                dbCommand.Parameters.Add("REMARKS", "");
                                dbCommand.ExecuteNonQuery();
                            }
                            //datatrail api class values
                            icardapi.iCardNo = appdetails.icardNo;
                            icardapi.mOrNo = appdetails.orNumber;
                            icardapi.eOrno = appdetails.expressNumber;
                            icardapi.assessorName = appdetails.nameFormatted;
                            icardapi.assessorLocation = cashierdetails.locationCode;
                            icardapi.tellerName = cashierdetails.nameFormatted;
                            icardapi.year = vyears;
                            icardapi.remarks = "na";
                            //insert datatrail api logs
                            if (!icardAPILogs())
                            {
                                dtyearsfailcount++;
                                hfappdata["failyear"] = vyears + " " + hfappdata["failyear"].ToString();
                            }
                        }
                        if (dtyearsfailcount < 1)
                        {
                            transQuery.Commit();
                            hfappdata["orno"] = appdetails.orNumber;
                            hfappdata["eorno"] = appdetails.expressNumber;
                            hfappdata["payor"] = tbfullname.Text;
                            hfappdata["opsno"] = appdetails.opsNo;
                            hfappdata["assessor"] = appdetails.nameFormatted;
                            hfappdata["total"] = gvfees.GetTotalSummaryValue(summaryItem).ToString();
                            hfappdata["hasexp"] = appdetails.hasExpress;
                            hfappdata["hasmisc"] = appdetails.hasMisc;
                            hfappdata["teller"] = cashierdetails.nameFormatted;
                            hfappdata["success"] = "0"; //all insert success
                        }
                        else
                        {
                            hfappdata["failyear"] = hfappdata["failyear"].ToString().Substring(0, hfappdata["failyear"].ToString().Length-1);
                            hfappdata["success"] = "2"; //failed inserting to datatrail
                            cc.cancelFromDatatrail(icardapi);
                        }
                    }
                    dbConnect.Close();
                }
            }
            catch (Exception exex)
            {
                cc.cancelFromDatatrail(icardapi);
            }
        }

        public Boolean icardAPILogs()
        {
            string apistatus;
            string dbCommandString;
            if (cc.insertToDatatrail(icardapi))
            {
                apistatus = "SUCCESS";
            }
            else
            {
                apistatus = "FAILED";
            }
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
            {
                
                dbConnect.Open();
                using (var transQuery = dbConnect.BeginTransaction())
                {
                    dbCommandString = "INSERT INTO ARIS_ICARD_LOGS (APP_ID, OR_NO, DETAILS, DATETIME_CREATED, API_STATUS) VALUES (:APP_ID, :OR_NO, :DETAILS, :DATETIME_CREATED, :API_STATUS)";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("APP_ID", appdetails.applicID);
                        dbCommand.Parameters.Add("OR_NO", appdetails.orNumber);
                        dbCommand.Parameters.Add("DETAILS", JsonConvert.SerializeObject(icardapi));
                        dbCommand.Parameters.Add("DATETIME_CREATED", DateTime.Now);
                        dbCommand.Parameters.Add("API_STATUS", apistatus);
                        dbCommand.ExecuteNonQuery();
                    }

                    transQuery.Commit();
                }
                dbConnect.Close();
            }
            if (apistatus == "SUCCESS")
            {
                return true;
            }
            else
            {
                return false;
            }
        }

        #region ICARD CODES
        public Boolean getIcardDetails(string icardno)
        {
            //tbfullname.Text = "QUIRANTE, BIENVENIDO C. JR.";
            //tbdob.Text = "01/01/1990";
            //tbsex.Text = "MALE";
            //return true;
            string icardurl = String.Format("http://172.15.0.127/icard-api/annual/get_info?ACRNO={0}", icardno);
            string tempJsonResp = cc.GetWR(icardurl);

            if (tempJsonResp != null)
            {
                //check if response contains error word
                if (tempJsonResp.Contains("NO RECORD") == false)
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
        #endregion
    }
}
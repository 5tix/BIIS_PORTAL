using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.ecc.Helper;
using BIIS_PORTAL.ecc_approval.Helper;
using System.Data;
using System.Globalization;
using DevExpress.XtraPrinting;
using Dapper;
using System.IO;
using System.Collections;
using DevExpress.Web;
using System.Net;
using Newtonsoft.Json.Linq;
using System.Drawing;
using Newtonsoft.Json;
using DevExpress.XtraGrid;
using System.Windows.Forms;
using System.Net.NetworkInformation;
using BIIS_PORTAL.annualreport.models;
using static BIIS_PORTAL.annualreport.models.EvaluationModel;
using static BIIS_PORTAL.annualreport.models.EvaluationClass;
using static BIIS_PORTAL.annualreport.models.EvaluationQuery;

namespace BIIS_PORTAL.annualreport
{
    public partial class cancel_or : System.Web.UI.Page
    {
        EvaluationModel em = new EvaluationModel();
        EvaluationClass ec = new EvaluationClass();
        EvaluationQuery eq = new EvaluationQuery();

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST LAYDIA";
            //END TEST

            if (Session["USER_LOC_CODE"].ToString() != "")
            {
                MainGrid.DataBind();
                lblUserLocation.Text = Session["USER_LOC_NAME"].ToString();
                lblUser_Location.Text = "Location: " + Session["USER_LOC_NAME"].ToString();
                lblUser_Name.Text = "User: " + Session["USERNAME"].ToString();
            }
        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await eq.GetMainGridLists_Paid(Session["USER_LOC_CODE"].ToString());
        }

        protected async void gridAssessment_DataBinding(object sender, EventArgs e)
        {
            gridAssessment.DataSource = await eq.GetPaidOR(hidApplicID.Value);
        }

        protected void cbpGetDetails_Callback(object sender, CallbackEventArgsBase e)
        {

            if (getIcardDetails(hidICardNo.Value) == true)
            {
                lblSelOPSNo.Text = hidORno.Value;
                lblSelApplicID.Text = "Applic No.: " + hidApplicID.Value;
                lblSelRefNo.Text = "Ref No.: " + hidRefNo.Value;
                lblSelICardNo.Text = "I-Card No.: " + hidICardNo.Value;
                gridAssessment.DataBind();
            }
            else
            {
                //show popup message that icard number does not exist
            }

        }

        public Boolean getIcardDetails(string icardno)
        {
            //TEST
            //lblICFullname.Text = "TEST FULLNAME";
            //lblICard.Text = "F00000123454";
            //lblICSSRN.Text = "515615612125";

            //lblICDOB.Text = "09/23/1990";
            //lblICCitz.Text = "South Korea";
            //lblICGender.Text = "M";

            //cbPanelAction.Value = "200";
            //return true;
            //END TEST

            string tempJsonResp = ec.GetWR(ec.URI_Icard_GetInfo + icardno);

            if (tempJsonResp != null)
            {
                //check if response contains error word
                if (tempJsonResp.Contains("Error") == false)
                {
                    try
                    {
                        dynamic data = JObject.Parse(tempJsonResp);

                        ProfileImage.ContentBytes = data.FRONT_IMG;
                        lblICard.Text = data.ACRNUMBER + " (" + data.ACTIVE_STATUS_DESC + ")";
                        lblICSSRN.Text = data.SSRNID;
                        lblICFullname.Text = data.FULLNAME;

                        lblICDOB.Text = data.BIRTHDATE;
                        lblICCitz.Text = data.COUNTRYNAME;
                        lblICGender.Text = data.GENDER;

                        cbPanelAction.Value = "200"; //OK
                        return true;
                    }
                    catch (Exception ex)
                    {
                        cbPanelAction.Value = "400"; //ERROR
                        return false;
                    }
                }
                else
                {
                    cbPanelAction.Value = "404"; //DATA NOT FOUND
                    return false;
                }
            }
            else
            {
                cbPanelAction.Value = "400"; //ERROR
                return false;
            }

        }

        protected void cbpStartAction_Callback(object sender, CallbackEventArgsBase e)
        {
            if (txtRemarks.Text == "")
            {
                cbActionResult.Value = "remarks-required";
                lblMsg.Text = "REMARKS FIELD REQUIRED!";
                return;
            }
            else
            {
                if (startCancelOR(hidApplicID.Value) == true)
                {
                    btnCancelOPS.Visible = false;
                    cbActionResult.Value = "success";
                    lblMsg.Text = "OR SUCCESSFULLY CANCELLED";
                }
                else
                {
                    cbActionResult.Value = "error";
                    lblMsg.Text = "ERROR..";
                }
            }
        }

        public bool startCancelOR(string ApplicID)
        {
            bool tempBool = false;
            using (var conn = ec.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var tempOldORNum = ec.sinQuery("SELECT OR_ID FROM APPS WHERE ID='" + ApplicID + "'");

                            var tempRemarks = "Cancelled OR No. " + tempOldORNum + ", Remarks: " + txtRemarks.Text;


                            string query2 = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query2;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "CANCELLED OFFICIAL RECEIPT (OR)";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = tempRemarks;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.ExecuteNonQuery();

                            string queryAF = "UPDATE APP_FEES SET STATUS = :STATUS, REMARKS = :REMARKS WHERE APP_ID = :APP_ID AND STATUS='PAID'";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryAF;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "CANCELLED OR";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = tempOldORNum;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            string strTempCQS = ec.sinQuery("SELECT CQ_SEARCH FROM APPS WHERE ID='" + ApplicID + "'");
                            string strCQ_SEARCH = strTempCQS.Replace(tempOldORNum, "");

                            string queryApps = "UPDATE APPS SET STATUS = :STATUS, CQ_SEARCH = :CQ_SEARCH WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryApps;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "3"; //for evaluation
                            //cmd.Parameters.Add("OR_ID", OracleDbType.NVarchar2).Value = "";
                            cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = strCQ_SEARCH;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            string query1 = "UPDATE ARIS_REGISTRATIONS SET STATUS = :STATUS WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "3"; //for evaluation
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = hidArisRegId.Value;
                            cmd.ExecuteNonQuery();

                            string query3 = "UPDATE ARIS_PAYMENTS SET STATUS = :STATUS WHERE APPLIC_ID = :APPLIC_ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query3;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "0";
                            cmd.Parameters.Add("APPLIC_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            //Update E-Services Status
                            string tempESTransId = ec.sinQuery("SELECT TRANSACTION_ID FROM BI_ESERVICES.TRANSACTIONS WHERE TRANSACTION_ID = '" + hidOLTransId.Value + "'");
                            if (tempESTransId != "")
                            {
                                string queryUpOLTransStatus = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE TRANSACTION_ID = :TRANSACTION_ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryUpOLTransStatus;
                                cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = "3";
                                cmd.Parameters.Add("TRANSACTION_ID", OracleDbType.NVarchar2).Value = hidOLTransId.Value;
                                cmd.ExecuteNonQuery();
                            }
                            else
                            {

                            }
                            //cancel or API
                            string assessorname = ec.sinQuery("SELECT OPS_BY_FULLNAME FROM ARIS_DETAILS WHERE APP_ID = '" + hidApplicID.Value + "'");
                            //string[] splitname = Session["FULLNAME"].ToString().Split(',');
                            //string nameformat = string.Format("{0}{1}", splitname[0], splitname[1].Substring(1, 1));
                            string[] splitname = assessorname.Split(',');
                            string nameformat = string.Format("{0}{1}", splitname[0], splitname[1].Substring(1, 1));
                            if (cancelfromdatatrail(hidICardNo.Value, tempOldORNum, nameformat, txtRemarks.Text))
                            {
                                transaction.Commit();
                                tempBool = true;
                            }
                            else
                            {
                                transaction.Rollback();
                                tempBool = false;
                            }
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false;
                        }
                    }
                }
                conn.Close();
                return tempBool;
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
        private bool cancelfromdatatrail(string icardno, string orno, string user_name, string remarks)
        {
            string tempParam = "cancel_receipt?ACRNO=" + icardno + "&MORNO=" + orno + "&OFFICER=" + user_name + "&REMARKS=" + remarks;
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

    }
}
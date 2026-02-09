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
    public partial class CancelOR : System.Web.UI.Page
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

            string user_loc_code = null;
            if (Session["USER_LOC_CODE"] != null) user_loc_code = Session["USER_LOC_CODE"].ToString();

            if (string.IsNullOrEmpty(user_loc_code) == false)
            {
                MainGrid.DataBind();
                lblUserLocation.Text = Session["USER_LOC_NAME"].ToString();
                lblUser_Location.Text = "Location: " + Session["USER_LOC_NAME"].ToString();
                lblUser_Name.Text = "User: " + Session["USERNAME"].ToString();
            }
            else lblUserLocation.Text = "LOCATION NOT FOUND";
        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await eq.GetMainGridLists_RePrintOPS(Session["USER_LOC_CODE"].ToString());
        }

        protected async void gridAssessment_DataBinding(object sender, EventArgs e)
        {
            gridAssessment.DataSource = await eq.GetSavedOPS(hidApplicID.Value);
        }

        protected void cbpGetDetails_Callback(object sender, CallbackEventArgsBase e)
        {
            if (getIcardDetails(hidICardNo.Value) == true)
            {
                lblSelOPSNo.Text = hidOPSno.Value;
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
                if (startCanelOPS(hidApplicID.Value) == true)
                {
                    btnCancelOPS.Visible = false;
                    cbActionResult.Value = "success";
                    lblMsg.Text = "OPS SUCCESSFULLY CANCELLED";
                }
                else
                {
                    cbActionResult.Value = "error";
                    lblMsg.Text = "ERROR..";
                }
            }
        }

        public bool startCanelOPS(string ApplicID)
        {
            bool tempBool;
            using (var conn = ec.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            
                            var tempOldOPSNum = ec.sinQuery("SELECT OPS_ID FROM APPS WHERE ID='" + ApplicID + "'");


                            var tempRemarks = "Cancelled OPS No. " + tempOldOPSNum + ", Remarks: " + txtRemarks.Text;

                            string query2 = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query2;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "CANCELLED ORDER OF PAYMENT SLIP (OPS)";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = tempRemarks;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.ExecuteNonQuery();

                            string queryAF = "UPDATE APP_FEES SET STATUS = :STATUS, REMARKS = :REMARKS WHERE APP_ID = :APP_ID AND STATUS is null";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryAF;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "CANCELLED OPS";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = tempOldOPSNum;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            string queryApps = "UPDATE APPS SET STATUS = :STATUS, OPS_ID = :OPS_ID, CQ_SEARCH = :CQ_SEARCH WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryApps;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "3"; //for evaluation
                            cmd.Parameters.Add("OPS_ID", OracleDbType.NVarchar2).Value = "";
                            cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = ApplicID + " " + hidRefNo.Value;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            string query1 = "UPDATE ARIS_REGISTRATIONS SET STATUS = :STATUS WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "3"; //for evaluation
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = hidArisRegId.Value;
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

                            transaction.Commit();
                            tempBool = true;
                            //return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false;
                            //return false;
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }


                
        }
    }
}
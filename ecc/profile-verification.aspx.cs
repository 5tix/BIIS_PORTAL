using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.ecc.Helper;
using BIIS_PORTAL.ecc_approval.Helper;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using RestSharp;

namespace BIIS_PORTAL.ecc
{
    public partial class profile_verification1 : System.Web.UI.Page
    {
        ProfileVerification pv = new ProfileVerification();
        evaluationHelper eh = new evaluationHelper();
        cmn cm = new cmn();
        ConnectionString Connstring = new ConnectionString();

        OracleConnection conn;

        protected void Page_Unload(object sender, EventArgs e)
        {
            try
            {
                if (conn != null)
                {
                    conn.Close();
                    conn.Dispose();
                }
            }
            catch (Exception)
            {

            }

            //base.OnUnload(e);
        }
       
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Page.IsPostBack != true)
            {
                
            }

            conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString);
        }

        protected void cbpAction_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string lmsg = "";

            if (string.IsNullOrEmpty(txtReferenceNo.Text) == false)
            {
                var tempCallbackAction = e.Parameter.ToString();
                lmsg = StartCallbackActions(tempCallbackAction);
                lblMsg.Text = lmsg;
            }
            else
            {
                lblMsg.Text = "PLEASE INPUT REFERENCE NUMBER";
            }

                
        }

        private void bindOnlineDetails(string ApplicationReferenceNumber)
        {
            //bind all online transaction details and get vims application status if any
            dtsOnlineData.SelectParameters["REFNO"].DefaultValue = ApplicationReferenceNumber;
            frmOnlineData.DataBind();
            BindAllOnlineDetails(lblUserID.Text);

            //set ID's
            hdfIDs.Set("UserID", lblUserID.Text);
            hdfIDs.Set("OfficeID", lblOfficeID.Text);
            hdfIDs.Set("ServiceID", lblServiceID.Text);
            hdfIDs.Set("CountryCode", olCountry3.Text);
            hdfIDs.Set("tempSSRN", olSSRN.Text);
        }

        private string StartCallbackActions(string tempCallbackAction)
        {
            var lmsg = "";
            var srchData = "";
            var toSaveApplicStatus = "";

            if (pv.IsOnlineTransactionExist(txtReferenceNo.Text) == true)
            {
                var ApplicationReferenceNumber = txtReferenceNo.Text;

                //for profile verification - update online profile ssrn
                if (tempCallbackAction == "SaveProfileVerification")
                {
                    if (updateOnlineAccountSSRN() == false)
                    {
                        lmsg = "CALL ADMINISTRATOR. ERROR ON PROFILE VERIFICATION";
                        return lmsg;
                    }
                }

                //bind all online transaction details and get vims application status if any
                bindOnlineDetails(ApplicationReferenceNumber);


                //if ssrn already verified, arps api will be search by ssrn no
                var temp_ssrn = hdfIDs.Get("tempSSRN").ToString();
                hiddenOnLoadSSRN.Value = temp_ssrn;
                if (string.IsNullOrEmpty(temp_ssrn) == true)
                {
                    srchData = olFNAME.Text + " " + olLNAME.Text;
                    toSaveApplicStatus = "2"; //STATUS "FOR PROFILING" IN CASE OF SUBMIT NEW APPLICATION
                }
                else
                { 
                    srchData = temp_ssrn;
                    toSaveApplicStatus = "3"; //STATUS "FOR EVALUATION" IN CASE OF SUBMIT NEW APPLICATION
                }

                //get arps list
                Session["srchData"] = srchData;
                searchARPS(Session["srchData"].ToString(), out lmsg);

                //save new application
                if (tempCallbackAction == "SaveNewApplication")
                {

                    var tempARPSId = pv.getArpsId("ID", temp_ssrn);

                    if (saveNewApplication(ApplicationReferenceNumber, tempARPSId, toSaveApplicStatus) == false)
                    {
                        lmsg = "CALL ADMINISTRATOR. ERROR ON SAVE NEW APPLICATION";
                        return lmsg;
                    }
                    else
                    {
                        txtApplicStatus.Text = pv.getApplicStatus(ApplicationReferenceNumber);
                        lmsg = "TRANSACTION SUCCESSFULLY SAVED.";
                        btnStartApplication.Visible = false;
                        pnlFinalRemarks.Visible = false;
                        btnNewApp.Visible = true;
                        return lmsg;
                    }
                }

                txtApplicStatus.Text = pv.getApplicStatus(ApplicationReferenceNumber);
                if (string.IsNullOrEmpty(temp_ssrn) == true)
                {
                    lmsg = "VERIFY ARPS (FOR POSSIBLE MATCH)";
                    btnStartApplication.Visible = false;
                    pnlFinalRemarks.Visible = false;
                    btnNewApp.Visible = true;
                }
                else
                {
                    lmsg = "ARPS ALREADY VERIFIED";

                    if (txtApplicStatus.Text == "NONE")
                    {
                        btnStartApplication.Visible = true;
                        pnlFinalRemarks.Visible = true;
                        btnNewApp.Visible = false;
                    }
                    else
                    {
                        btnStartApplication.Visible = false;
                        pnlFinalRemarks.Visible = false;
                        btnNewApp.Visible = true;
                    }
                }
                return lmsg;

            }
            else
            {
                lmsg = "REFERENCE NUMBER DOES NOT EXIST";
                return lmsg;
            }
        }

        private void BindAllOnlineDetails(string userid)
        {
            dtsOLAddress.SelectParameters["USER_ID"].DefaultValue = userid;
            dtsOLTravelInfo.SelectParameters["USER_ID"].DefaultValue = userid;
            dtsOLPassportDetails.SelectParameters["USER_ID"].DefaultValue = userid;
            dtsOLACR.SelectParameters["USER_ID"].DefaultValue = userid;
            dtsOLICR.SelectParameters["USER_ID"].DefaultValue = userid;
        }

        private Boolean updateOnlineAccountSSRN()
        {
            var arpsId = hiddenSelectedID.Value;
            var arpsSSRN = hiddenSelectedSSRN.Value;
            var tempProfileUserID = hdfIDs.Get("UserID").ToString();

            if (string.IsNullOrEmpty(tempProfileUserID) == false)
            {
                if (pv.UpdateOnlineSSRN(arpsId, arpsSSRN, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString(), tempProfileUserID) == true)
                {
                    return true;
                }
                else return false;
            }
            else return false;
        }

        private Boolean saveNewApplication(string referenceNo, string arpsId, string status)
        {
            var appTypeTransId = pv.getApplicTypeTransID(hdfIDs.Get("ServiceID").ToString());

            var ApplicID = pv.APPS_SEQUENCE(appTypeTransId);
            var apptypeid = hdfIDs.Get("ServiceID").ToString();
            var officelocid= hdfIDs.Get("OfficeID").ToString();

            if (eh.IsECCDetailsFound(ApplicID) == false) eh.saveNewECCDetails(ApplicID, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString(), tbRemarks.Text);

            if (pv.saveNewApplicationWithSteps(ApplicID, apptypeid, officelocid, referenceNo, arpsId, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString(), status) == true)
            {
                return true;
            }
            else return false;

        }

        private void searchARPS(string srchData, out string lmsg)
        {

            Boolean ARPSearchSuccess;
            if (GET_ARPS_LIST(srchData, out ARPSearchSuccess) != true)
            {
                //0 return or error
                if (ARPSearchSuccess == false)
                {
                    //error getting arps to server
                    lmsg = "CALL ADMINISTRATOR. ERROR SEARCHING ARPS LIST(S)";
                    btnStartApplication.Visible = false;
                    pnlFinalRemarks.Visible = false;
                    btnNewApp.Visible = true;
                }
                else lmsg = "NO ARPS PROFILE AVAILABLE. REGISTER TO ARPS OR BEGIN TRANSACTION";
            }
            else lmsg = "";

        }

        private Boolean GET_ARPS_LIST(string searchData, out Boolean arpssearchsuccess)
        {

            try
            {
                var result = conn.Query<ArpsSearchResponse>($"SELECT p.\"Id\", p.\"SSRN\", p.\"LastName\", p.\"FirstName\", p.\"MiddleName\", p.\"Suffix\", p.\"BirthDate\", p.\"Sex\", p.\"Citizenship\", p.\"CivilStatus\", pp.\"PassportNo\", pp.\"IssuedAt\", pp.\"Expiry\", pfr.\"Face\" FROM BI_ARP.\"Profile\" p LEFT JOIN BI_ARP.\"ProfileFaceRecog\" pfr ON pfr.\"ProfileId\" = p.\"Id\" LEFT JOIN BI_ARP.\"ProfilePassport\" pp ON pp.\"ProfileId\" = p.\"Id\" WHERE CATSEARCH(p.CQ_SEARCH, '{ searchData }', NULL) > 0").ToList();

                var ssrnhit = result.FirstOrDefault(w => w.SSRN == olSSRN.Text);
                if (ssrnhit != null)
                {
                    ssrnhit.SCORE += 100;
                }

                var dobHits = result.Where(w => w.BirthDate.ToString("yyyyMMdd") == olDOB1.Date.ToString("yyyyMMdd")).ToList();
                dobHits.ForEach(fe => fe.SCORE += 75);

                var citzHits = result.Where(w => w.Citizenship == olCivil.Text).ToList();
                citzHits.ForEach(fe => fe.SCORE += 25);


                var lastNameHits = result.Where(w => w.LastName == olFNAME.Text.Trim() || w.FirstName == olLNAME.Text.Trim()).ToList();
                lastNameHits.ForEach(fe => fe.SCORE += 50);

                var firstNameHits = result.Where(w => w.LastName == olLNAME.Text.Trim() || w.FirstName == olFNAME.Text.Trim()).ToList();
                lastNameHits.ForEach(fe => fe.SCORE += 50);


                Session["PV_ARPS_DS"] = result.OrderByDescending(o => o.SCORE);
                gridARPS.DataSource = Session["PV_ARPS_DS"];
                gridARPS.DataBind();

                arpssearchsuccess = true;
                return true;
            }
            catch (Exception ex)
            {
                arpssearchsuccess = false;
                return false;
            }
            
        }

        protected void gridARPS_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {

            try
            {
                string tempOLDOB = olDOB1.Date.ToString("yyyyMMdd"); //Convert.ToDateTime(olDOB1.Text).ToString("dd/mm/yyyy");
                string tempArpsDOB = Convert.ToDateTime(e.GetValue("BirthDate")).ToString("yyyyMMdd"); //Convert.ToDateTime(e.GetValue("BirthDate")).ToString("dd/mm/yyyy");

                if (tempArpsDOB == tempOLDOB)
                {
                    if (e.DataColumn.FieldName == "BirthDate")
                    {
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#FF4500");
                        e.Cell.Font.Bold = true;
                    }

                    if (e.DataColumn.FieldName == "Sex")
                    {
                        if (e.GetValue("Sex").ToString() == olGender.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#FF4500");
                            e.Cell.Font.Bold = true;
                        }
                    }

                    if (e.DataColumn.FieldName == "Citizenship")
                    {
                        if (e.GetValue("Citizenship").ToString() == olCountry3.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#FF4500");
                            e.Cell.Font.Bold = true;
                        }
                    }

                    if (e.DataColumn.FieldName == "CivilStatus")
                    {
                        if (e.GetValue("CivilStatus").ToString() == olCivil.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#FF4500");
                            e.Cell.Font.Bold = true;
                        }
                    }

                    if (e.DataColumn.FieldName == "LastName")
                    {
                        if (e.GetValue("LastName").ToString() == olLNAME.Text || e.GetValue("LastName").ToString() == olFNAME.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#FF4500");
                            e.Cell.Font.Bold = true;
                        }
                    }

                    if (e.DataColumn.FieldName == "FirstName")
                    {
                        if (e.GetValue("FirstName").ToString() == olFNAME.Text || e.GetValue("FirstName").ToString() == olLNAME.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#FF4500");
                            e.Cell.Font.Bold = true;
                        }
                    }

                    if (e.DataColumn.FieldName == "SSRN")
                    {
                        if (e.GetValue("SSRN").ToString() == olSSRN.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#FF4500");
                            e.Cell.Font.Bold = true;
                        }
                    }
                }


            }
            catch
            {

            }
        }

        protected void gridARPS_PageIndexChanged(object sender, EventArgs e)
        {
            try
            {
                string lmsg;
                searchARPS(Session["srchData"].ToString(), out lmsg);
                lblMsg.Text = lmsg;
            }
            catch (Exception ex)
            {

            }
        }

        protected void cbpReCheckARPS_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var temp_ssrn = hdfIDs.Get("tempSSRN").ToString();
            if (temp_ssrn == "")
            {
                try
                {
                    string lmsg;
                    var srchData = olFNAME.Text + " " + olLNAME.Text;
                    Session["srchData"] = srchData;
                    searchARPS(Session["srchData"].ToString(), out lmsg);
                    lblMsg.Text = lmsg;
                }
                catch (Exception ex)
                {

                }
            }
        }

        protected void btnNewApp_Click(object sender, EventArgs e)
        {
            hdfIDs.Set("UserID", "");
            hdfIDs.Set("OfficeID", "");
            hdfIDs.Set("ServiceID", "");
            hdfIDs.Set("CountryCode", "");
            hdfIDs.Set("tempSSRN", "");
            txtReferenceNo.Focus();
            Page.Response.Redirect(Page.Request.Url.ToString(), true);
            //txtReferenceNo.Text = ""; 
        }

        protected void gridARPS_DataBound(object sender, EventArgs e)
        {
            var temp_ssrn = hdfIDs.Get("tempSSRN").ToString();
            if (string.IsNullOrEmpty(temp_ssrn) == true)
            {
                gridARPS.Columns["ACTION"].Visible = true;
            }
            else
            {
                gridARPS.Columns["ACTION"].Visible = false;
            }
        }

        
    }
}
using BIIS_PORTAL.Helper;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.ecompliance;
using BIIS_PORTAL.ecompliance;
using static BIIS_PORTAL.ecompliance.clsverification;
using RestSharp;
using DevExpress.Web;
using System.Collections;

namespace BIIS_PORTAL.ecompliance
{
    public partial class verification_eccb : System.Web.UI.Page
    {

        clsverification dv = new clsverification();
        //string systemcentralurl = "http://localhost:53305/";
        //string systemcentralurl = "http://172.31.4.2/BI_SYSTEM_CENTRAL/";
        string systemcentralurl = "http://172.15.0.153:6969/";

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "LR";
            //Session["FULLNAME"] = "TEST - LAYDIA, Z";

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

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            //lblSelRefNo.Text = hfEFormsDetails["ReferenceNo"].ToString();
            //lblSelPassportNo.Text = "Passport No.: " + hfEFormsDetails["PassportNo"].ToString();
            //lblSelFullname.Text = "Fullname: " + hfEFormsDetails["Fullname"].ToString();
            //lblSelDOB.Text = "DOB: " + hfEFormsDetails["DOB"].ToString();
            //lblSelGender.Text = "Gender: " + hfEFormsDetails["Gender"].ToString();
            //lblSelCitz.Text = "Citizenship: " + hfEFormsDetails["Citz"].ToString();
            Session["DeroHits"] = null; //clear session dero hits
            //cbPanelAction.Value = "200"; //OK
            GridDeroHits.DataBind();
        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await dv.GetMainGridListsEccB("1");
        }

        protected async void GridDeroHits_DataBinding(object sender, EventArgs e)
        {
            if (Session["DeroHits"] != null)
            {
                GridDeroHits.DataSource = Session["DeroHits"];
            }
            else{
                startDeroSearching();
                GridDeroHits.DataSource = Session["DeroHits"];
            }
        }

        void startDeroSearching()
        {
            try
            {
                var client = new RestClient(systemcentralurl + "api/onlineapplication/v1/dero/query?referenceNumber=" + hfEFormsDetails["ReferenceNo"].ToString());
                var request = new RestRequest(Method.POST);

                var response = client.Execute(request);
                var tempResponse = response.Content;

                if (response.StatusCode == System.Net.HttpStatusCode.OK)
                {
                    var result = Newtonsoft.Json.JsonConvert.DeserializeObject<DeroSearchLists>(response.Content);
                    Session["DeroHits"] = result.DeroHits;
                    cbPanelAction.Value = "200"; //OK
                }
                else cbPanelAction.Value = "400"; //ERROR
            }
            catch (Exception ex)
            {
                var tmpex = ex.ToString();
                cbPanelAction.Value = "400"; //ERROR
                
            }
        }

        protected void cbpActions_Callback(object sender, CallbackEventArgsBase e)
        {
            var tmpActionValue = hidComplianceAction.Value;

            btnSubmit.Visible = true;
            btnNextApplication.Visible = false;

            if (string.IsNullOrEmpty(txtRemarks.Text) == false)
            {
                if (tmpActionValue == "saveVerificationDetails")
                {
                    startConfirmPW();
                }
            }
            else
            {
                hidComplianceActionEndCalllback.Value = "input_remarks";
            }

                
        }

        void startConfirmPW()
        {

            var username = Session["USERNAME"].ToString();
            var password = txtConfirmPW.Text;
            var isLoginValid = LoginHelper.IsValidLoginCredentials(username, password);

            if (isLoginValid)
            {
                btnSubmit.Visible = false;
                btnNextApplication.Visible = true;
                startSavingAction(cmbApproveReject.Value.ToString(), hfEFormsDetails["ReferenceNo"].ToString());
            }
            else
            {
                hidComplianceActionEndCalllback.Value = "wrong_password";
                lblMsg.Text = "Wrong Password!";
            }
        }

        private bool startSavingAction(string Action, string ReferenceNumber)
        {
            string UserId = Session["USER_ID"].ToString();
            string UserFullName = Session["FULLNAME"].ToString();
            bool tempBool;
            using (var conn = dv.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {

                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string status = "";
                            string statusDesc = "";

                            string ApplicationID = conn.ExecuteScalar("SELECT ID FROM BI_VAIS_2.APPS WHERE REF_NO = '" + ReferenceNumber + "'").ToString();

                            if (Action.Contains("APPROVED") == true)
                            {

                                var passport = conn.QueryFirstOrDefault<AppProfilesPassport>("SELECT * FROM BI_VAIS_2.APP_PROFILES WHERE APP_ID = :APP_ID", new { APP_ID = ApplicationID });

                                var USERID_HITS = new OracleParameter();
                                var REFERENCE_NO = new OracleParameter();
                                var DERO_CONTROLNO = new OracleParameter();
                                var STATUS = new OracleParameter();
                                var UP_BY_USERID = new OracleParameter();
                                var UP_BY_FULLNAME = new OracleParameter();

                                var concatenatedDero = $"{passport.PASSPORT_NO} {passport.LASTNAME} {passport.FIRSTNAME} {passport.DOB.ToString("yyyyMMdd")} {passport.CITZ} {passport.SEX}";

                                var listUserIdHits = new List<string>();
                                var listReferenceNo = new List<string>();
                                var listStatus = new List<string>();
                                var listUserIds = new List<string>();
                                var listUserNames = new List<string>();

                                var tmpArrayLists = Session["DeroHits"] as Derohit[];
                                var tmpControlNumbersCleared = tmpArrayLists.Select(s => s.CTRL_NO).ToArray();

                                foreach (var d in tmpControlNumbersCleared)
                                {
                                    listUserIdHits.Add(concatenatedDero);
                                    listReferenceNo.Add(ReferenceNumber);
                                    listStatus.Add("CLEARED");
                                    listUserIds.Add(UserId);
                                    listUserNames.Add(UserFullName);
                                }

                                USERID_HITS.Value = listUserIdHits.ToArray();
                                REFERENCE_NO.Value = listReferenceNo.ToArray();
                                DERO_CONTROLNO.Value = tmpControlNumbersCleared;
                                STATUS.Value = listStatus.ToArray();
                                UP_BY_USERID.Value = listUserIds.ToArray();
                                UP_BY_FULLNAME.Value = listUserNames.ToArray();

                                //cmd.Transaction = transaction;

                                string qryInsertDeroHits = "INSERT INTO ECOMPLIANCE_DEROHITS (USERID_HITS, REFERENCE_NO, DERO_CONTROLNO, STATUS, UP_BY_USERID, UP_BY_FULLNAME) VALUES(:USER_ID, :REFERENCE_NO, :DERO_CONTROLNO, :STATUS, :UP_BY_USERID, :UP_BY_FULLNAME)";

                                cmd.Parameters.Clear();
                                cmd.CommandText = qryInsertDeroHits;

                                cmd.ArrayBindCount = tmpControlNumbersCleared.Count();

                                cmd.Parameters.Add(USERID_HITS);
                                cmd.Parameters.Add(REFERENCE_NO);
                                cmd.Parameters.Add(DERO_CONTROLNO);
                                cmd.Parameters.Add(STATUS);
                                cmd.Parameters.Add(UP_BY_USERID);
                                cmd.Parameters.Add(UP_BY_FULLNAME);

                                var insertCount = cmd.ExecuteNonQuery();
                                status = "9"; //for releasing
                                hidComplianceActionEndCalllback.Value = "success";
                            }
                            else if (Action.Contains("COMPLIANCE") == true)
                            {
                                status = "4"; //for compliance
                                hidComplianceActionEndCalllback.Value = "success_compliance";
                            }


                            //System.Threading.Thread.Sleep(5000);
                            cmd.ArrayBindCount = 0;//pampabalik sa default

                            //UPDATE TRANSACTIONS TABLE  - STATUS_ID FIELD
                            string strUpdate_Transaction = "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID, DATE_UPDATED = :DATE_UPDATED WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = strUpdate_Transaction;
                            cmd.Parameters.Add("STATUS_ID", OracleDbType.Varchar2).Value = status;
                            cmd.Parameters.Add("DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.Varchar2).Value = ReferenceNumber;
                            cmd.ExecuteNonQuery();

                            //UPDATE BI_VAIS_2 SCHEMA - APPS TABLE - STATUS FIELD
                            //query app_id
                            string strUpdate_Apps = "UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS, MODIFIED_BY = :MODIFIED_BY, MODIFIED = :MODIFIED WHERE REF_NO = :REF_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = strUpdate_Apps;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = status;
                            cmd.Parameters.Add("MODIFIED_BY", OracleDbType.NVarchar2).Value = UserId;
                            cmd.Parameters.Add("MODIFIED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("REF_NO", OracleDbType.NVarchar2).Value = ReferenceNumber;
                            cmd.ExecuteNonQuery();

                            //INSERT APP_ACTIONS

                            string strInsert_AppAction = "INSERT INTO BI_VAIS_2.APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = strInsert_AppAction;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = UserId;
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = UserFullName;
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "VERIFY|ACTION:" + Action; //VERIFY|ACTIONTAKEN
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = txtRemarks.Text;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USERNAME"].ToString(); ;
                            cmd.ExecuteNonQuery();

                            

                            transaction.Commit();

                            //if (Action=="APPROVED") startReleaseApplication(ReferenceNumber); //KUNG APPROVED RELEASED kay bert na
                            //startSendingEmail(Action);
                            if (Action.Contains("COMPLIANCE") == true)
                            {
                                startSendingEmail(Action);
                            }
                            tempBool = true;
                        }
                        catch (Exception ex)
                        {
                            var tmpEx = ex.ToString();
                            tempBool = false;
                            transaction.Rollback();
                            hidComplianceActionEndCalllback.Value = "failed";
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }
        }


        //void startSavingAction1(string Action, string ReferenceNo)
        //{
        //    try
        //    {
        //        var tmpArrayLists = Session["DeroHits"] as Derohit[];

        //        var client = new RestClient(systemcentralurl + "BI_SYSTEM_CENTRAL/api/onlineapplication/v1/eccb/verify");
        //        var request = new RestRequest(Method.POST);
        //        request.AddHeader("Content-Type", "application/json");


        //        if (Action == "APPROVED")
        //        {
        //            var body = new
        //            {
        //                ReferenceNumber = ReferenceNo,
        //                Action = Action,
        //                Remarks = txtRemarks.Text,
        //                UserId = Session["USER_ID"].ToString(),
        //                UserFullName = Session["FULLNAME"].ToString(),
        //                ControlNumbersCleared = tmpArrayLists.Select(s => s.CTRL_NO)
        //            };

        //            request.AddJsonBody(body);
        //        }
        //        else
        //        {
        //            var body = new
        //            {
        //                ReferenceNumber = ReferenceNo,
        //                Action = Action,
        //                Remarks = txtRemarks.Text,
        //                UserId = Session["USER_ID"].ToString(),
        //                UserFullName = Session["FULLNAME"].ToString(),
        //                ControlNumbersCleared = ""
        //            };

        //            request.AddJsonBody(body);
        //        }

                

        //        var response = client.Execute(request);
        //        var tempResponse = response.Content;
        //        if (response.StatusCode == System.Net.HttpStatusCode.OK)
        //        {
        //            //if (Action == "APPROVED") hidComplianceActionEndCalllback.Value = "success"; else hidComplianceActionEndCalllback.Value = "success_compliance";

        //            if (Action == "APPROVED")
        //            {
        //                hidComplianceActionEndCalllback.Value = "success";
        //                //release apps and send email
        //                startReleaseApplication(ReferenceNo);
        //            }
        //            else
        //            {
        //                hidComplianceActionEndCalllback.Value = "success_compliance";
        //            }  
        //        }
        //        else
        //        {
        //            hidComplianceActionEndCalllback.Value = "failed";
        //        }
        //    }
        //    catch (Exception ex)
        //    {
        //        var tmpex = ex.ToString();
        //        hidComplianceActionEndCalllback.Value = "failed";
        //    }
        //}

        //void startReleaseApplication(string refno)
        //{
        //    var client = new RestClient(systemcentralurl + "BI_SYSTEM_CENTRAL/api/onlineapplication/v1/eccb/releaseApplication?referenceNumber=" + refno);
        //    var request = new RestRequest(Method.POST);

        //    var response = client.Execute(request);
        //    var tempResponse = response.Content;

        //    if (response.StatusCode == System.Net.HttpStatusCode.OK)
        //    {
        //        startSendingEmail(refno);
        //    }
        //}

        //void startSendingEmail(string refno)
        //{
        //    var client = new RestClient(systemcentralurl + "BI_SYSTEM_CENTRAL/api/onlineapplication/v1/eccb/send/success?referenceNumber=" + refno);
        //    var request = new RestRequest(Method.POST);

        //    var response = client.Execute(request);
        //    var tempResponse = response.Content;

        //    if (response.StatusCode == System.Net.HttpStatusCode.OK)
        //    {

        //    }
        //}


        public class DeroSearchLists
        {
            public int Count { get; set; }
            public Derohit[] DeroHits { get; set; }
        }

        public class Derohit
        {
            public float SCORE { get; set; }
            public string CTRL_NO { get; set; }
            public string DERO_TYPE { get; set; }
            public string SURNAME { get; set; }
            public string FIRSTNAME { get; set; }
            public string MIDDLENAME { get; set; }
            public object BIRTHDATE { get; set; }
            public object BIRTHPLACE { get; set; }
            public object SEX { get; set; }
            public object CIVIL_STAT { get; set; }
            public string CITIZENSHIP { get; set; }
            public object PROVINCE { get; set; }
            public object CITY_MUN { get; set; }
            public object SVILLAGE { get; set; }
            public object STREET { get; set; }
            public object STREET_NO { get; set; }
            public object ZIP_NO { get; set; }
            public object ADDRESS { get; set; }
            public string PASSPORT_NO { get; set; }
            public object PASSPORT_ISS_AT { get; set; }
            public object AGENCY_CODE { get; set; }
            public object BRANCH_CODE { get; set; }
            public object PROVINCE_CODE { get; set; }
            public object CITY_MUN_CODE { get; set; }
            public object DOC_DATE { get; set; }
            public object CASE_NO { get; set; }
            public object CASE_DESC { get; set; }
            public object CASE_AUTH { get; set; }
            public object ORD_REF_NO { get; set; }
            public object ORD_DATE { get; set; }
            public object ORD_BY { get; set; }
            public object DAT_ENT { get; set; }
            public object ADDR1 { get; set; }
            public object ADDR2 { get; set; }
            public object ROWID1 { get; set; }
            public object EDEROCOMPLIANCE_STATUS { get; set; }
        }

        void startSendingEmail(string Action)
        {
            try
            {
                var apiurl = "";
                if (Action.Contains("APPROVED"))
                {
                    apiurl = "api/onlineapplication/v1/eccb/send/success?referenceNumber=";
                }
                else if (Action.Contains("COMPLIANCE"))
                {
                    apiurl = "api/onlineapplication/v1/eccb/send/compliance?referenceNumber=";
                }

                var client = new RestClient(systemcentralurl + apiurl + hfEFormsDetails["ReferenceNo"].ToString());
                var request = new RestRequest(Method.POST);

                var response = client.Execute(request);
                var tempResponse = response.Content;

                if (response.StatusCode == System.Net.HttpStatusCode.OK)
                {

                }
            }
            catch (Exception ex)
            {
                var tmpex = ex.ToString();
            }
        }

    }
}
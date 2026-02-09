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

namespace BIIS_PORTAL.ecompliance
{
    public partial class verification_eccb1 : System.Web.UI.Page
    {
        clsverification dv = new clsverification();
        //string systemcentralurl = "http://localhost:53305/";
        //string systemcentralurl = "http://172.31.4.2/BI_SYSTEM_CENTRAL/";
        //string systemcentralurl = "http://172.15.0.153:6969/";
        //string systemcentralurl = "http://172.31.1.12/BISYSTEMCENTRAL/";
        string systemcentralurl = "http://172.31.1.100/BISYSTEMCENTRAL/";

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "LR";
            //Session["FULLNAME"] = "TEST - LAYDIA, Z";

            if (!IsPostBack)
            {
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
        }
        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            //var tmpDOB = hidSelDOB.Value;
            //lblSelRefNo.Text = hidSelRefNo.Value;
            //lblSelPassportNo.Text = "Passport No.: " + hidSelPassportNo.Value;
            //lblSelFullname.Text = "Applicant Name: " + hidSelFullname.Value;
            //lblSelDOB.Text = "DOB: " + tmpDOB; //Convert.ToDateTime(tmpDOB).ToString("MMM dd, yyyy");
            //lblSelCitz.Text = "Citizenship: " + hidSelCitz.Value;

            Session["DeroHits"] = null; //clear session dero hits

            //cbPanelAction.Value = "200"; //OK

            var tempParam = e.Parameter.ToString();

            if (tempParam == "1")
            {
                Session["NTSPHitLists"] = null;
                Session["NTSPControlNo"] = "";
                Session["NTSPHIT_CONFIRMED"] = "0";
                GridDeroHits.DataBind();
            }
            else GridDeroHits.DataBind();
        }

        #region "main grid"

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await dv.GetMainGridListsEccB("1");
        }

        protected void MainGrid_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {

        }

        #endregion

        #region "derogatory records"
        protected async void GridDeroHits_DataBinding(object sender, EventArgs e)
        {
            //GridDeroHits.DataSource = await startDeroSearching();
            if (Session["DeroHits"] != null)
            {
                GridDeroHits.DataSource = Session["DeroHits"];
            }
            else
            {
                startDeroSearching();
                GridDeroHits.DataSource = Session["DeroHits"];
            }
        }

        protected void GridDeroHits_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "CTRL_NO")
            {
                var tmpDeroHit_ControlNo = e.GetValue("CTRL_NO").ToString();

                var resNtspHit = (List<NTSPhit>)Session["NTSPHitLists"];

                if (resNtspHit != null)
                {
                    if (resNtspHit.Exists(w => w.CONTROL_NO == tmpDeroHit_ControlNo))
                    {
                        //Session["NTSPHIT_CONFIRMED"] = "1";
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#FFFF8F");
                    }
                }

                //if (e.GetValue("CONTROLNO").ToString() == "0001BLO021210000057") e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#C1E3ED");
            }
        }

        void startDeroSearching()
        {
            try
            {
                var tmp1 = hfEFormsDetails["ReferenceNo"].ToString();
                var client = new RestClient(systemcentralurl + "api/onlineapplication/v1/dero/query?referenceNumber=" + tmp1);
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

        #endregion

        #region "NTSP Records"
        protected async void GridNTSPHits_DataBinding(object sender, EventArgs e)
        {
            Session["NTSPHIT_CONFIRMED"] = "0";

            if (Session["NTSPHitLists"] != null)
            {
                GridNTSPHits.DataSource = Session["NTSPHitLists"];
            }
            else
            {
                startNTSPSearching();
                GridNTSPHits.DataSource = Session["NTSPHitLists"];
            }
            checkNTSPinDeroHits();
        }

        public void checkNTSPinDeroHits()
        {
            //new
            //var resDeroHits = (List<Derohit>)Session["DeroHits"];
            var resNtspHit = (List<NTSPhit>)Session["NTSPHitLists"];

            if (resNtspHit != null)
            {

                var tmpArrayListsDeroHit = Session["DeroHits"] as Derohit[];
                var tmpControlNumbersDeroHit = tmpArrayListsDeroHit.Select(s => s.CTRL_NO).ToArray();

                foreach (var d in tmpControlNumbersDeroHit)
                {
                    if (resNtspHit.Exists(w => w.CONTROL_NO == d))
                    {
                        Session["NTSPHIT_CONFIRMED"] = "1";
                    }
                }
            }
        }

        protected void GridNTSPHits_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {

        }

        void startNTSPSearching()
        {
            string valControlNo = txtControlNo.Text;
            Session["NTSPHitLists"] = null;
            if (string.IsNullOrEmpty(valControlNo) == false)
            {
                var client = new RestClient(systemcentralurl + "api/onlineapplication/ccs/verifiedntsp?controlno=" + valControlNo);
                var request = new RestRequest(Method.GET);
                var response = client.Execute(request);
                var tempResponse = response.Content;
                if (response.StatusCode == System.Net.HttpStatusCode.OK)
                {
                    var result = Newtonsoft.Json.JsonConvert.DeserializeObject<NTSPResult>(response.Content);

                    var NTSPLists = result.NTSPhits;
                    Session["NTSPHitLists"] = NTSPLists;
                }
            }
        }

        public class NTSPResult
        {
            public int Count { get; set; }
            public List<NTSPhit> NTSPhits { get; set; }
        }

        public class NTSPhit
        {
            public string NTSP_FOLDER_ID { get; set; }
            public string CONTROL_NO { get; set; }
            public string FULLNAME { get; set; }
            public string DERO_TYPE { get; set; }
            public string ORD_REF_NO { get; set; }
            public DateTime? ORD_DATE { get; set; }
        }

        protected void cbpNTSPDetails_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "1")
            {
                if (string.IsNullOrEmpty(txtControlNo.Text) == false)
                {
                    Session["NTSPHitLists"] = null;
                    Session["NTSPControlNo"] = txtControlNo.Text;
                    GridNTSPHits.DataBind();
                }
            }
        }
        #endregion

        protected void cbpActions_Callback(object sender, CallbackEventArgsBase e)
        {
            var tmpActionValue = hidComplianceAction.Value;

            btnSubmit.Visible = true;
            btnNextApplication.Visible = false;

            if (string.IsNullOrEmpty(txtRemarks.Text) == false)
            {
                if (tmpActionValue == "saveComplianceDetails")
                {
                    if (cmbApproveReject.Value == "1") //approve 
                    {
                        startConfirmPW(1);
                    }
                    else if (cmbApproveReject.Value == "2") //approve w/o ntsp
                    {
                        startConfirmPW(2);
                    }
                    else if (cmbApproveReject.Value == "3")//disapprove
                    {
                        startConfirmPW(3);
                    }
                }
            }
            else
            {
                hidComplianceActionEndCalllback.Value = "input_remarks";
            }
        }

        void startConfirmPW(int action)
        {

            var username = Session["USERNAME"].ToString();
            var password = txtConfirmPW.Text;
            var isLoginValid = LoginHelper.IsValidLoginCredentials(username, password);

            if (isLoginValid)
            {
                //new start
                if (action == 1) //approve
                {
                    if (Session["NTSPHIT_CONFIRMED"].ToString() == "1") startSavingEccBVerificationAction(true); else hidComplianceActionEndCalllback.Value = "no_ntsp_hit";
                }
                else if (action == 2) //approve without ntsp
                {
                    Session["NTSPControlNo"] = ""; //clear ntsp if any
                    startSavingEccBVerificationAction(true);
                }
                else if (action == 3)
                {
                    Session["NTSPControlNo"] = ""; //for compliance
                    startSavingEccBVerificationAction(false);
                }
            }
            else
            {
                hidComplianceActionEndCalllback.Value = "wrong_password";
                lblMsg.Text = "Wrong Password!";
            }
        }

        void startSavingEccBVerificationAction(bool actApproved)
        {
            btnSubmit.Visible = false;
            btnNextApplication.Visible = true;

            var refno = hfEFormsDetails["ReferenceNo"].ToString();

            if (saveComplianceAction(refno, actApproved, Session["NTSPControlNo"].ToString()) == true)
            {
                if (cmbApproveReject.Value == "1")
                {
                    hidComplianceActionEndCalllback.Value = "success";
                    //startReleaseApplication(refno);
                }
                else if (cmbApproveReject.Value == "2")
                {
                    hidComplianceActionEndCalllback.Value = "success_nontsp";
                    //startReleaseApplication(refno);
                }
                else if (cmbApproveReject.Value == "3")
                {
                    hidComplianceActionEndCalllback.Value = "success_compliance";
                }
            }
            else
            {
                hidComplianceActionEndCalllback.Value = "failed";
            }
        }

        public class AppProfilesPassport
        {
            public string PASSPORT_NO { get; set; }
            public string LASTNAME { get; set; }
            public string FIRSTNAME { get; set; }
            public DateTime DOB { get; set; }
            public string SEX { get; set; }
            public string CITZ { get; set; }
        }

        private bool saveComplianceAction(string ReferenceNumber, bool actApproved, string ntsp_control_no)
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
                            string complianceStatus = null;
                            int complianceStatus_id = 0;
                            string deroStatusDesc = "";

                            string ApplicationID = conn.ExecuteScalar("SELECT ID FROM BI_VAIS_2.APPS WHERE REF_NO = '" + ReferenceNumber + "'").ToString();

                            if (actApproved == true)
                            {
                                deroStatusDesc = "CLEARED";
                                complianceStatus = "FOR RELEASING";
                                complianceStatus_id = 9;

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
                                    listStatus.Add(deroStatusDesc);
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

                                cmd.ArrayBindCount = 0;//pampabalik sa default

                                if (string.IsNullOrEmpty(ntsp_control_no) == false)
                                {
                                    //UPDATE NTSP_CONTROLNO
                                    var resNtspHit = (List<NTSPhit>)Session["NTSPHitLists"];

                                    if (resNtspHit != null)
                                    {
                                        foreach (var list in resNtspHit)
                                        {
                                            string strUpdate_EComplianceDeroHits_controlno = "UPDATE ECOMPLIANCE_DEROHITS SET NTSP_CONTROLNO = :NTSP_CONTROLNO WHERE REFERENCE_NO = :REFERENCE_NO AND DERO_CONTROLNO = :DERO_CONTROLNO";
                                            cmd.Parameters.Clear();
                                            cmd.CommandText = strUpdate_EComplianceDeroHits_controlno;
                                            cmd.Parameters.Add("NTSP_CONTROLNO", OracleDbType.NVarchar2).Value = ntsp_control_no;
                                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = ReferenceNumber;
                                            cmd.Parameters.Add("DERO_CONTROLNO", OracleDbType.NVarchar2).Value = list.CONTROL_NO;
                                            cmd.ExecuteNonQuery();
                                        }
                                    }
                                }

                            }
                            else
                            {
                                //for compliance
                                complianceStatus_id = 44;
                            }
                            

                            //UPDATE TRANSACTIONS TABLE  - STATUS_ID FIELD
                            string strUpdate_Transaction = "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID, DATE_UPDATED = :DATE_UPDATED WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = strUpdate_Transaction;
                            cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = complianceStatus_id;
                            cmd.Parameters.Add("DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = ReferenceNumber;
                            cmd.ExecuteNonQuery();


                            //UPDATE BI_VAIS_2 SCHEMA - APPS TABLE - STATUS FIELD
                            //query app_id
                            string strUpdate_Apps = "UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS, MODIFIED_BY = :MODIFIED_BY, MODIFIED = :MODIFIED WHERE REF_NO = :REF_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = strUpdate_Apps;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = complianceStatus_id;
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
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "VERIFY|ACTION:" + cmbApproveReject.Text; //VERIFY|ACTIONTAKEN
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = txtRemarks.Text;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USERNAME"].ToString(); ;
                            cmd.ExecuteNonQuery();

                            transaction.Commit();

                            tempBool = true;
                        }
                        catch (Exception ex)
                        {
                            var tmpEx = ex.ToString();
                            transaction.Rollback();
                            tempBool = false;
                            hidComplianceActionEndCalllback.Value = "failed";
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }
        }
    }
}
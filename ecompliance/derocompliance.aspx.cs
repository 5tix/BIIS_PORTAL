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
using static BIIS_PORTAL.ecompliance.clsderocompliance;
using RestSharp;
using DevExpress.Web;

namespace BIIS_PORTAL.ecompliance
{
    public partial class derocompliance : System.Web.UI.Page
    {

        clsderocompliance dc = new clsderocompliance();
        string systemcentralurl = "http://localhost:57425/";
        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST - LAYDIA, Z";

            string user_loc_code = null;
            if (Session["USER_LOC_CODE"] != null) user_loc_code = Session["USER_LOC_CODE"].ToString();

            if (string.IsNullOrEmpty(user_loc_code) == false)
            {
                MainGrid.DataBind();
            }
        }

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var tmpDOB = hidSelDOB.Value;
            lblSelRefNo.Text = hidSelRefNo.Value;
            lblSelPassportNo.Text = "Passport No.: " + hidSelPassportNo.Value;
            lblSelFullname.Text = "Applicant Name: " + hidSelFullname.Value;
            lblSelDOB.Text = "DOB: " + tmpDOB; //Convert.ToDateTime(tmpDOB).ToString("MMM dd, yyyy");
            lblSelCitz.Text = "Citizenship: " + hidSelCitz.Value;

            var tempParam = e.Parameter.ToString();

            if (tempParam == "1")
            {
                Session["NTSPHitLists"] = null;
                Session["NTSPControlNo"] = null;
                Session["NTSPHIT_CONFIRMED"] = "0";
                GridDeroHits.DataBind();
            }
            else
            {
                
                GridDeroHits.DataBind();
            }
                
            
        }

        #region "main grid"

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await dc.GetMainGridLists("FOR COMPLIANCE");
        }

        protected void MainGrid_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {

        }

 

        #endregion

        #region "derogatory records"
        protected async void GridDeroHits_DataBinding(object sender, EventArgs e)
        {
            GridDeroHits.DataSource = await startDeroSearching();
        }

        protected void GridDeroHits_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "CONTROLNO")
            {
                var tmpDeroHit_ControlNo = e.GetValue("CONTROLNO").ToString();

                var resNtspHit = (List<NTSPHitList>)Session["NTSPHitLists"];

                if (resNtspHit != null)
                {
                    if (resNtspHit.Exists(w => w.CONTROL_NO == tmpDeroHit_ControlNo))
                    {
                        Session["NTSPHIT_CONFIRMED"] = "1";
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#FFFF8F");
                    }
                }
                
                //if (e.GetValue("CONTROLNO").ToString() == "0001BLO021210000057") e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#C1E3ED");
            }
        }

        public async Task<IEnumerable<DeroHitList>> startDeroSearching()
        {
            try
            {
                //string fullname = "JIALING CAI";
                //DateTime dob = Convert.ToDateTime("12/05/1975");
                //string passportno = "G38673121";
                //string dob1 = dob.ToString("yyyyMMdd");

                //string fullname = "ZHANG LIANG";
                //DateTime dob = Convert.ToDateTime("12/05/1975");
                //string passportno = "G38673122";
                //string dob1 = dob.ToString("yyyyMMdd");

                string fullname = hidSelFullname.Value;
                DateTime dob = Convert.ToDateTime(hidSelDOB.Value);
                string passportno = hidSelPassportNo.Value;
                string dob1 = dob.ToString("yyyyMMdd");


                var client = new RestClient(systemcentralurl + "api/onlineapplication/dero/query");
                var request = new RestRequest(Method.POST);
                request.AddHeader("Content-Type", "application/json");
                var body = new
                {
                    Name = fullname,
                    BirthDate = dob1,
                    PassportNumber = passportno
                };
                request.AddJsonBody(body);

                var response = client.Execute(request);
                var tempResponse = response.Content;
                if (response.StatusCode == System.Net.HttpStatusCode.OK)
                {
                    var result = Newtonsoft.Json.JsonConvert.DeserializeObject<DeroResult>(response.Content);

                    var deroLists = result.DeroHits;
                    List<DeroHitList> DeroHitLists = new List<DeroHitList>();
                    foreach (var list in deroLists)
                    {
                        var tempDeroControlNo = list.ControlNumber.ToString();

                        DeroHitLists.Add(new DeroHitList() { CONTROLNO = tempDeroControlNo, SURNAME = list.Surname.ToString(), FIRSTNAME = list.Firstname.ToString(), DOB = list.Birthday, CITZ = list.Citz, PASSPORT_NO = list.PassportNo });
                    }
                    cbPanelAction.Value = "200"; //OK
                    return DeroHitLists;
                }
                else
                {
                    cbPanelAction.Value = "400"; //ERROR
                    return null;
                }
            }
            catch (Exception ex)
            {
                var tmpex = ex.ToString();
                cbPanelAction.Value = "400"; //ERROR
                return null;
            }
        }

        public class DeroHitList
        {
            public string CONTROLNO { get; set; }
            public string SURNAME { get; set; }
            public string FIRSTNAME { get; set; }
            public DateTime? DOB { get; set; }
            public string CITZ { get; set; }
            public string PASSPORT_NO { get; set; }
        }

        public class DeroResult
        {
            public int Count { get; set; }
            public Derohit[] DeroHits { get; set; }
        }

        public class Derohit
        {
            public float Score { get; set; }
            public string ControlNumber { get; set; }
            public string Surname { get; set; }
            public string Firstname { get; set; }
            public DateTime? Birthday { get; set; }
            public string Citz { get; set; }
            public string PassportNo { get; set; }
        }
        #endregion

        #region "NTSP Records"
        protected async void GridNTSPHits_DataBinding(object sender, EventArgs e)
        {
            Session["NTSPHIT_CONFIRMED"] = "0";
            GridNTSPHits.DataSource = await startNTSPSearching();
        }

        protected void GridNTSPHits_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {

        }

        public async Task<IEnumerable<NTSPHitList>> startNTSPSearching()
        {
            string valControlNo = txtControlNo.Text;
            //lblSearchedNTSPControlNo.Text = "NTSP Control No.: " + valControlNo;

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
                    List<NTSPHitList> NTSPHitLists = new List<NTSPHitList>();
                    foreach (var list in NTSPLists)
                    {
                        NTSPHitLists.Add(new NTSPHitList() { NTSP_FOLDER_ID = list.NTSP_FOLDER_ID.ToString(), CONTROL_NO = list.CONTROL_NO.ToString(), FULLNAME = list.FULLNAME.ToString(), DERO_TYPE = list.DERO_TYPE, ORD_REF_NO = list.ORD_REF_NO, ORD_DATE = list.ORD_DATE });
                    }
                    Session["NTSPHitLists"] = NTSPHitLists;
                    return NTSPHitLists;
                }
                else return null;
            }
            else return null;
        }

        public class NTSPHitList
        {
            public string NTSP_FOLDER_ID { get; set; }
            public string CONTROL_NO { get; set; }
            public string FULLNAME { get; set; }
            public string DERO_TYPE { get; set; }
            public string ORD_REF_NO { get; set; }
            public DateTime? ORD_DATE { get; set; }
        }

        public class NTSPResult
        {
            public int Count { get; set; }
            public NTSPhit[] NTSPhits { get; set; }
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
                    Session["NTSPControlNo"] = txtControlNo.Text;
                    GridNTSPHits.DataBind();
                }
            }
            else
            {

            }
                
        }
        #endregion

        protected void cbpActions_Callback(object sender, CallbackEventArgsBase e)
        {
            var tmpActionValue = hidComplianceAction.Value;

            btnSubmit.Visible = true;
            btnNextApplication.Visible = false;
            if (tmpActionValue == "saveComplianceDetails")
            {
                //with hit
                if (Session["NTSPHIT_CONFIRMED"].ToString() == "1")
                {
                    btnSubmit.Visible = false;
                    btnNextApplication.Visible = true;
                    bool actApproved = false;

                    if (cmbApproveReject.Text == "APPROVE") actApproved = true; else actApproved = false;   


                    if (saveComplianceAction(hidSelRefNo.Value, actApproved, Session["NTSPControlNo"].ToString()) == true)
                    {
                        if (cmbApproveReject.Text == "APPROVE") hidComplianceActionEndCalllback.Value = "success"; else hidComplianceActionEndCalllback.Value = "success_rejected";
                    }
                    else
                    {
                        hidComplianceActionEndCalllback.Value = "failed";
                    }


                    

                }
                else
                {
                    hidComplianceActionEndCalllback.Value = "no_ntsp_hit";
                }

            }

        }

        private bool saveComplianceAction(string reference_no, bool actApproved, string ntsp_control_no)
        {
            bool tempBool;
            using (var conn = dc.GetConnection())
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

                            if (actApproved == true) {
                                complianceStatus = "FOR RELEASING";
                                complianceStatus_id = 9;
                            }
                            else
                            {
                                complianceStatus = "DENIED";
                                complianceStatus_id = 101;
                            }
                                

                            //UPDATE ECOMPLIANCE TABLE - STATUS FIELD
                            string strUpdate_ECompliance = "UPDATE ECOMPLIANCE SET STATUS = :STATUS, UP_DATE = :UP_DATE WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = strUpdate_ECompliance;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = complianceStatus;
                            cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = reference_no;
                            cmd.ExecuteNonQuery();

                            //UPDATE TRANSACTIONS TABLE  - STATUS_ID FIELD
                            string strUpdate_Transaction = "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID, DATE_UPDATED = :DATE_UPDATED WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = strUpdate_Transaction;
                            cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = complianceStatus_id;
                            cmd.Parameters.Add("DATE_UPDATED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = reference_no;
                            cmd.ExecuteNonQuery();


                            if (actApproved == true)
                            {
                                //UPDATE ECOMPLIANCE_DEROHITS TABLE - STATUS FIELD
                                string strUpdate_EComplianceDeroHits = "UPDATE ECOMPLIANCE_DEROHITS SET STATUS = :STATUS, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE REFERENCE_NO = :REFERENCE_NO";
                                cmd.Parameters.Clear();
                                cmd.CommandText = strUpdate_EComplianceDeroHits;
                                cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "CLEARED";
                                cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                                cmd.Parameters.Add("UP_DATE", OracleDbType.Date).Value = DateTime.Now;
                                cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = reference_no;
                                cmd.ExecuteNonQuery();

                                //UPDATE NTSP_CONTROLNO
                                var resNtspHit = (List<NTSPHitList>)Session["NTSPHitLists"];

                                if (resNtspHit != null)
                                {
                                    foreach (var list in resNtspHit)
                                    {
                                        string strUpdate_EComplianceDeroHits_controlno = "UPDATE ECOMPLIANCE_DEROHITS SET NTSP_CONTROLNO = :NTSP_CONTROLNO WHERE REFERENCE_NO = :REFERENCE_NO AND DERO_CONTROLNO = :DERO_CONTROLNO";
                                        cmd.Parameters.Clear();
                                        cmd.CommandText = strUpdate_EComplianceDeroHits_controlno;
                                        cmd.Parameters.Add("NTSP_CONTROLNO", OracleDbType.NVarchar2).Value = ntsp_control_no;
                                        cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = reference_no;
                                        cmd.Parameters.Add("DERO_CONTROLNO", OracleDbType.NVarchar2).Value = list.CONTROL_NO;
                                        cmd.ExecuteNonQuery();
                                    }
                                }

                            }
                               

                            ////UPDATE BI_VAIS_2 SCHEMA - APPS TABLE - STATUS FIELD
                            ////query app_id
                            //string strUpdate_Apps = "UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS, MODIFIED_BY = :MODIFIED_BY, MODIFIED = :MODIFIED WHERE REF_NO = :REF_NO";
                            //cmd.Parameters.Clear();
                            //cmd.CommandText = strUpdate_Apps; 
                            //cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = complianceStatus_id;
                            //cmd.Parameters.Add("MODIFIED_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            //cmd.Parameters.Add("MODIFIED", OracleDbType.Date).Value = DateTime.Now;
                            //cmd.Parameters.Add("REF_NO", OracleDbType.NVarchar2).Value = reference_no;
                            //cmd.ExecuteNonQuery();

                            ////INSERT APP_ACTIONS
                            //string ApplicationID = conn.ExecuteScalar("SELECT ID FROM BI_VAIS_2.APPS WHERE REF_NO = '" + reference_no + "'").ToString();

                            //string strInsert_AppAction = "INSERT INTO BI_VAIS_2.APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            //cmd.Parameters.Clear();
                            //cmd.CommandText = strInsert_AppAction;
                            //cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                            //cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = Session["USERNAME"].ToString();
                            //cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                            //cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "SAVE COMPLIANCE ACTION [" + complianceStatus + "]";
                            //cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = txtRemarks.Text;
                            //cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USERNAME"].ToString(); ;
                            //cmd.ExecuteNonQuery();


                            transaction.Commit();
                            tempBool = true;
                        }
                        catch (Exception ex)
                        {
                            var tmpEx = ex.ToString();
                            tempBool = false;
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }
        }
    }
}
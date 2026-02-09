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
using static BIIS_PORTAL.annualreport.models.GenerateID;
using System.Web.Services;
using System.Text;

namespace BIIS_PORTAL.annualreport
{
    public partial class eval_specificyear : System.Web.UI.Page
    {
        EvaluationModel em = new EvaluationModel();
        EvaluationClass ec = new EvaluationClass();
        EvaluationQuery eq = new EvaluationQuery();
        GenerateID GenID = new GenerateID();

        protected void Page_Load(object sender, EventArgs ep)
        {

            //dtcmd_prCitz.UpdateCommand = "";
            //dtcmd_prCitz.DataBind();
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST - LAYDIA, Z";

            //Session["PRINT_DOB"] = Convert.ToDateTime(DateTime.Now).ToString("MM/dd/yyyy");
            //Session["PRINT_CITZ"] = "South Korea Test";
            //Session["PRINT_FULLNAME"] = "TEST NAME";
            //Session["PRINT_TYPECODE"] = "086";
            //Session["PRINT_REFNO"] = hidRefNo.Value;
            //string strAssessor = ec.GetFullnameSubstring(Session["FULLNAME"].ToString());
            //END TEST

            if (!IsPostBack)
            {
                string user_loc_code = null;
                if (Session["USER_LOC_CODE"] != null) user_loc_code = Session["USER_LOC_CODE"].ToString();

                if (string.IsNullOrEmpty(user_loc_code) == false)
                {
                    lblUserLocation.Text = Session["USER_LOC_NAME"].ToString();
                    lblUser_Location.Text = "Location: " + Session["USER_LOC_NAME"].ToString();
                    lblUser_Name.Text = "User: " + Session["USERNAME"].ToString();
                    LoadDropDownPaymentTemplate();
                }
                else lblUserLocation.Text = "LOCATION NOT FOUND";
            }

            //string user_loc_code = null;
            //if (Session["USER_LOC_CODE"] != null) user_loc_code = Session["USER_LOC_CODE"].ToString();

            //if (string.IsNullOrEmpty(user_loc_code) == false)
            //{
            //    MainGrid.DataBind();
            //    lblUserLocation.Text = Session["USER_LOC_NAME"].ToString();
            //    lblUser_Location.Text = "Location: " + Session["USER_LOC_NAME"].ToString();
            //    lblUser_Name.Text = "User: " + Session["USERNAME"].ToString();
            //    LoadDropDownPaymentTemplate();
            //}
            //else lblUserLocation.Text = "LOCATION NOT FOUND";
        }

        public void LoadDropDownPaymentTemplate()
        {
            //condition on remote location
            var tmp1 = ec.sinQuery2("SELECT IS_REMOTE FROM BI_PORTAL.LOCATION WHERE LOCATION_CODE = '" + Session["USER_LOC_CODE"] + "'");
            int is_remote = Convert.ToInt32(tmp1);

            //int is_remote = 0;//for test only
            if (is_remote == 0)
            {
                sqlFeesTempAnnualReport.SelectCommand = "SELECT * FROM FEES_TMP WHERE APPTYPE_ID='086' AND STATUS='1' ORDER BY POS ASC";
            }
            else
            {
                sqlFeesTempAnnualReport.SelectCommand = "SELECT * FROM FEES_TMP WHERE APPTYPE_ID='086' AND STATUS='2' ORDER BY POS ASC";
            }
            cmbFeesTempAnnualReport.DataSourceID = "sqlFeesTempAnnualReport";

        }

        //[WebMethod]
        //public static void CameraMethod(string imageUrl)
        //{
        //    //finalUrl = imageUrl;
        //    finalUrl = imageUrl.Substring(imageUrl.IndexOf(",") + 1);
        //    //Session["finalUrl"] = imageUrl.Substring(imageUrl.IndexOf(",") + 1);
        //}

        #region "bindings"                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            #region "Databindings"
        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await eq.GetMainGridLists(txtSearchBox.Text);
        }
        protected void gridARpayments_DataBinding(object sender, EventArgs e)
        {
            getARPaymentLists(hidIcardNo.Value);
        }
        protected void gridARNotes_DataBinding(object sender, EventArgs e)
        {
            getARNotes(hidIcardNo.Value);
        }
        protected async void vGridOLAppDetails_DataBinding(object sender, EventArgs e)
        {
            vGridOLAppDetails.DataSource = await eq.GetOLAppDetails(hidArisRegIdId.Value);
        }

        protected async void vGridOLPassportDet_DataBinding(object sender, EventArgs e)
        {
            vGridOLPassportDet.DataSource = await eq.GetOLPassportDetails(hidArisRegIdId.Value);
        }

        protected async void vGridOLAddress_DataBinding(object sender, EventArgs e)
        {
            vGridOLAddress.DataSource = await eq.GetOLAddressInfo(hidArisRegIdId.Value);
        }

        protected async void vGridOLSpouse_DataBinding(object sender, EventArgs e)
        {
            vGridOLSpouse.DataSource = await eq.GetOLSpouseInfo(hidArisRegIdId.Value);
        }

        protected async void vGridOLPetitioner1_DataBinding(object sender, EventArgs e)
        {
            vGridOLPetitioner1.DataSource = await eq.GetOLPetitioner1(hidArisRegIdId.Value);
        }

        protected async void vGridOLPetitioner2_DataBinding(object sender, EventArgs e)
        {
            vGridOLPetitioner2.DataSource = await eq.GetOLPetitioner2(hidArisRegIdId.Value);
        }

        protected async void gridOLDependents_DataBinding(object sender, EventArgs e)
        {
            gridOLDependents.DataSource = await eq.GetOLDependents(hidArisRegIdId.Value);
        }
        protected async void gridPaymentVer_DataBinding(object sender, EventArgs e)
        {
            if (prSearchBy.Value == "")
            {
                gridPaymentVer.DataSource = null;
            }
            else if (prSearchBy.Value == "Applic ID")
            {
                gridPaymentVer.DataSource = await eq.GetPaymentVerificationSearchBy_ApplicID(prSearchExact.Text);
            }
            else if (prSearchBy.Value == "OR Number")
            {
                gridPaymentVer.DataSource = await eq.GetPaymentVerificationSearchBy_ORNO(prSearchExact.Text);
            }
            else if (prSearchBy.Value == "Details")
            {
                var tempQry = "SELECT DISTINCT APPLIC_ID, LASTNAME || ', ' || FIRSTNAME || ' ' || MIDDLENAME AS FULLNAME, BDATE, CTRY_CITZ, APPLIC_DESC, ORNO, ORDATE FROM ANNUALREPORT_MASTER WHERE (LASTNAME LIKE '%" + prSearch_Lastname.Text + "%' OR FIRSTNAME LIKE '%" + prSearch_Firstname.Text + "%')";
                tempQry += " AND (LASTNAME LIKE '%" + prSearch_Lastname.Text + "%' OR FIRSTNAME LIKE '%" + prSearch_Lastname.Text + "%')";
                tempQry += " AND (LASTNAME LIKE '%" + prSearch_Firstname.Text + "%' OR FIRSTNAME LIKE '%" + prSearch_Firstname.Text + "%')";

                DateTime temp;
                if (DateTime.TryParse(prDOB.Text, out temp))
                {
                    tempQry += " AND TO_CHAR(BDATE,'dd/MM/yyyy') ='" + prDOB.Text + "'";
                }

                var asfdas = prCitz.Value;
                if (prCitz.Value != null)
                {
                    tempQry += " AND CTRY_CITZ ='" + prCitz.Value + "'";
                }
                gridPaymentVer.DataSource = await eq.GetPaymentVerificationSearchBy_Details(tempQry);
            }

        }
        #endregion

        protected void cbpGetDetails_Callback(object sender, CallbackEventArgsBase e)
        {
            //var varCheckPaperBased = hidACRPaperBased.Value;

            var tempParam = e.Parameter.ToString();

            if (tempParam == "SearchRef")
            {
                MainGrid.DataBind();
                cbPanelAction.Value = "000";
            }
            else if (tempParam == "StartTrans")
            {
                hidCapturedImg.Value = "";
                Session["profile_id_id"] = "";
                Session["profile_id_ds"] = "";
                Session["gridARpayments_result"] = null;

                if (getIcardDetails(hidIcardNo.Value) == true)
                {
                    Session["profile_id_ds"] = "ICARD";
                    lblSelRefNo.Text = hidRefNo.Value;
                    lblSelAppTypeName.Text = hidAppTypeName.Value + " " + DateTime.Now.Year.ToString();
                    lblSelICardNo.Text = "I-Card No.: " + hidIcardNo.Value;
                }
                else
                {
                    if (cbPanelAction.Value == "404") //no data found, check if paper based or not. if paper based, pull out data from eservices
                    {
                        if (hidACRPaperBased.Value == "1")
                        {
                            if (getRegistrationDetails_paperBased() == true)
                            {
                                Session["profile_id_ds"] = "ESERVICES";
                                Session["profile_id_id"] = hidArisRegIdId.Value;
                                lblSelRefNo.Text = hidRefNo.Value;
                                lblSelAppTypeName.Text = hidAppTypeName.Value + " " + DateTime.Now.Year.ToString();
                                lblSelICardNo.Text = "I-Card No.: " + hidIcardNo.Value;
                            }
                        }
                    }
                    //show popup message that icard number does not exist
                }
            }


            //finalUrl = null;
            //profile_id_id = null;
            //profile_id_ds = null;
            //Session["finalUrl"] = "";
            //hidCapturedImg.Value = "";
            //Session["profile_id_id"] = "";
            //Session["profile_id_ds"] = "";
            //Session["gridARpayments_result"] = null;

            //if (getIcardDetails(hidIcardNo.Value) == true)
            //{
            //    Session["profile_id_ds"] = "ICARD";
            //    lblSelRefNo.Text = hidRefNo.Value;
            //    lblSelAppTypeName.Text = hidAppTypeName.Value + " " + DateTime.Now.Year.ToString();
            //    lblSelICardNo.Text = "I-Card No.: " + hidIcardNo.Value;
            //}
            //else
            //{
            //    if (cbPanelAction.Value == "404") //no data found, check if paper based or not. if paper based, pull out data from eservices
            //    {
            //        if (hidACRPaperBased.Value == "1")
            //        {
            //            if (getRegistrationDetails_paperBased() == true)
            //            {
            //                Session["profile_id_ds"] = "ESERVICES";
            //                Session["profile_id_id"] = hidArisRegIdId.Value;
            //                lblSelRefNo.Text = hidRefNo.Value;
            //                lblSelAppTypeName.Text = hidAppTypeName.Value + " " + DateTime.Now.Year.ToString();
            //                lblSelICardNo.Text = "I-Card No.: " + hidIcardNo.Value;
            //            }
            //        }
            //    }
            //    //show popup message that icard number does not exist
            //}


            //var varCheckPaperBased = hidACRPaperBased.Value;
            //finalUrl = null;
            //if (hidACRPaperBased.Value == "0")
            //{
            //    if (getIcardDetails(hidIcardNo.Value) == true)
            //    {
            //        lblSelRefNo.Text = hidRefNo.Value;
            //        lblSelAppTypeName.Text = hidAppTypeName.Value + " " + DateTime.Now.Year.ToString();
            //        lblSelICardNo.Text = "I-Card No.: " + hidIcardNo.Value;
            //    }
            //    else
            //    {
            //        //show popup message that icard number does not exist
            //    }
            //}
            //else
            //{
            //    if (getRegistrationDetails_paperBased() == true)
            //    {
            //        lblSelRefNo.Text = hidRefNo.Value;
            //        lblSelAppTypeName.Text = hidAppTypeName.Value + " " + DateTime.Now.Year.ToString();
            //        lblSelICardNo.Text = "I-Card No.: " + hidIcardNo.Value;
            //    }
            //    else
            //    {
            //        //show popup message that 
            //    }
            //}

        }

        private Boolean getRegistrationDetails_paperBased()
        {
            bool tempBool;
            using (var conn = ec.GetConnection())
            {
                conn.Open();
                using (var cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    //cmd.CommandText = "SELECT * FROM ARIS_REGISTRATIONS ar INNER JOIN ARIS_PROFILE ap ON ap.REG_ID = AR.ID INNER JOIN ARIS_ADDRESS_DETAILS ad ON ad.REG_ID = ar.ID WHERE ar.ID = :ID";
                    cmd.CommandText = "SELECT ar.ID, apd.PASSPORT_NO, ap.LAST_NAME, ap.FIRST_NAME, ap.MIDDLE_NAME, ap.DOB, ap.GENDER, ap.CIVIL_STATUS, ar.ICARD_NO, ar.AUTHORIZED_STAY, ap.COUNTRY_CITIZENSHIP, ad.RESIDENTIAL_ADDRESS, ar.DOCUMENT_ISSUED_AT, c.COUNTRY_NAME, c.ALPHA_CODE_3 FROM ARIS_REGISTRATIONS ar INNER JOIN ARIS_PROFILE ap ON ap.REG_ID = AR.ID INNER JOIN ARIS_ADDRESS_DETAILS ad ON ad.REG_ID = ar.ID INNER JOIN ARIS_PASSPORT_DETAILS apd ON apd.REG_ID = ar.ID INNER JOIN COUNTRIES c ON c.COUNTRY_NAME = apd.COUNTRY_ISSUED WHERE ar.ID = :ID";
                    cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = hidArisRegIdId.Value;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {

                                var tempDOB = Convert.ToDateTime(dr["DOB"].ToString()).ToString("MM/dd/yyyy");
                                lblICFullname.Text = dr["LAST_NAME"].ToString() + ", " + dr["FIRST_NAME"].ToString();

                                int tmpAge = ec.CalculateAge(Convert.ToDateTime(dr["DOB"].ToString()));
                                lblICDOBG.Text = "DOB: " + tempDOB + " | Age :" + tmpAge.ToString();
                                hidAge.Value = tmpAge.ToString();

                                lblICGender.Text = "Gender: " + dr["GENDER"].ToString();
                                lblICGender.Text += " | Civil Status: " + dr["CIVIL_STATUS"].ToString();
                                lblICSSRN.Text = "";

                                lblICard.Text = dr["ICARD_NO"].ToString();
                                hidActiveIcardNo.Value = dr["ICARD_NO"].ToString();
                                lblICAuthStay.Text = dr["AUTHORIZED_STAY"].ToString();
                                lblICCitz.Text = dr["COUNTRY_CITIZENSHIP"].ToString();
                                lblICAddress.Text = dr["RESIDENTIAL_ADDRESS"].ToString();

                                //lblICIssuedAt.Text = dr["DOCUMENT_ISSUED_AT"].ToString() + " (" + Convert.ToDateTime(dr["DOCUMENT_ISSUED_DATE"].ToString()).ToString("MMM.dd,yyyy") + ")";
                                lblICIssuedAt.Text = dr["DOCUMENT_ISSUED_AT"].ToString(); //+ " (" + Convert.ToDateTime(dr["DOCUMENT_ISSUED_DATE"].ToString()).ToString("MMM.dd,yyyy") + ")";
                                lblICStatus.Text = "ACR PAPER BASED"; //prod 

                                Session["PRINT_DOB"] = Convert.ToDateTime(dr["DOB"].ToString()).ToString("MM/dd/yyyy");
                                Session["PRINT_CITZ"] = dr["COUNTRY_CITIZENSHIP"].ToString();
                                Session["PRINT_FULLNAME"] = dr["LAST_NAME"].ToString() + ", " + dr["FIRST_NAME"].ToString();
                                Session["PRINT_TYPECODE"] = hidAppTypeId.Value;
                                Session["PRINT_REFNO"] = hidRefNo.Value;
                                cbPanelAction.Value = "200"; //OK

                                string gender = dr["GENDER"].ToString();
                                string gender1 = gender.Substring(0, 1);

                                ACRICardModel acrmodel = new ACRICardModel();

                                acrmodel.SSRNID = "";
                                acrmodel.PASSPORT_NUM = dr["PASSPORT_NO"].ToString();
                                acrmodel.LASTNAME = dr["LAST_NAME"].ToString();
                                acrmodel.GIVENNAME = dr["FIRST_NAME"].ToString();
                                acrmodel.MIDDLENAME = dr["MIDDLE_NAME"].ToString();
                                acrmodel.BIRTHDATE = Convert.ToDateTime(dr["DOB"].ToString());
                                acrmodel.COUNTRYCODE = dr["ALPHA_CODE_3"].ToString();
                                acrmodel.GENDER = gender1;
                                Session["acrmodel"] = acrmodel;

                                tempBool = true;
                            }
                            else
                            {
                                cbPanelAction.Value = "400"; //ERROR
                                tempBool = false;

                            }
                        }
                        catch (Exception ex)
                        {
                            cbPanelAction.Value = "400"; //ERROR
                            tempBool = false;
                        }

                    }
                }
                conn.Close();
                return tempBool;
            }

        }

        #region "Icard API Details"
        public class ACRICardModel
        {
            public string SSRNID { get; set; }
            public string APPLICATION_ID { get; set; }
            public string ACRNUMBER { get; set; }
            public string LASTNAME { get; set; }
            public string GIVENNAME { get; set; }
            public string MIDDLENAME { get; set; }
            public string ALIASNAME { get; set; }
            public string CIVILSTATUS { get; set; }
            public string SPOUSENAME { get; set; }
            public string SPOUSENATIONALITY { get; set; }
            public string FULLNAME { get; set; }
            public string NATIONALITY { get; set; }
            public DateTime BIRTHDATE { get; set; }
            public string BIRTHPLACE { get; set; }
            public string AGE { get; set; }
            public string GENDER { get; set; }
            public string PASSPORT_NUM { get; set; }
            public string PASSPORT_ISSUEDATE { get; set; }
            public string PASSPORT_EXPIRYDATE { get; set; }
            public string VISA_VALIDITY { get; set; }
            public string VISA_NUMBER { get; set; }
            public string VISA_DATE { get; set; }
            public string VISA_CONSULATE { get; set; }
            public string VISA_TYPE { get; set; }
            public string VISA_CATEGORY { get; set; }
            public string ACR_ISSUEDATE { get; set; }
            public string ACR_ISSUEPLACE { get; set; }
            public string RESIDENCE_CERT_NUM { get; set; }
            public string RESIDENCE_CERT_NUM_DATE { get; set; }
            public string ADDRESS1 { get; set; }
            public string ADDRESS2 { get; set; }
            public string TOWN { get; set; }
            public string CITY { get; set; }
            public string ZIPCODE { get; set; }
            public string FULL_ADDRESS { get; set; }
            public string PROCESS_STATUS { get; set; }
            public string ACTIVE_STATUS { get; set; }
            public string REPROCESS_STATUS { get; set; }
            public string COUNTRYNAME { get; set; }
            public string COUNTRYCODE { get; set; }
            public string ACTIVE_STATUS_DESC { get; set; }
            public string SPOUSE_COUNTRYNAME { get; set; }
            public byte[] FRONT_IMG { get; set; }
            public string SIDE_IMG { get; set; }
            public string SIGNATURE_IMG { get; set; }
            public string UNPAID_AR { get; set; }
        }

        public Boolean getIcardDetails(string icardno)
        {
            string tempJsonResp = ec.GetWR(ec.URI_Icard_GetInfo + icardno);

            if (tempJsonResp != null)
            {
                //check if response contains error word
                if (tempJsonResp.Contains("NO RECORD") == false)
                {
                    try
                    {
                        var acrmodel = Newtonsoft.Json.JsonConvert.DeserializeObject<ACRICardModel>(tempJsonResp);
                        Session["acrmodel"] = acrmodel;

                        ProfileImage.ContentBytes = acrmodel.FRONT_IMG;
                        lblICFullname.Text = acrmodel.FULLNAME;
                        lblICDOBG.Text = "DOB: " + acrmodel.BIRTHDATE.ToString("MMM dd yyyy") + " | Age: " + acrmodel.AGE;
                        hidAge.Value = acrmodel.AGE;

                        if (acrmodel.GENDER == "M") lblICGender.Text = "Gender: MALE"; else lblICGender.Text = "Gender: FEMALE";
                        lblICGender.Text += " | Civil Status: " + acrmodel.CIVILSTATUS;
                        lblICSSRN.Text = "SSRN: " + acrmodel.SSRNID;
                        hidSSRNID.Value = acrmodel.SSRNID;


                        lblICard.Text = acrmodel.ACRNUMBER + " (" + acrmodel.ACTIVE_STATUS_DESC + ")";

                        string tmpActiveIcardNo = acrmodel.ACRNUMBER;
                        string tmpReplacedActiveIcardNo = tmpActiveIcardNo.Replace(" ", "");
                        hidActiveIcardNo.Value = tmpReplacedActiveIcardNo;

                        lblICAuthStay.Text = acrmodel.VISA_TYPE + " | " + acrmodel.VISA_VALIDITY;
                        lblICCitz.Text = acrmodel.COUNTRYNAME;
                        lblICAddress.Text = acrmodel.FULL_ADDRESS;

                        lblICIssuedAt.Text = acrmodel.ACR_ISSUEPLACE + " (" + Convert.ToDateTime(acrmodel.ACR_ISSUEDATE).ToString("MMM.dd,yyyy") + ")";
                        lblICStatus.Text = acrmodel.ACTIVE_STATUS_DESC;

                        Session["PRINT_DOB"] = acrmodel.BIRTHDATE;
                        Session["PRINT_CITZ"] = acrmodel.COUNTRYNAME;
                        Session["PRINT_FULLNAME"] = lblICFullname.Text;
                        Session["PRINT_TYPECODE"] = hidAppTypeId.Value;
                        Session["PRINT_REFNO"] = hidRefNo.Value;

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

        public Boolean getARPaymentLists(string icardno)
        {
            string tempJsonResp = ec.GetWR(ec.URI_Icard_GetARLists + icardno);

            if (tempJsonResp != null)
            {
                try
                {
                    dynamic dynJson = JsonConvert.DeserializeObject(tempJsonResp);
                    var result = new List<AR_Payment_List>();
                    foreach (var item in dynJson)
                    {
                        var tempReportYear = item.ReportYear;
                        var tempMORNO = item.MORNO;
                        var tempOfficerName = item.OfficerName;
                        var tempRemarks = item.Remarks;
                        var tempReportDate = item.ReportDate;
                        var tempStatus = item.STATUS_DESC;

                        result.Add(new AR_Payment_List() { YEAR = tempReportYear, ORNUMBER = tempMORNO, OFFICER = tempOfficerName, REMARKS = tempRemarks, REPDATE = tempReportDate, STATUS_DESC = tempStatus });
                    }

                    Session["gridARpayments_result"] = result;
                    gridARpayments.DataSource = result;

                    return true;
                }
                catch (Exception ex)
                {
                    return false;
                }
            }
            else
            {
                Session["gridARpayments_result"] = null;
                return false;
            }


        }

        public Boolean getARNotes(string icardno)
        {
            try
            {
                string tempJsonResp = ec.GetWR(ec.URI_Icard_LoadNotes + icardno);

                if (tempJsonResp != null)
                {
                    dynamic dynJson = JsonConvert.DeserializeObject(tempJsonResp);
                    var result = new List<AR_Notes>();
                    foreach (var item in dynJson)
                    {
                        var tempDate = item.NOTEDDATE;
                        var tempOfficerName = item.OfficerName;
                        var tempRemarks = item.Remarks;

                        result.Add(new AR_Notes() { NOTEDATE = tempDate, OFFICER = tempOfficerName, REMARKS = tempRemarks });
                    }
                    gridARNotes.DataSource = result;
                    return true;
                }
                else
                {
                    return false;
                }
            }
            catch (Exception ex)
            {
                return false;
            }

        }

        #endregion

        protected void cbpPopupAction_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "ACRInfo")
            {
                gridARNotes.DataBind();
            }
            else if (tempParam == "OnlineApp")
            {
                vGridOLAppDetails.DataBind();
                vGridOLPassportDet.DataBind();
                vGridOLAddress.DataBind();
                vGridOLSpouse.DataBind();
                vGridOLPetitioner1.DataBind();
                vGridOLPetitioner2.DataBind();
                gridOLDependents.DataBind();
            }
            else if (tempParam == "UpdatePayment")
            {
                ClearUpdatePaymentForm();
                initiateUpYearSession();
                fillcomboboxYear_UpdatePayment();
            }
            else if (tempParam == "AddARYear")
            {
                //Display Added year in textbox
                if (upPaymentYear.Text != "")
                {
                    upARAddedYear.Text = upPaymentYear.Value + " " + upARAddedYear.Text;
                    var ast = (List<String>)Session["resYear_Payment_update"];
                    ast.Add(upPaymentYear.Text);
                    Session["resYear_Payment_update"] = ast;
                    upPaymentYear.Text = "";
                }
                fillcomboboxYear_UpdatePayment();
            }
            else if (tempParam == "save_update_ar_payments")
            {
                startUpdating_AnnualReport_Payments();
            }
            else if (tempParam == "PaymentVerification")
            {
                prSearchBy.SelectedIndex = -1;
                clearPaymentVerificationSearchForm();
                gridPaymentVer.DataBind();
            }
            else if (tempParam == "searchbySelChange")
            {
                clearPaymentVerificationSearchForm();
                pSearchBy();
            }
            else if (tempParam == "prStartSearch")
            {
                pSearchBy();
                gridPaymentVer.DataBind();
            }
        }

        private void pSearchBy()
        {
            prSearchExact.Visible = false;
            pnlPRSearchBy_Details.Visible = false;
            if (prSearchBy.Value == "Applic ID")
            {
                prSearchExact.Visible = true;
                prSearchExact.Caption = "Applic ID";

            }
            else if (prSearchBy.Value == "OR Number")
            {
                prSearchExact.Visible = true;
                prSearchExact.Caption = "OR Number";
            }
            else if (prSearchBy.Value == "Details")
            {
                pnlPRSearchBy_Details.Visible = true;
            }
            else
            {
                clearPaymentVerificationSearchForm();
            }
        }

        private void clearPaymentVerificationSearchForm()
        {
            prCitz.SelectedIndex = -1;
            prSearchExact.Text = "";
            prSearch_Lastname.Text = "";
            prSearch_Firstname.Text = "";
            prSearchExact.Visible = false;
            prCitz.SelectedIndex = -1;
            pnlPRSearchBy_Details.Visible = false;
        }

        private void startUpdating_AnnualReport_Payments()
        {
            try
            {
                List<string> list = (List<string>)Session["resYear_Payment_update"];
                if (list.Count != 0)
                {
                    string strOfficer = ec.GetFullnameSubstring(Session["FULLNAME"].ToString());
                    bool apisaving = false;
                    foreach (var year in list)
                    {
                        //api saving 
                        string tempParam = "process_ar?ACRNO=" + hidIcardNo.Value + "&MORNO=" + upPaymentORMisc.Text + "&EORNO=" + upPaymentORExpr.Text + "&OFFICER=" + strOfficer + "&LOCATIONID=" + Session["USER_LOC_CODE"].ToString() + "&rpt_YEAR=" + year.ToString() + "&REMARKS=" + upPaymentRemarks.Text;
                        string tempJsonResp = ec.GetWR(ec.URI_IcardAnnual + tempParam);

                        if (tempJsonResp != null)
                        {
                            if (tempJsonResp.Contains("SUCCESS") == true) apisaving = true; else break; //code to contain success or failed
                        }
                        else break;
                    }

                    if (apisaving == true)
                    {
                        ClearUpdatePaymentForm();
                        hidPopupAction.Value = "FinishedPaymentUpdate";
                        lblUpMsg.Text = "Payment Successfully Updated";
                    }
                    else lblUpMsg.Text = "Error. Update Payment Failed";
                }
                else lblUpMsg.Text = "Add Payment Year(s)";
            }
            catch (Exception ex)
            {
                lblUpMsg.Text = "Error Updating Annual Report Payment(s)";
            }
        }

        #region "Clear Forms"
        private void ClearUpdatePaymentForm()
        {
            upPaymentCategory.Text = "";
            upPaymentORMisc.Text = "";
            upPaymentORExpr.Text = "";
            upPaymentYear.Text = "";
            upARAddedYear.Text = "";
            upPaymentRemarks.Text = "";
            lblUpMsg.Text = "";
            Session["resYear_Payment_update"] = "";
        }

        private void ClearAnnualReportFineForm()
        {
            txtAddedYear.Text = "";
            txtAddedARQty.Text = "";
            txtAddedARFineQty.Text = "";

            //AR and ARF reset to default value
            Session["ARQty"] = 0; //dati 1 to
            Session["ARFQty"] = 0;
        }

        #endregion

        #region "FillComboYears"

        public void initiateUpYearSession()
        {
            Session["resYear_Payment_update"] = null;
            List<string> ast = new List<string>();
            Session["resYear_Payment_update"] = ast;
        }

        private void fillcomboboxYear()
        {
            //fill combobox year
            for (int year = DateTime.UtcNow.Year - 1; year >= 2000; --year)
            {
                var AddedYear = txtAddedYear.Text;
                if (AddedYear.Contains(Convert.ToString(year)) == false)
                {
                    cmbYears.Items.Add(Convert.ToString(year));
                }
            }
            cmbYears.Text = "";
        }

        private void fillcomboboxYear_UpdatePayment()
        {
            //fill combobox year for updated payment section
            for (int year = DateTime.UtcNow.Year - 1; year >= 2000; --year)
            {
                var AddedYear = upARAddedYear.Text;
                if (AddedYear.Contains(Convert.ToString(year)) == false)
                {
                    upPaymentYear.Items.Add(Convert.ToString(year));
                }
            }
            upPaymentYear.Text = "";
        }



        #endregion

        protected void cbpAssessmentAction_Callback(object sender, CallbackEventArgsBase e)
        {
            var tmpActionValue = hidAssessmentAction.Value;
            if (tmpActionValue == "") pnlARYear.Visible = false; else pnlARYear.Visible = true;
            var tempARTransType = cmbFeesTempAnnualReport.Text;
            string tmpStringExempted = "EXEMPTED";
            int TransTypeExempted = 0;
            string tempStatus = "0";

            btnSubmitOPS.Visible = true;
            if (tmpActionValue == "cmbOPSSelectionChange")
            {
                ClearAnnualReportFineForm();
                //if (tempARTransType.Contains("EXEMPTED")) //to review
                //if (tempARTransType == "EXEMPTED" || tempARTransType == "PAPER BASED")
                if (tempARTransType == tmpStringExempted)
                {
                    pnlARYear.Visible = false;
                    gridAssessment.DataSource = null;
                    gridAssessment.DataBind();
                }
                else getOPSDetails();

                if (tempARTransType.Contains("EXEMPTED") == true) pnlARYear.Visible = false;
            }
            else if (tmpActionValue == "addARYear")
            {
                if (cmbYears.Text != "") txtAddedYear.Text = cmbYears.Value + ", " + txtAddedYear.Text;

                //Display New Qty AR and QRF
                var tempNew_ARQty = Convert.ToInt32(Session["ARQty"]);
                tempNew_ARQty = Convert.ToInt32(Session["ARQty"]) + 1;
                //if (cmbYears.Text == DateTime.Now.Year.ToString())
                //{
                //    if (tempNew_ARQty == 1)
                //    {

                //    }
                //    else
                //    {

                //    }
                //}
                //else
                //{
                //    tempNew_ARQty = Convert.ToInt32(Session["ARQty"]) + 1;
                //}


                var tempNew_ARFQty = Convert.ToInt32(Session["ARFQty"]) + 10;
                txtAddedARQty.Text = tempNew_ARQty.ToString();
                txtAddedARFineQty.Text = tempNew_ARFQty.ToString();
                Session["ARQty"] = tempNew_ARQty;
                Session["ARFQty"] = tempNew_ARFQty;
            }
            else if (tmpActionValue == "resetARF")
            {
                ClearAnnualReportFineForm();
                getOPSDetails();
                gridAssessment.DataSource = null;
                gridAssessment.DataBind();
            }
            else if (tmpActionValue == "addARF")
            {
                if (txtAddedARQty.Text != "0")
                {
                    addARF_Assessment();
                    //if (txtAddedARFineQty.Text != "0")
                    //{
                    //    addARF_Assessment();
                    //}  
                }
            }
            else if (tmpActionValue == "saveOPSDetails")
            {

                bool break_saving_ops = false;
                int break_saving_stat = 0;

                //START VERIFY CAPTURED PHOTO
                //check age if minor or adult
                Boolean tmpBoolSaveImage = true;
                int tmpAge = Convert.ToInt32(hidAge.Value);
                if (tmpAge > 13 && tmpAge < 60)
                {
                    //string tempFnlUrl = Session["finalUrl"].ToString();
                    string tempFnlUrl = hidCapturedImg.Value;
                    if (string.IsNullOrEmpty(tempFnlUrl) == true || tempFnlUrl == "null")
                    {
                        break_saving_ops = true;
                        break_saving_stat = 2;
                    }
                    else
                    {
                        break_saving_ops = false;
                    }
                }
                else tmpBoolSaveImage = false;
                //END VERIFY CAPTURED PHOTO

                //START VERIFY EXISTING PAYMENT - IF EXIST, WILL NOT SAVE
                if (Session["gridARpayments_result"] != null)
                {
                    var resultPaymentList = (List<AR_Payment_List>)Session["gridARpayments_result"];

                    foreach (var list in resultPaymentList)
                    {
                        var tempYr = list.YEAR;
                        var tempStatDesc = list.STATUS_DESC;

                        string tempYears = txtAddedYear.Text;
                        string ynospace = tempYears.Replace(", ", ",");
                        string[] AddedYears = ynospace.Split(',');
                        foreach (var tyears in AddedYears)
                        {
                            if (tempYr == tyears && tempStatDesc.Contains("IMPLEMENTED") == true)
                            {
                                break_saving_ops = true;
                                break_saving_stat = 1;
                                break;
                            }
                        }
                        if (break_saving_ops) break;
                       

                        //if (tempYr == DateTime.Now.Year.ToString() && tempStatDesc.Contains("IMPLEMENTED") == true)
                        //{
                        //    break_saving_ops = true;
                        //    break_saving_stat = 1;
                        //    break;
                        //}
                        //else
                        //{
                        //    string tempYears = txtAddedYear.Text;
                        //    string ynospace = tempYears.Replace(", ", ",");
                        //    string[] AddedYears = ynospace.Split(',');
                        //    foreach (var tyears in AddedYears)
                        //    {
                        //        if (tempYr == tyears && tempStatDesc.Contains("IMPLEMENTED") == true)
                        //        {
                        //            break_saving_ops = true;
                        //            break_saving_stat = 1;
                        //            break;
                        //        }
                        //    }
                        //    if (break_saving_ops) break;
                        //}
                    }
                }
                //END VERIFY EXISTING PAYMENT




                if (break_saving_ops == false)
                {
                    var apptypeid = hidAppTypeId.Value;
                    var userLocCode = Session["USER_LOC_CODE"].ToString();

                    //generate new applic id - param (application code, sequence name)
                    string tempApplicID = "";
                    int appsAction;
                    var newOPSnumber = "";



                    //CHECK TRANSTYPE
                    //if (tempARTransType.Contains("EXEMPTED")) //to review
                    //if (tempARTransType == "EXEMPTED" || tempARTransType == "PAPER BASED")
                    if (tempARTransType == tmpStringExempted)
                    {
                        if (string.IsNullOrEmpty(txtRemarks.Text) == true)
                        {
                            shwBtns(2);
                            hidAssessmentActionEndCalllback.Value = "failed";
                            lblMsg.Text = "Remarks field required";
                            return;
                        }
                        else
                        {
                            newOPSnumber = "";
                            TransTypeExempted = 1;
                            tempStatus = "9";
                        }
                    }
                    else
                    {
                        newOPSnumber = GenID.GenerateNewOPSNumber(hidAppTypeId.Value, "SEQ_ARIS_OPS", userLocCode);
                        TransTypeExempted = 0;
                        tempStatus = "5";
                    }

                    //CHECK APPLIC ID
                    string tempCheckApplic_ID = ec.sinQuery("SELECT ID FROM APPS WHERE REF_NO='" + hidRefNo.Value + "' AND REGISTRATION_ID='" + hidArisRegIdId.Value + "'");
                    if (tempCheckApplic_ID == "")
                    {
                        appsAction = 0;
                        tempApplicID = GenID.GenerateNewApplicID(hidAppTypeId.Value, "SEQ_ARIS_APPS", userLocCode);
                    }
                    else
                    {
                        appsAction = 1;
                        tempApplicID = tempCheckApplic_ID;
                    }
                    hidApplicId.Value = tempApplicID;


                    //SAVE NEW
                    if (saveOPS_NewApplicationWithSteps(hidActiveIcardNo.Value, TransTypeExempted, appsAction, tempApplicID, newOPSnumber, apptypeid, userLocCode, hidRefNo.Value, hidArisRegIdId.Value, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString(), tempStatus, txtAddedYear.Text, tmpBoolSaveImage) == true)
                    {
                        //shwBtns(0);
                        //if (tempARTransType == tmpStringExempted) shwBtns(3); else shwBtns(0);
                        //sessions for printing
                        Session["PRINT_APPLICID"] = tempApplicID;
                        Session["PRINT_OPSNUM"] = newOPSnumber;
                        if (TransTypeExempted == 1) shwBtns(3); else shwBtns(0);
                        if (TransTypeExempted == 0) hidAssessmentActionEndCalllback.Value = "success"; else hidAssessmentActionEndCalllback.Value = "success1";
                        //lblMsg.Text = "OPS SUCCESSFULLY SAVED...";
                    }
                    else
                    {
                        shwBtns(1);
                        hidAssessmentActionEndCalllback.Value = "failed";
                        //lblMsg.Text = "ERROR SAVING OPS...";
                    }
                    lblMsg.Text = hidTransMsg.Value;
                }
                else
                {

                    if (break_saving_stat == 1)
                    {
                        hidAssessmentActionEndCalllback.Value = "payment_exist";
                        lblMsg.Text = "Current/Selected Year(s) of Payment already processed for this subject.";
                    }
                    else if (break_saving_stat == 2)
                    {
                        hidAssessmentActionEndCalllback.Value = "capturing_required";
                        lblMsg.Text = "Photo Capturing Required";
                    }

                }

            }
            else if (tmpActionValue == "printOPSDetails")
            {
                shwBtns(0);
                lblMsg.Text = "PRINTING OPS";
                hidAssessmentActionEndCalllback.Value = "success";
            }
            else if (tmpActionValue == "startCapturePhoto")
            {
                hidAssessmentActionEndCalllback.Value = "initiate_camera";
            }

            fillcomboboxYear();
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

        #region "Assessment/OPS"

        private void shwBtns(int value)
        {
            if (value == 0)
            {
                btnSubmitOPS.Visible = false;
                btnPrintOPS.Visible = true;
                pnlARYear.Visible = false;
                cmbFeesTempAnnualReport.Enabled = false;
            }
            else if (value == 1)
            {
                btnSubmitOPS.Visible = true;
                btnPrintOPS.Visible = false;
                pnlARYear.Visible = true;
                cmbFeesTempAnnualReport.Enabled = true;
            }
            else if (value == 2)
            {
                btnSubmitOPS.Visible = true;
                btnPrintOPS.Visible = false;
                pnlARYear.Visible = false;
                cmbFeesTempAnnualReport.Enabled = true;
            }
            else if (value == 3)
            {
                btnSubmitOPS.Visible = false;
                btnPrintOPS.Visible = false;
                pnlARYear.Visible = false;
                cmbFeesTempAnnualReport.Enabled = false;
            }
        }

        public bool saveOPS_NewApplicationWithSteps(string ICARD_NO, int TransTypeExempted, int appsAction, string ApplicationID, string newOPSnumber, string APPTYPE_ID, string OFFLOC_ID, string REF_NO, string REGPROFILE_ID, string CREATED_BY, string CREATED_BY_FULLNAME, string STATUS, string PaymentYears, bool tmpSaveCapturedImage)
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
                            ACRICardModel acrmodel = (ACRICardModel)Session["acrmodel"];

                            //START - check if there's an existing records in apps table [if no record save, else update]

                            if (string.IsNullOrEmpty(Session["profile_id_id"].ToString()) == true)
                            {
                                Session["profile_id_id"] = acrmodel.SSRNID;
                            }

                            var CQ_SEARCH = ApplicationID + " " + REF_NO + " " + newOPSnumber;
                            if (appsAction == 0)
                            {
                                string strQryApps = "INSERT INTO APPS (ID, APPTYPE_ID, APP_NAME, OFFLOC_ID, REF_NO, ICARD_NO, PROFILE_ID, STATUS, OPS_ID, CREATED_BY, CREATED, CQ_SEARCH, ACR_PAPER_BASED, REGISTRATION_ID) VALUES (:ID, :APPTYPE_ID, :APP_NAME, :OFFLOC_ID, :REF_NO, :ICARD_NO, :PROFILE_ID, :STATUS, :OPS_ID, :CREATED_BY, :CREATED, :CQ_SEARCH, :ACR_PAPER_BASED, :REGISTRATION_ID)";

                                cmd.Parameters.Clear();
                                cmd.CommandText = strQryApps;
                                cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("APPTYPE_ID", OracleDbType.NVarchar2).Value = APPTYPE_ID;
                                cmd.Parameters.Add("APP_NAME", OracleDbType.NVarchar2).Value = "ANNUAL REPORT";
                                cmd.Parameters.Add("OFFLOC_ID", OracleDbType.NVarchar2).Value = OFFLOC_ID;
                                cmd.Parameters.Add("REF_NO", OracleDbType.NVarchar2).Value = REF_NO;
                                cmd.Parameters.Add("ICARD_NO", OracleDbType.NVarchar2).Value = ICARD_NO;
                                cmd.Parameters.Add("PROFILE_ID", OracleDbType.NVarchar2).Value = Session["profile_id_id"].ToString(); //REGPROFILE_ID old saving (registration id)
                                cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = STATUS;
                                cmd.Parameters.Add("OPS_ID", OracleDbType.NVarchar2).Value = newOPSnumber;
                                cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
                                cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = CQ_SEARCH;
                                cmd.Parameters.Add("ACR_PAPER_BASED", OracleDbType.NVarchar2).Value = hidACRPaperBased.Value;
                                cmd.Parameters.Add("REGISTRATION_ID", OracleDbType.NVarchar2).Value = REGPROFILE_ID;
                                cmd.ExecuteNonQuery();
                            }
                            else
                            {
                                string strQryAppsUpdate = "UPDATE APPS SET OFFLOC_ID = :OFFLOC_ID, ICARD_NO = :ICARD_NO, PROFILE_ID = :PROFILE_ID, STATUS = :STATUS, OPS_ID = :OPS_ID, ACR_PAPER_BASED = :ACR_PAPER_BASED, CQ_SEARCH = :CQ_SEARCH, MODIFIED_BY = :MODIFIED_BY, MODIFIED = :MODIFIED, REGISTRATION_ID = :REGISTRATION_ID WHERE ID = :ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = strQryAppsUpdate;
                                cmd.Parameters.Add("OFFLOC_ID", OracleDbType.NVarchar2).Value = OFFLOC_ID;
                                cmd.Parameters.Add("ICARD_NO", OracleDbType.NVarchar2).Value = ICARD_NO;
                                cmd.Parameters.Add("PROFILE_ID", OracleDbType.NVarchar2).Value = Session["profile_id_id"].ToString();
                                cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = STATUS; //for payment
                                cmd.Parameters.Add("OPS_ID", OracleDbType.NVarchar2).Value = newOPSnumber;
                                cmd.Parameters.Add("ACR_PAPER_BASED", OracleDbType.NVarchar2).Value = hidACRPaperBased.Value;
                                cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = CQ_SEARCH;
                                cmd.Parameters.Add("MODIFIED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("MODIFIED", OracleDbType.Date).Value = DateTime.Now;
                                cmd.Parameters.Add("REGISTRATION_ID", OracleDbType.NVarchar2).Value = REGPROFILE_ID;
                                cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.ExecuteNonQuery();
                            }
                            //END - check if there's an existing records in apps table


                            //START SAVE APP_PROFILES
                            string tempCheckAppProfiles = ec.sinQuery("SELECT APP_ID FROM APP_PROFILES WHERE APP_ID='" + ApplicationID + "' AND PROFILE_ID_DS = '" + Session["profile_id_ds"].ToString() + "'");
                            if (tempCheckAppProfiles == "")
                            {
                                var appProfileCQSearch = ApplicationID + " " + acrmodel.SSRNID + " " + acrmodel.LASTNAME + " " + acrmodel.GIVENNAME + " " + acrmodel.MIDDLENAME + " " + acrmodel.BIRTHDATE.ToString("yyyyMMdd") + " " + acrmodel.GENDER;
                                string strQryAppProfile = "INSERT INTO APP_PROFILES (APP_ID, PROFILE_ID, PROFILE_ID_DS, PASSPORT_NO, LASTNAME, FIRSTNAME, MIDDLENAME, DOB, CITZ, SEX, CQ_SEARCH, CREATED_BY) ";
                                strQryAppProfile += " VALUES (:APP_ID, :PROFILE_ID, :PROFILE_ID_DS, :PASSPORT_NO, :LASTNAME, :FIRSTNAME, :MIDDLENAME, TO_TIMESTAMP(:DOB, 'mm/dd/yyyy'), :CITZ, :SEX, :CQ_SEARCH, :CREATED_BY)";

                                cmd.Parameters.Clear();
                                cmd.CommandText = strQryAppProfile;
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("PROFILE_ID", OracleDbType.NVarchar2).Value = Session["profile_id_id"].ToString();
                                cmd.Parameters.Add("PROFILE_ID_DS", OracleDbType.NVarchar2).Value = Session["profile_id_ds"].ToString();
                                cmd.Parameters.Add("PASSPORT_NO", OracleDbType.NVarchar2).Value = acrmodel.PASSPORT_NUM;
                                cmd.Parameters.Add("LASTNAME", OracleDbType.NVarchar2).Value = acrmodel.LASTNAME;
                                cmd.Parameters.Add("FIRSTNAME", OracleDbType.NVarchar2).Value = acrmodel.GIVENNAME;
                                cmd.Parameters.Add("MIDDLENAME", OracleDbType.NVarchar2).Value = acrmodel.MIDDLENAME;

                                cmd.Parameters.Add("DOB", OracleDbType.NVarchar2).Value = acrmodel.BIRTHDATE.ToString("MM/dd/yyyy");
                                cmd.Parameters.Add("CITZ", OracleDbType.NVarchar2).Value = acrmodel.COUNTRYCODE;
                                cmd.Parameters.Add("SEX", OracleDbType.NVarchar2).Value = acrmodel.GENDER;
                                cmd.Parameters.Add("CQ_SEARCH", OracleDbType.Clob).Value = appProfileCQSearch;
                                cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.ExecuteNonQuery();
                            }
                            //END SAVE APP_PROFILES



                            //START - check if there's an existing records in aris_details [if no record save, else update]
                            string tempCheckArisDet_ID = ec.sinQuery("SELECT APP_ID FROM ARIS_DETAILS WHERE APP_ID='" + ApplicationID + "'");
                            if (tempCheckArisDet_ID == "")
                            {
                                string queryDet = "INSERT INTO ARIS_DETAILS (APP_ID, OPS_BY, OPS_BY_FULLNAME, OPS_DATE, OPS_BY_USERNAME, PAYMENT_YEARS, PAYMENT_TYPE, IS_OTHER_OPS) VALUES (:APP_ID, :OPS_BY, :OPS_BY_FULLNAME, :OPS_DATE, :OPS_BY_USERNAME, :PAYMENT_YEARS, :PAYMENT_TYPE, :IS_OTHER_OPS)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryDet;
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("OPS_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("OPS_BY_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                                cmd.Parameters.Add("OPS_DATE", OracleDbType.Date).Value = DateTime.Now;
                                cmd.Parameters.Add("OPS_BY_USERNAME", OracleDbType.NVarchar2).Value = Session["USERNAME"].ToString();
                                cmd.Parameters.Add("PAYMENT_YEARS", OracleDbType.NVarchar2).Value = PaymentYears;
                                cmd.Parameters.Add("PAYMENT_TYPE", OracleDbType.NVarchar2).Value = cmbFeesTempAnnualReport.Text;
                                cmd.Parameters.Add("IS_OTHER_OPS", OracleDbType.NVarchar2).Value = "1";
                                cmd.ExecuteNonQuery();
                            }
                            else
                            {
                                string queryAF = "UPDATE ARIS_DETAILS SET OPS_BY = :OPS_BY, OPS_BY_USERNAME = :OPS_BY_USERNAME, OPS_BY_FULLNAME = :OPS_BY_FULLNAME, OPS_DATE = :OPS_DATE, PAYMENT_YEARS = :PAYMENT_YEARS, PAYMENT_TYPE = :PAYMENT_TYPE, IS_OTHER_OPS = :IS_OTHER_OPS WHERE APP_ID = :APP_ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryAF;
                                cmd.Parameters.Add("OPS_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                                cmd.Parameters.Add("OPS_BY_USERNAME", OracleDbType.NVarchar2).Value = Session["USERNAME"].ToString();
                                cmd.Parameters.Add("OPS_BY_FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                                cmd.Parameters.Add("OPS_DATE", OracleDbType.Date).Value = DateTime.Now;
                                cmd.Parameters.Add("PAYMENT_YEARS", OracleDbType.NVarchar2).Value = PaymentYears;
                                cmd.Parameters.Add("PAYMENT_TYPE", OracleDbType.NVarchar2).Value = cmbFeesTempAnnualReport.Text;
                                cmd.Parameters.Add("IS_OTHER_OPS", OracleDbType.NVarchar2).Value = "1";
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.ExecuteNonQuery();
                            }
                            //END - check if there's an existing records in aris_details [if no record save, else update]


                            //START - SAVE TO APP_ACTION
                            var tempActTaken = "";
                            var tempAppActionId = System.Guid.NewGuid().ToString("N").ToUpper();
                            if (TransTypeExempted == 0) tempActTaken = "ISSUED ORDER OF PAYMENT SLIP (OPS)"; else tempActTaken = "ANNUAL REPORT RELEASED";
                            string query3 = "INSERT INTO APP_ACTIONS (ID, APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:ID, :APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query3;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = tempAppActionId;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = tempActTaken;
                            if (TransTypeExempted == 0) cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = "OPS No.: " + newOPSnumber + ", Remarks: " + txtRemarks.Text;
                            else cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = "ICard No.: " + ICARD_NO + ", Remarks: " + txtRemarks.Text;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                            cmd.ExecuteNonQuery();
                            //END - SAVE TO APP_ACTION


                            //START - SAVE TO APP_ACTION_CAPTURE
                            //string tempFnlUrl = Session["finalUrl"].ToString();
                            string tempFnlUrl = hidCapturedImg.Value;
                            if (string.IsNullOrEmpty(tempFnlUrl) == false && tempFnlUrl != "null")
                            {
                                string tmphidCapturedImg = tempFnlUrl.Substring(tempFnlUrl.IndexOf(",") + 1);
                                byte[] capturedimagedata = Convert.FromBase64String(tmphidCapturedImg);

                                string queryImage = "INSERT INTO APP_ACTION_CAPTURE (APP_ID, APP_ACTION_ID, CAPTURED_IMAGE, CREATED_BY) VALUES (:APP_ID, :APP_ACTION_ID, :CAPTURED_IMAGE, :CREATED_BY)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryImage;
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("APP_ACTION_ID", OracleDbType.NVarchar2).Value = tempAppActionId;
                                cmd.Parameters.Add("CAPTURED_IMAGE", OracleDbType.Blob).Value = capturedimagedata;
                                cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.ExecuteNonQuery();
                            }
                            //END - SAVE TO APP_ACTION_CAPTURE


                            //START - UPDATE E-Services Status
                            string tempESTransId = ec.sinQuery("SELECT TRANSACTION_ID FROM BI_ESERVICES.TRANSACTIONS WHERE TRANSACTION_ID = '" + hidOLTransId.Value + "'");
                            if (tempESTransId != "")
                            {
                                string queryUpOLTransStatus = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE TRANSACTION_ID = :TRANSACTION_ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryUpOLTransStatus;
                                cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = STATUS;
                                cmd.Parameters.Add("TRANSACTION_ID", OracleDbType.NVarchar2).Value = hidOLTransId.Value;
                                cmd.ExecuteNonQuery();
                            }
                            //END - UPDATE E-Services Status

                            //START - update aris_registration
                            string query5 = "UPDATE ARIS_REGISTRATIONS SET STATUS = :STATUS WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query5;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = STATUS;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = hidArisRegIdId.Value;
                            cmd.ExecuteNonQuery();
                            //END - update aris_registration


                            //SAVING OPS TO APP_FEES | 0 if normal process of annual report, 1 if exempt or paper based
                            if (TransTypeExempted == 0)
                            {
                                List<OPSResponse> opsLists = new List<OPSResponse>();
                                opsLists = (List<OPSResponse>)Session["OPS_TEMP"];
                                var tempOPS = opsLists.Count();

                                foreach (var list in opsLists)
                                {
                                    var tempItemID = list.ID.ToString();
                                    var tempItemName = list.NAME.ToString();
                                    var tempItemPRICE = list.PRICE.ToString();
                                    var tempItemQTY = list.QTY.ToString();
                                    var tempItemTotal = list.TOTAL.ToString();

                                    string query1 = "INSERT INTO APP_FEES (APP_ID, ITMFEE_ID, QTY, ITEM_FEE, CREATED_BY, CREATED) VALUES(:APP_ID, :ITMFEE_ID, :QTY, :ITEM_FEE, :CREATED_BY, :CREATED)";

                                    cmd.Parameters.Clear();
                                    cmd.CommandText = query1;
                                    //cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                                    cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                    cmd.Parameters.Add("ITMFEE_ID", OracleDbType.NVarchar2).Value = tempItemID;
                                    cmd.Parameters.Add("QTY", OracleDbType.NVarchar2).Value = tempItemQTY;
                                    cmd.Parameters.Add("ITEM_FEE", OracleDbType.Double).Value = tempItemPRICE;
                                    cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                    cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
                                    cmd.ExecuteNonQuery();
                                }

                                transaction.Commit();
                                hidTransMsg.Value = "OPS SUCCESSFULLY SAVED...";
                                tempBool = true;
                                //return true;
                            }
                            else
                            {

                                string strQryPayments = "INSERT INTO ARIS_PAYMENTS (ICARD_NO, APPLIC_ID, LOC_CODE, YEAR, TYPE, OR_NO, OFFICER_ID, OFFICER_FULLNAME, REMARKS) VALUES (:ICARD_NO, :APPLIC_ID, :LOC_CODE, :YEAR, :TYPE, :OR_NO, :OFFICER_ID, :OFFICER_FULLNAME, :REMARKS)";

                                cmd.Parameters.Clear();
                                cmd.CommandText = strQryPayments;
                                cmd.Parameters.Add("ICARD_NO", OracleDbType.NVarchar2).Value = ICARD_NO;
                                cmd.Parameters.Add("APPLIC_ID", OracleDbType.NVarchar2).Value = ApplicationID;
                                cmd.Parameters.Add("LOC_CODE", OracleDbType.NVarchar2).Value = OFFLOC_ID;
                                cmd.Parameters.Add("YEAR", OracleDbType.NVarchar2).Value = DateTime.Now.Year.ToString();
                                cmd.Parameters.Add("TYPE", OracleDbType.NVarchar2).Value = "EXEMPTED";
                                cmd.Parameters.Add("OR_NO", OracleDbType.NVarchar2).Value = "";
                                cmd.Parameters.Add("OFFICER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("OFFICER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                                cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = txtRemarks.Text;
                                cmd.ExecuteNonQuery();


                                //save to datatrail
                                if (hidExemptedSaveDatatrail.Value == "1")
                                {
                                    //save to datatrail
                                    string tempNull = "";
                                    string tempExempted = "EXEMPTED";
                                    string strOfficer = ec.GetFullnameSubstring(Session["FULLNAME"].ToString());
                                    //string tempParam = "process_ar?ACRNO=" + hidIcardNo.Value + "&MORNO=" + tempNull + "&EORNO=" + tempNull + "&OFFICER=" + strOfficer + "&LOCATIONID=" + OFFLOC_ID + "&rpt_YEAR=" + DateTime.Now.Year.ToString() + "&REMARKS=" + txtRemarks.Text;
                                    string tempParam = "process_ar?ACRNO=" + hidIcardNo.Value + "&MORNO=" + tempExempted + "&EORNO=" + tempNull + "&OFFICER=" + strOfficer + "&LOCATIONID=" + OFFLOC_ID + "&rpt_YEAR=" + DateTime.Now.Year.ToString() + "&REMARKS=" + txtRemarks.Text;
                                    string tempJsonResp = ec.GetWR(ec.URI_IcardAnnual + tempParam);

                                    if (tempJsonResp != null)
                                    {
                                        if (tempJsonResp.Contains("SUCCESS") == true)
                                        {
                                            transaction.Commit();
                                            hidTransMsg.Value = "ANNUAL REPORT SUCCESSFULLY SAVED...";
                                            tempBool = true;
                                        }
                                        else
                                        {
                                            transaction.Commit();
                                            hidTransMsg.Value = "ANNUAL REPORT SUCCESSFULLY SAVED (1)...";
                                            tempBool = true;
                                            //hidTransMsg.Value = "FAILED ON SAVING EXEMPTED API...";
                                            //tempBool = false;
                                        }
                                    }
                                    else
                                    {
                                        transaction.Rollback();
                                        hidTransMsg.Value = "ERROR ON SAVING EXEMPTED API...";
                                        tempBool = false;
                                    }
                                }
                                else
                                {
                                    //disabled saving to datatrail
                                    transaction.Commit();
                                    hidTransMsg.Value = "ANNUAL REPORT SUCCESSFULLY SAVED...";
                                    tempBool = true;
                                }

                            }

                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            hidTransMsg.Value = "ERROR SAVING OPS...";
                            tempBool = false;
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }
        }

        private void getOPSDetails()
        {
            try
            {
                using (IDbConnection connection = GetConnectionVAIS2())
                {
                    var tmpFeeID = cmbFeesTempAnnualReport.Value;
                    var result = connection.Query<OPSResponse>($"SELECT FEES_ITM_TMP.ITMFEE_ID AS ID, ITM_FEES.NAME, FEES_ITM_TMP.QTY, ITM_FEES.PRICE FROM FEES_ITM_TMP INNER JOIN ITM_FEES ON FEES_ITM_TMP.ITMFEE_ID = ITM_FEES.ID WHERE FEES_ITM_TMP.FEETMP_ID = '" + tmpFeeID + "' ORDER BY ITM_FEES.NAME").ToList();
                    Session["OPS_TEMP"] = result;
                    //gridAssessment.DataSource = Session["OPS_TEMP"];
                    //gridAssessment.DataBind();
                }
            }
            catch (Exception ex)
            {
                //error code
            }

        }

        private void addARF_Assessment()
        {
            var result = (List<OPSResponse>)Session["OPS_TEMP"];

            //Modify Qty of Annual Report 
            var tempAR = result.FirstOrDefault(w => w.NAME == "ANNUAL REPORT");
            if (tempAR != null) tempAR.QTY = Convert.ToInt32(txtAddedARQty.Text);

            //Add or Modify Qty of Annual Report Fine
            var tempARF = result.FirstOrDefault(w => w.NAME == "ANNUAL REPORT FINE");
            if (tempARF != null)
            {
                tempARF.QTY = Convert.ToInt32(txtAddedARFineQty.Text);
            }
            else
            {
                //Add details for ARF
                var tmpARF_ID = "20018"; //ANNUAL REPORT FINE ITEM_ID
                var tmpARF_Name = ec.sinQuery("SELECT NAME FROM ITM_FEES WHERE ID = '" + tmpARF_ID + "'");
                var tmpARF_Price = ec.sinQuery("SELECT PRICE FROM ITM_FEES WHERE ID = '" + tmpARF_ID + "'");
                result.Add(new OPSResponse() { ID = "20018", NAME = tmpARF_Name, PRICE = Convert.ToDouble(tmpARF_Price), QTY = Convert.ToInt32(txtAddedARFineQty.Text) });
            }

            Session["OPS_TEMP"] = result;
            gridAssessment.DataSource = Session["OPS_TEMP"];
            gridAssessment.DataBind();
        }


        #endregion

        protected void MainGrid_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "ICARD_NO")
            {
                if (e.GetValue("APB").ToString() == "1") e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#C1E3ED");
            }
            else if (e.DataColumn.FieldName == "APB")
            {
                if (e.GetValue("APB").ToString() == "1") e.Cell.Text = "YES"; else e.Cell.Text = "NO";
            }
        }

        protected void gridARpayments_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {

        }

        protected void cbpGetPaymentLists_Callback(object sender, CallbackEventArgsBase e)
        {
            gridARpayments.DataBind();
        }

        protected void gridARpayments_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {

            if (e.GetValue("STATUS_DESC") != null)
            {
                var temp1 = e.GetValue("STATUS_DESC").ToString();
                if (e.GetValue("STATUS_DESC").ToString() == "IMPLEMENTED")
                {
                    if (e.GetValue("YEAR").ToString() == DateTime.Now.Year.ToString())
                    {
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#90ee91");
                    }
                }
                else
                {
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#FFCCCB");
                }
            }

        }
    }
}
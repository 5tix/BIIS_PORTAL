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

namespace BIIS_PORTAL.ecc
{
    public partial class evaluation1 : System.Web.UI.Page
    {
        ConnectionString Connstring = new ConnectionString();
        evaluationHelper eh = new evaluationHelper();
        ProfileVerification pv = new ProfileVerification();
        cmn cmn = new cmn();

        OracleConnection conn;

        protected void Page_Unload(object sender, EventArgs e)
        {
            try
            {
                if (conn != null)
                {
                    //conn.Close();
                    //conn.Dispose();
                }
            }
            catch (Exception)
            {

            }

            //base.OnUnload(e);
        }

        protected void Page_Load(object sender, EventArgs e)
        {

            //var tempaa = successcallback.Value;
            //if (tempaa == "finished")
            //{
            //    tempPrintOPS();
            //}

            tempPrintOPS();

            if (Page.IsPostBack != true)
            {

            }
            conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString);
            loadList();
        }

        private void tempPrintOPS()
        {
            bool printFlag;
            if (Request.QueryString["Print"] != null && Boolean.TryParse((string)Request.QueryString["Print"], out printFlag) && printFlag)
            {
                //Printing

                ECC_OPSv2 ops = new ECC_OPSv2();
                ops.Parameters["APP_ID"].Value = Session["SEL_APP_ID"].ToString();
                ops.Parameters["BIRTHDAY"].Value = Session["SEL_BIRTHDAY"].ToString();
                ops.Parameters["FULLNAME"].Value = Session["SEL_FULLNAME"].ToString();
                ops.Parameters["NATIONALITY"].Value = Session["SEL_NATIONALITY"].ToString();
                ops.bcode1.Text = Session["SEL_APP_ID"].ToString();
                ops.CreateDocument();

                using (MemoryStream ms = new MemoryStream())
                {
                    ops.ExportToPdf(ms, new PdfExportOptions() { ShowPrintDialogOnOpen = true });
                    WriteDocumentToResponse(ms.ToArray(), "pdf", true, "Report.pdf");
                }
            }
        }

        private void loadList()
        {

            //var query = @"SELECT a.ID, a.REF_NO, a.PROFILE_ID AS ARPSID, p.SSRN, at.NAME, aa.STATUS_DESC FROM BI_VAIS_2.APPS a LEFT JOIN BI_ARP.""Profile"" p ON p.""Id"" = a.PROFILE_ID LEFT JOIN BI_VAIS_2.APP_TYPES at ON at.ID = a.APPTYPE_ID LEFT JOIN BI_VAIS_2.APP_STATUS aa ON aa.ID = a.STATUS WHERE a.STATUS IN ('3', '4')";
            var query = @"SELECT a.ID, a.REF_NO, a.PROFILE_ID AS ARPSID, p.SSRN, at.NAME, aa.STATUS_DESC FROM BI_VAIS_2.APPS a LEFT JOIN BI_ARP.""Profile"" p ON p.""Id"" = a.PROFILE_ID LEFT JOIN BI_VAIS_2.APP_TYPES at ON at.ID = a.APPTYPE_ID LEFT JOIN BI_VAIS_2.APP_STATUS aa ON aa.ID = a.STATUS WHERE at.TRANS_ID = '036' and a.STATUS IN ('3', '4')";
            sqldtList.SelectCommand = query;
            sqldtList.DataBind();
        }

        protected void lblPANEL_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            //lblpaneltxt.Text = e.Parameter.ToString();
            lblSelectedApplicID.Text = hiddenSelectedID.Value;
            lblSelectedSSRN.Text = "SSRN: " + hiddenSelectedSSRN.Value;
            lblSelectedREFNO.Text = "Reference No: " + hiddenSelectedREFNO.Value;
            lblSelectedApplicType.Text = hiddenSelectedApplicType.Value;

            //ARPS details
            GET_ARPS_DETAILS(hiddenSelectedSSRN.Value);
            var tempArpsID = txtArpsID.Text;
            LoadImage(tempArpsID);

            //txtArpsDOB1.Text = "08/02/1969"; //for testing of payment

            Session["SEL_APP_ID"] = hiddenSelectedID.Value;
            Session["SEL_BIRTHDAY"] = txtArpsDOB1.Text;
            Session["SEL_FULLNAME"] = txtArpsFname.Text + " " + txtArpsLname.Text;
            Session["SEL_NATIONALITY"] = txtArpsCitz.Text;

            //Dero Lists
            var DeroSrchData = txtArpsLname.Text + " " + txtArpsFname.Text;
            Session["DeroSrchData"] = DeroSrchData;
            GET_DERO_LIST(DeroSrchData);

            //Travel Lists
            //var tempPassportNumber = eh.getARPSPassportNumber(tempArpsID);
            var tempPassportNumber = txtArpsPassportNo.Text;

            Session["TravelSrchdata"] = tempPassportNumber;
            TRAVEL_RECORDS_LISTS(tempPassportNumber);

            var tempProfileVerificationRemarks = eh.getProfileVerificationRemarks(hiddenSelectedID.Value);
            tbpProfVerRemarks.Text = tempProfileVerificationRemarks;

            //PREV_PAYMENT_LISTS();

        }

        #region ARPS Details 

        private Boolean GET_ARPS_DETAILS(string searchData)
        {
            dtARPSDetails.SelectParameters["SRCHDATA"].DefaultValue = searchData;
            frmARPSData.DataBind();
            return true;
        }

        void LoadImage(string ARPS_ID)
        {
            try
            {
                byte[] bytes;
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
                {
                    conn.Open();
                    string query = @"Select p.""Face"" From BI_ARP.""ProfileFaceRecog"" p WHERE (p.""ProfileId""= :ProfileID)";
                    using (var cmd = new OracleCommand(query, conn))
                    {
                        cmd.Parameters.Add("ProfileID", OracleDbType.NVarchar2).Value = ARPS_ID; //PrintCode.ARPInformation(ProfileID);
                        OracleDataReader dataReader = cmd.ExecuteReader();
                        dataReader.Read();
                        bytes = (byte[])dataReader["Face"];
                        ProfileImage.ContentBytes = bytes;
                        conn.Close();
                    }
                }
            }
            catch (Exception ex) { }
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
                }
                else lmsg = "NO ARPS PROFILE FOUND.";
            }
            else lmsg = "";

        }

        private Boolean GET_ARPS_LIST(string searchData, out Boolean arpssearchsuccess)
        {
            try
            {
                var result = conn.Query<ArpsSearchResponse>($"SELECT p.\"Id\", p.\"SSRN\", p.\"LastName\", p.\"FirstName\", p.\"MiddleName\", p.\"Suffix\", p.\"BirthDate\", p.\"Sex\", p.\"Citizenship\", p.\"CivilStatus\", pp.\"PassportNo\", pp.\"IssuedAt\", pp.\"Expiry\", pfr.\"Face\" FROM BI_ARP.\"Profile\" p LEFT JOIN BI_ARP.\"ProfileFaceRecog\" pfr ON pfr.\"ProfileId\" = p.\"Id\" LEFT JOIN BI_ARP.\"ProfilePassport\" pp ON pp.\"ProfileId\" = p.\"Id\" WHERE CATSEARCH(p.CQ_SEARCH, '{ searchData }', NULL) > 0").ToList();

                //var ssrnhit = result.FirstOrDefault(w => w.SSRN == olSSRN.Text);
                //if (ssrnhit != null)
                //{
                //    ssrnhit.SCORE += 100;
                //}

                //var dobHits = result.Where(w => w.BirthDate.ToString("yyyyMMdd") == olDOB1.Date.ToString("yyyyMMdd")).ToList();
                //dobHits.ForEach(fe => fe.SCORE += 75);

                //var citzHits = result.Where(w => w.Citizenship == olCivil.Text).ToList();
                //citzHits.ForEach(fe => fe.SCORE += 25);


                //var lastNameHits = result.Where(w => w.LastName == olFNAME.Text.Trim() || w.FirstName == olLNAME.Text.Trim()).ToList();
                //lastNameHits.ForEach(fe => fe.SCORE += 50);

                //var firstNameHits = result.Where(w => w.LastName == olLNAME.Text.Trim() || w.FirstName == olFNAME.Text.Trim()).ToList();
                //lastNameHits.ForEach(fe => fe.SCORE += 50);


                Session["PV_ARPS_DS1"] = result.OrderByDescending(o => o.SCORE);
                PetitionerGrid.DataSource = Session["PV_ARPS_DS1"];
                PetitionerGrid.DataBind();

                arpssearchsuccess = true;
                return true;
            }
            catch (Exception ex)
            {
                arpssearchsuccess = false;
                return false;
            }

        }

        //protected void txtArpsDOB_DataBound(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        //txtArpsDOB.Text = String.Format("{0:d}", Convert.ToDateTime(txtArpsDOB.Text));
        //        txtArpsDOB1.Text = String.Format("{0:MMMM dd, yyyy}", Convert.ToDateTime(txtArpsDOB1.Text));

        //        var ndFormat = String.Format("{0:yyyy-MM-dd}", Convert.ToDateTime(txtArpsDOB1.Text));
        //        //ndFormat = "2008-07-22"; //for testing 16 under
        //        hiddenARPSDOB.Value = ndFormat;

        //    }
        //    catch
        //    {

        //    }
        //}

        protected void txtArpsDOB1_DataBound(object sender, EventArgs e)
        {
            try
            {
                //txtArpsDOB.Text = String.Format("{0:d}", Convert.ToDateTime(txtArpsDOB.Text));
                //txtArpsDOB1.Text = String.Format("{0:MMMM dd, yyyy}", Convert.ToDateTime(txtArpsDOB1.Text));

                //var ndFormat = String.Format("{0:yyyy-MM-dd}", Convert.ToDateTime(txtArpsDOB1.Text));
                var ndFormat1 = txtArpsDOB1.Date.ToString("yyyy-MM-dd");
                //ndFormat1 = "2008-07-22"; //for testing 16 under
                //ndFormat1 = "1987-03-12"; //for testing dero
                hiddenARPSDOB.Value = ndFormat1;
            }
            catch (Exception ex)
            {

            }
        }

        protected void txtArpsPassportExpiry_DataBound(object sender, EventArgs e)
        {
            try
            {
                txtArpsPassportExpiry.Text = String.Format("{0:MMMM dd, yyyy}", Convert.ToDateTime(txtArpsPassportExpiry.Text));
            }
            catch
            {

            }
        }

        protected void PetitionerGrid_PageIndexChanged(object sender, EventArgs e)
        {
            try
            {
                string lmsg;
                searchARPS(Session["srchDataPetitioner"].ToString(), out lmsg);
                lblMsg.Text = lmsg;
            }
            catch (Exception ex)
            {

            }
        }

        #endregion

        #region DERO Details

        private Boolean GET_DERO_LIST(string searchData)
        {
            var applicID = hiddenSelectedID.Value;
            var client = new RestClient("http://172.15.0.120:7771/api/cqss/dero/search");
            var request = new RestRequest(Method.POST);
            request.AddJsonBody(new { Search = searchData });
            var res = client.Execute<List<DeroSearchResponse>>(request);

            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {

                var dobHits = res.Data.Where(w => w.BIRTHDATE.ToString("yyyy-MM-dd") == hiddenARPSDOB.Value).ToList();
                dobHits.ForEach(fe => fe.SCORE += 75);


                var citzHits = res.Data.Where(w => w.CITIZENSHIP == txtArpsCitz.Text).ToList();
                citzHits.ForEach(fe => fe.SCORE += 25);


                var lastNameHits = res.Data.Where(w => w.SURNAME == txtArpsLname.Text.Trim() || w.FIRSTNAME == txtArpsLname.Text.Trim()).ToList();
                lastNameHits.ForEach(fe => fe.SCORE += 50);

                var firstNameHits = res.Data.Where(w => w.SURNAME == txtArpsFname.Text.Trim() || w.FIRSTNAME == txtArpsFname.Text.Trim()).ToList();
                lastNameHits.ForEach(fe => fe.SCORE += 50);


                //gridDero.JSProperties["cpRecordCount"] = res.Data.Count;
                gridDero.DataSource = res.Data.OrderByDescending(o => o.SCORE);
                gridDero.DataBind();
                //gridDero.PageIndex = 0;

                var tempDeroCtrlNo = "";
                int resCnt = res.Data.Count;
                for (int i = 0; i < resCnt; i++)
                {
                    tempDeroCtrlNo = res.Data.ElementAt<DeroSearchResponse>(i).CTRL_NO.ToString();

                    //SAVE EACH COL
                    if (eh.saveDeroLogs(applicID, tempDeroCtrlNo, Session["USER_ID"].ToString()) == false)
                    {
                        lblMsg.Text = "ERROR SAVING DLOGS. CALL ADMINISTRATOR";
                    }
                }

                return true;
            }
            else
            {
                if (res.ErrorException != null)
                {
                    gridDero.JSProperties["cpError"] = res.ErrorMessage;
                }
                else
                {
                    gridDero.JSProperties["cpError"] = res.Content;
                }
                return false;
            }

        }

        protected void gridDero_PageIndexChanged(object sender, EventArgs e)
        {
            GET_DERO_LIST(Session["DeroSrchData"].ToString());
        }

        protected void gridDero_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            try
            {
                string tempArpsDOB = hiddenARPSDOB.Value; //txtArpsDOB1.Date.ToString("yyyyMMdd"); //Convert.ToDateTime(olDOB1.Text).ToString("dd/mm/yyyy");
                string tempDeroDOB = Convert.ToDateTime(e.GetValue("BIRTHDATE")).ToString("yyyy-MM-dd"); //Convert.ToDateTime(e.GetValue("BirthDate")).ToString("dd/mm/yyyy");

                //if (tempDeroDOB == tempArpsDOB)
                //{
                if (e.DataColumn.FieldName == "BIRTHDATE")
                {
                    if (tempDeroDOB == tempArpsDOB)
                    {
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#990000");
                        e.Cell.Font.Bold = true;
                    }
                }
                //if (e.DataColumn.FieldName == "SEX")
                //{
                //    if (e.GetValue("SEX").ToString() == txtArpsGender.Text)
                //    {
                //        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#990000");
                //        e.Cell.Font.Bold = true;
                //    }
                //}
                if (e.DataColumn.FieldName == "CITIZENSHIP")
                {
                    if (e.GetValue("CITIZENSHIP").ToString() == txtArpsCitz.Text)
                    {
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#990000");
                        e.Cell.Font.Bold = true;
                    }
                }
                if (e.DataColumn.FieldName == "SURNAME")
                {
                    if (e.GetValue("SURNAME").ToString() == txtArpsLname.Text || e.GetValue("SURNAME").ToString() == txtArpsFname.Text)
                    {
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#990000");
                        e.Cell.Font.Bold = true;
                    }
                }
                if (e.DataColumn.FieldName == "FIRSTNAME")
                {
                    if (e.GetValue("FIRSTNAME").ToString() == txtArpsFname.Text || e.GetValue("FIRSTNAME").ToString() == txtArpsLname.Text)
                    {
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#990000");
                        e.Cell.Font.Bold = true;
                    }
                }
                //}
            }
            catch (Exception ex)
            {

            }
        }

        #endregion

        #region TRAVEL Details

        void TRAVEL_RECORDS_LISTS(string ReferenceID)
        {
            var applicID = hiddenSelectedID.Value;
            var searchParam = ReferenceID;
            var client = new RestClient("http://172.15.0.120:7771/api/cqss/travel/search");
            // client.AddDefaultQueryParameter("search", txtSearchBox.Text);
            var request = new RestRequest(Method.POST);
            request.AddJsonBody(new { search = searchParam });

            var res = client.Execute<List<TravelSearchResponse>>(request);

            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                TravelGrid.DataSource = res.Data;
                TravelGrid.DataBind();
                //Session["DS_TRAVEL"] = res.Data;

                var tempTravelId = "";
                int resCnt = res.Data.Count;
                for (int i = 0; i < resCnt; i++)
                {
                    tempTravelId = res.Data.ElementAt<TravelSearchResponse>(i).TRAVEL_ID.ToString();

                    //SAVE EACH COL
                    if (eh.saveTravelLogs(applicID, tempTravelId, Session["USER_ID"].ToString()) == false)
                    {
                        lblMsg.Text = "ERROR SAVING D. CALL ADMINISTRATOR";
                    }
                }
            }




        }

        public class TravelSearchResponse
        {
            public string TRAVEL_ID { get; set; }
            public string LASTNAME { get; set; }
            public string GIVENNAME { get; set; }
            public string MIDDLENAME { get; set; }
            public DateTime? BDATE { get; set; }
            public string GENDER { get; set; }
            public string CTRY_CITZ { get; set; }
            public string TRAVEL_TYPE { get; set; }
            public DateTime TRAVEL_DATE { get; set; }
            public string TRAVEL_PORT { get; set; }
            public string FLIGHT_NO { get; set; }
            public string ORIGIN { get; set; }
            public string DESTINATION { get; set; }
            public string TRAVEL_DOC_NUM { get; set; }
            public string FULLNAME { get; set; }

        }

        protected void TravelGrid_PageIndexChanged(object sender, EventArgs e)
        {
            var searchParam = Session["TravelSrchdata"].ToString();
            var client = new RestClient("http://172.15.0.120:7771/api/cqss/travel/search");
            // client.AddDefaultQueryParameter("search", txtSearchBox.Text);
            var request = new RestRequest(Method.POST);
            request.AddJsonBody(new { search = searchParam });

            var res = client.Execute<List<TravelSearchResponse>>(request);

            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                TravelGrid.DataSource = res.Data;
                TravelGrid.DataBind();
            }
        }


        #endregion

        #region PAYMENT Details

        public class PrevPaymentResponse
        {
            public string APPLIC_ID { get; set; }
            public string TRANS_DESC { get; set; }
            public double MORNO { get; set; }
            public int MORDATE { get; set; }
        }

        void PREV_PAYMENT_LISTS()
        {
            dtPrevPayment.SelectParameters["LASTNAME"].DefaultValue = txtArpsLname.Text;
            dtPrevPayment.SelectParameters["FIRSTNAME"].DefaultValue = txtArpsFname.Text;
            dtPrevPayment.SelectParameters["BDATE"].DefaultValue = txtArpsDOB1.Text;
            prevORGrid.DataSourceID = "dtPrevPayment";
        }

        protected void prevORGrid_PageIndexChanged(object sender, EventArgs e)
        {

        }

        #endregion

        protected void cbpActions_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var ApplicID = hiddenSelectedID.Value;
            var SSRN = hiddenSelectedSSRN.Value;
            var REFNO = hiddenSelectedREFNO.Value;
            var tempCallbackAction = e.Parameter.ToString();
            successcallback.Value = "";

            //SAVE DERO ACTION TAB
            if (tempCallbackAction == "saveDeroAction")
            {
                if (saveDeroaction(ApplicID, REFNO) == false)
                {
                    successcallback.Value = "failed";
                    lblMsg.Text = "CALL ADMINISTRATOR. ERROR ON SAVING DERO ACTION";
                }
                else
                {
                    var deroAction = cmbDeroAction.Value.ToString();
                    if (deroAction.Contains("REQUIRED"))
                    {
                        //FOR COMPLIANCE
                        successcallback.Value = "compliance";
                    }
                    else
                    {
                        if (deroAction.Contains("NTSP")) successcallback.Value = "ntsp";
                        else successcallback.Value = "success";

                        //MANUAL POPULATE
                        txtECCValidity.Text = DateTime.Now.AddDays(30).ToString("MMMM dd, yyyy");
                        txtECCExpiry.Text = DateTime.Now.AddDays(30).ToString("MMMM dd, yyyy");

                        //hiddenSelectedTravelDate.Value = DateTime.Now.AddDays(10).ToString("MMMM dd, yyyy"); //test
                        //var temp = hiddenSelectedTravelDate.Value;
                        //txtLatestTravelDate.Text = hiddenSelectedTravelDate.Value;
                    }
                }
            }

            //SAVE ECC DETAILS TAB
            if (tempCallbackAction == "saveECCDetails")
            {
                if (saveECCDetails(ApplicID) == false)
                {
                    successcallback.Value = "failed";
                    lblMsg.Text = "CALL ADMINISTRATOR. ERROR ON SAVING ECC DETAILS";
                }
                else successcallback.Value = "success";
            }

            //save OPS Details
            if (tempCallbackAction == "saveOPSDetails")
            {
                var msgStat = "";
                if (saveOPSDetails(ApplicID, REFNO, out msgStat) == false)
                {
                    opsGrid.Columns["ACTION"].Visible = true;
                    opsGrid.Columns["SELECT"].Visible = true;
                    lblMsg.Text = msgStat.ToString();
                    //lblMsg.Text = "CALL ADMINISTRATOR. ERROR ON SAVING OPS DETAILS";
                    successcallback.Value = "failed";
                }
                else
                {
                    opsGrid.Columns["ACTION"].Visible = false;
                    opsGrid.Columns["SELECT"].Visible = false;

                    //load grid of saved/selected ops
                    //dtAssessedItems.SelectParameters["APP_ID"].DefaultValue = ApplicID;
                    //opsGrid.DataSourceID = "dtAssessedItems";

                    var result = conn.Query<OPSResponse>($"SELECT af.ID, if.NAME, af.QTY, af.ITEM_FEE AS PRICE, (af.ITEM_FEE*af.QTY) AS TOTAL FROM APP_FEES af LEFT JOIN ITM_FEES if ON if.ID = af.ITMFEE_ID WHERE af.APP_ID = '{ ApplicID }' AND af.STATUS IS NULL ORDER BY if.NAME").ToList();

                    var sRes = result.FirstOrDefault(w => w.NAME == "ACR I-CARD FEE"); //ACR I-CARD;

                    if (sRes is null)
                    {
                        //code
                    }
                    else
                    {
                        updateECCD_ECCDetails_EXCHANGE_DATE(ApplicID, Session["ERDate"].ToString());
                    }

                    Session["OPS_TEMP"] = result;
                    opsGrid.DataSource = Session["OPS_TEMP"];

                    ///////////////////////////////////////////////////////////////
                    ASPxSummaryItem totalSummary = new ASPxSummaryItem();
                    totalSummary.Visible = true;
                    totalSummary.FieldName = "TOTAL";
                    totalSummary.ShowInColumn = "TOTAL";
                    totalSummary.SummaryType = DevExpress.Data.SummaryItemType.Sum;
                    totalSummary.DisplayFormat = "TOTAL = #,###.##";
                    opsGrid.TotalSummary.Add(totalSummary);
                    opsGrid.DataBind();

                    successcallback.Value = "finished";

                }
            }

            if (tempCallbackAction == "Cleared")
            {
                //Page.Response.Redirect(Page.Request.Url.ToString(), true);
                DevExpress.Web.ASPxWebControl.RedirectOnCallback("evaluation.aspx");
            }

            if (tempCallbackAction == "SelectPetitioner")
            {
                string lmsg;
                var srchDataPetitioner = txtSearchBoxPetitioner.Text;
                Session["srchDataPetitioner"] = srchDataPetitioner;
                searchARPS(Session["srchDataPetitioner"].ToString(), out lmsg);
                lblMsg.Text = lmsg;

                successcallback.Value = "ShowedPetitioner";
            }

            if (tempCallbackAction == "savePetitioner")
            {
                var petitionerID = hiddenSelectedPetitionerId.Value;

                if (petitionerID != "")
                {
                    if (txtLegalGuardianRelation.Text != "")
                    {
                        if (savePetitioner(ApplicID, petitionerID) == false)
                        {
                            successcallback.Value = "failed";
                            lblMsg.Text = "CALL ADMINISTRATOR. ERROR ON SAVING LEGAL GUARDIAN DETAILS";
                        }
                        else successcallback.Value = "success";
                    }
                    else
                    {
                        successcallback.Value = "failed";
                        lblMsg.Text = "INPUT RELATION";
                    }

                }
                else
                {
                    successcallback.Value = "failed";
                    lblMsg.Text = "SELECT LEGAL GUARDIAN";
                }


            }

            if (tempCallbackAction == "printOPSDetails")
            {
                lblMsg.Text = "PRINTING OPS";
                successcallback.Value = "finished";
                //try
                //{
                //    ECC_OPSv2 ops = new ECC_OPSv2();
                //    ops.Parameters["APP_ID"].Value = ApplicID;
                //    ops.Parameters["BIRTHDAY"].Value = txtArpsDOB1.Text;
                //    ops.Parameters["FULLNAME"].Value = txtArpsFname.Text + " " + txtArpsLname.Text;
                //    ops.Parameters["NATIONALITY"].Value = txtArpsCitz.Text;
                //    ops.bcode1.Text = ApplicID;
                //    ops.CreateDocument();
                //    PrintToolBase tool = new PrintToolBase(ops.PrintingSystem);
                //    tool.PrintingSystem.StartPrint += PrintingSystem_StartPrint;
                //    tool.Print();
                //    successcallback.Value = "finished";
                //    lblMsg.Text = "PRINTING OPS";
                //}
                //catch
                //{
                //    successcallback.Value = "errorPrinting";
                //    lblMsg.Text = "CALL ADMINISTRATOR. ERROR ON PRINTING";
                //}

            }

        }

        void WriteDocumentToResponse(byte[] documentData, string format, bool isInline, string fileName)
        {
            string contentType;
            string disposition = (isInline) ? "inline" : "attachment";

            switch (format.ToLower())
            {
                case "xls":
                    contentType = "application/vnd.ms-excel";
                    break;
                case "xlsx":
                    contentType = "application/vnd.openxmlformats-officedocument.spreadsheetml.sheet";
                    break;
                case "mht":
                    contentType = "message/rfc822";
                    break;
                case "html":
                    contentType = "text/html";
                    break;
                case "txt":
                case "csv":
                    contentType = "text/plain";
                    break;
                case "png":
                    contentType = "image/png";
                    break;
                default:
                    contentType = String.Format("application/{0}", format);
                    break;
            }

            Response.Clear();
            Response.ContentType = "application/pdf";
            Response.AddHeader("Content-Disposition", String.Format("{0}; filename={1}", disposition, fileName));
            Response.BinaryWrite(documentData);
            Response.End();
        }

        private void PrintingSystem_StartPrint(object sender, PrintDocumentEventArgs e)
        {
            e.PrintDocument.PrinterSettings.Copies = 1;
        }

        #region Action Saving

        private bool saveDeroaction(string ApplicID, string REFNO)
        {
            //if (eh.IsECCDetailsFound(ApplicID) == false) eh.saveNewECCDetails(ApplicID, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString());

            if (eh.updateECCD_Dero(ApplicID, REFNO, cmbDeroAction.Value.ToString(), tbDeroRemakrs.Text, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString()) == true)
            {
                lblMsg.Text = "DERO ACTION SUCCESSFULLY SAVED";
                return true;
            }
            else return false;

        }

        private bool saveECCDetails(string ApplicID)
        {
            var appTypeId = eh.getApplicTypeIdByAppID(ApplicID);
            var appTypeTransId = pv.getApplicTypeTransID(appTypeId);
            string ERDate;
            var latest_dollar_rate = eh.getLatest_ExchangeRate(out ERDate);
            Session["ERDate"] = ERDate;

            if (updateECCD_ECCDetails_OPS(ApplicID, appTypeTransId) == true)
            {
                //var result = conn.Query<OPSResponse>($"SELECT ig.ITEM_ID AS ID, i.NAME, i.PRICE, ig.ITEM_QTY AS QTY, (i.PRICE*ig.ITEM_QTY) AS TOTAL FROM ITEM_GROUP ig LEFT JOIN ITM_FEES i ON i.ID = ig.ITEM_ID WHERE ig.TRANS_ID = '{ appTypeTransId }' AND ig.ITEM_ID != '0028' ORDER BY i.NAME ASC").ToList();
                var result = conn.Query<OPSResponse>($"SELECT FEES_ITM_TMP.ITMFEE_ID AS ID, ITM_FEES.NAME, FEES_ITM_TMP.QTY, ITM_FEES.PRICE FROM APP_TYPES, FEES_ITM_TMP INNER JOIN ITM_FEES ON FEES_ITM_TMP.ITMFEE_ID = ITM_FEES.ID WHERE FEES_ITM_TMP.FEETMP_ID = '3b8a066e-40a5-40e2-a84d-0a463642bea3' AND FEES_ITM_TMP.ITMFEE_ID <> '0028' ORDER BY ITM_FEES.NAME").ToList();


                //ADD NEW ITEM ACR I-CARD TO OPS SELECTION
                var tmpACRIcardID = "0028";
                var tmpACRIcardItemName = cmn.sinQuery("SELECT NAME FROM ITM_FEES WHERE ID = '" + tmpACRIcardID + "'");
                var tmpACRIcardECCQTY = cmn.sinQuery("SELECT ITEM_QTY FROM ITEM_GROUP WHERE TRANS_ID = '" + appTypeTransId + "' AND ITEM_ID = '" + tmpACRIcardID + "'");
                var tmpACRIcardTotal = Convert.ToDouble(latest_dollar_rate) * Convert.ToDouble(tmpACRIcardECCQTY);
                //var tmpACRIcardTotalPrice = Math.Ceiling(tmpACRIcardTotal);


                //List<OPSResponse> result = new List<OPSResponse>();
                result.Add(new OPSResponse() { ID = tmpACRIcardID, NAME = tmpACRIcardItemName, PRICE = latest_dollar_rate, QTY = Convert.ToInt32(tmpACRIcardECCQTY) });

                Session["OPS_TEMP"] = result;
                opsGrid.DataSource = Session["OPS_TEMP"];
                opsGrid.DataBind();

                lblMsg.Text = "ECC DETAILS SUCCESSFULLY SAVED";
                return true;
            }
            else return false;

        }

        public class OPSResponse
        {
            public string ID { get; set; }
            public string NAME { get; set; }
            public double PRICE { get; set; }
            public int QTY { get; set; }
            public double TOTAL => PRICE * QTY;

            public string DISP => string.Format("{0} @{1} x {2} ({3})", NAME, PRICE, QTY, TOTAL);
        }

        public Boolean updateECCD_ECCDetails_OPS(string ApplicID, string ApplicTypeTransID)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            //WILL UPDATE ECC DETAILS TAB
                            //string query = "UPDATE ECC_DETAILS SET ECC_VALIDITY = :ECC_VALIDITY, ECC_EXPIRY = :ECC_EXPIRY, LATEST_TRAVEL = :LATEST_TRAVEL, ICARD = :ICARD, ICR = :ICR, CRTV = :CRTV, REMARKS = :REMARKS, EDETAILS_BY = :EDETAILS_BY, EDETAILS_DATE = :EDETAILS_DATE  WHERE APP_ID = :APP_ID";
                            string query = "";
                            if (string.IsNullOrEmpty(txtLatestTravelDate.Text))
                            {
                                //without latest travel
                                query = "UPDATE ECC_DETAILS SET ECC_VALIDITY = :ECC_VALIDITY, ECC_EXPIRY = :ECC_EXPIRY, ICARD = :ICARD, ICR = :ICR, REMARKS = :REMARKS, EDETAILS_BY = :EDETAILS_BY, EDETAILS_BY_FULLNAME = :EDETAILS_BY_FULLNAME, EDETAILS_DATE = :EDETAILS_DATE WHERE APP_ID = :APP_ID";
                            }
                            else
                            {
                                query = "UPDATE ECC_DETAILS SET ECC_VALIDITY = :ECC_VALIDITY, ECC_EXPIRY = :ECC_EXPIRY, LATEST_TRAVEL = :LATEST_TRAVEL, ICARD = :ICARD, ICR = :ICR, REMARKS = :REMARKS, EDETAILS_BY = :EDETAILS_BY, EDETAILS_BY_FULLNAME = :EDETAILS_BY_FULLNAME, EDETAILS_DATE = :EDETAILS_DATE WHERE APP_ID = :APP_ID";

                            }

                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("ECC_VALIDITY", OracleDbType.Date).Value = Convert.ToDateTime(txtECCValidity.Text);
                            cmd.Parameters.Add("ECC_EXPIRY", OracleDbType.Date).Value = Convert.ToDateTime(txtECCExpiry.Text);

                            if (string.IsNullOrEmpty(txtLatestTravelDate.Text) == false) cmd.Parameters.Add("LATEST_TRAVEL", OracleDbType.Date).Value = Convert.ToDateTime(txtLatestTravelDate.Text);

                            cmd.Parameters.Add("ICARD", OracleDbType.NVarchar2).Value = txtICardNo.Text;
                            cmd.Parameters.Add("ICR", OracleDbType.NVarchar2).Value = txtICRNo.Text;
                            //cmd.Parameters.Add("CRTV", OracleDbType.NVarchar2).Value = txtCRTVNumber.Text;
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = txtECCDetailsRemarks.Text;
                            cmd.Parameters.Add("EDETAILS_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.Parameters.Add("EDETAILS_BY_FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                            cmd.Parameters.Add("EDETAILS_DATE", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();


                            //old version before checkbox
                            ////CHECK IF OPS ALREADY SAVED BEFORE (TO AVOID DOUBLE OPS)
                            //if (eh.IsOPSFound(ApplicID) == false)
                            //{
                            //    //START SAVING INITIAL OPS
                            //    string tempItemID;
                            //    string tempItemQTY;

                            //    dtGenerateInitalOPS.SelectParameters["TRANS_ID"].DefaultValue = ApplicTypeTransID;
                            //    DataView dv = (DataView)dtGenerateInitalOPS.Select(DataSourceSelectArguments.Empty);

                            //    int dvcnt = dv.Count;
                            //    for (int i = 0; i < dvcnt; i++)
                            //    {
                            //        tempItemID = (string)dv.Table.Rows[i][0].ToString();
                            //        tempItemQTY = (string)dv.Table.Rows[i][1].ToString();

                            //        //saveops one by one
                            //        string query2 = "INSERT INTO APP_FEES (ID, APP_ID, ITMFEE_ID, QTY, CREATED_BY, CREATED) VALUES(:ID, :APP_ID, :ITMFEE_ID, :QTY, :CREATED_BY, :CREATED)";

                            //        cmd.Parameters.Clear();
                            //        cmd.CommandText = query2;
                            //        cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                            //        cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            //        cmd.Parameters.Add("ITMFEE_ID", OracleDbType.NVarchar2).Value = tempItemID;
                            //        cmd.Parameters.Add("QTY", OracleDbType.NVarchar2).Value = tempItemQTY;
                            //        cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            //        cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
                            //        cmd.ExecuteNonQuery();
                            //    }
                            //}


                            transaction.Commit();
                            return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            return false;
                        }
                    }
                }
            }
        }

        public Boolean updateECCD_ECCDetails_EXCHANGE_DATE(string ApplicID, string ERDate)
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string query = "";
                            query = "UPDATE ECC_DETAILS SET EXCHANGE_DATE_USED = :EXCHANGE_DATE_USED  WHERE APP_ID = :APP_ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("EXCHANGE_DATE_USED", OracleDbType.Date).Value = Convert.ToDateTime(ERDate);
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            return false;
                        }
                    }
                }
            }
        }


        private bool saveOPSDetails(string ApplicID, string REFNO, out string msgStat)
        {
            var tmpMsgStat = "";
            if (startSavingOPS(ApplicID, REFNO, Session["user_id"].ToString(), Session["fullname"].ToString(), out tmpMsgStat) == true)
            {
                lblMsg.Text = "OPS DETAILS SAVED";
                msgStat = "";
                return true;
            }
            else
            {
                msgStat = tmpMsgStat;
                return false;
            }
        }

        public Boolean startSavingOPS(string ApplicID, string REFNO, string CREATED_BY, string CREATED_BY_FULLNAME, out string msgStat)
        {
            List<object> selectedIds = opsGrid.GetSelectedFieldValues(new string[] { "ID", "QTY", "NAME", "PRICE", "TOTAL" });


            if (selectedIds.Count <= 0)
            {
                msgStat = "PLEASE SELECT ITEM(S)";
                return false;
            }
            else
            {
                var newOPSnumber = eh.GET_OPS_NUMBER();

                //true = saving to live old vims
                bool saveOPStoOldVims = Convert.ToBoolean(cmn.sinQuery("SELECT FLAG_VALUE FROM ECC_FLAG WHERE FLAG_NAME = 'saveOPStoOldVims'"));
                if (saveOPStoOldVims == true)
                {
                    //start saving to old vims  ==============================================================================================
                    using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_OLDVIMS_OracleDataAccessClient"].ToString()))
                    {
                        conn.Open();
                        using (var transaction = conn.BeginTransaction())
                        {
                            using (var cmd = conn.CreateCommand())
                            {
                                try
                                {

                                    var doneSavingBeforeToOldVims = cmn.sinQuery("SELECT SAVED_TO_OLDVIMS_APPLICPROFILE FROM ECC_DETAILS WHERE APP_ID='" + ApplicID + "'");

                                    //doneSavingBeforeToOldVims = 1, no need to save again to applic and profile mstr
                                    if (doneSavingBeforeToOldVims == "0")
                                    {
                                        var newProfileID = eh.GET_PROFILE_ID_VIMSOLD_PROFILESEQ();

                                        //profile_mstr
                                        string oQry1 = "INSERT INTO PROFILE_MSTR (PROFILE_ID, LASTNAME, FIRSTNAME, MIDDLENAME, BDATE, GENDER, CTRY_CITZ, FULLNAME, DATENTRD, USER_ID, SSRN) VALUES (:PROFILE_ID, :LASTNAME, :FIRSTNAME, :MIDDLENAME, :BDATE, :GENDER, :CTRY_CITZ, :FULLNAME, :DATENTRD, :USER_ID, :SSRN)";
                                        cmd.Parameters.Clear();
                                        cmd.CommandText = oQry1;
                                        cmd.Parameters.Add("PROFILE_ID", OracleDbType.NVarchar2).Value = newProfileID;
                                        cmd.Parameters.Add("LASTNAME", OracleDbType.NVarchar2).Value = txtArpsLname.Text + " " + txtArpsSuffix.Text;
                                        cmd.Parameters.Add("FIRSTNAME", OracleDbType.NVarchar2).Value = txtArpsFname.Text;
                                        cmd.Parameters.Add("MIDDLENAME", OracleDbType.NVarchar2).Value = txtArpsMname.Text;
                                        cmd.Parameters.Add("BDATE", OracleDbType.Date).Value = Convert.ToDateTime(txtArpsDOB1.Text);
                                        cmd.Parameters.Add("GENDER", OracleDbType.NVarchar2).Value = txtArpsGender.Text;
                                        cmd.Parameters.Add("CTRY_CITZ", OracleDbType.NVarchar2).Value = txtArpsCitz.Text;
                                        cmd.Parameters.Add("FULLNAME", OracleDbType.NVarchar2).Value = txtArpsLname.Text + txtArpsSuffix.Text + txtArpsFname.Text;
                                        cmd.Parameters.Add("DATENTRD", OracleDbType.Date).Value = DateTime.Now;
                                        cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                                        cmd.Parameters.Add("SSRN", OracleDbType.NVarchar2).Value = txtArpsSSRN.Text;
                                        cmd.ExecuteNonQuery();


                                        //applic_mstr
                                        string oQry2 = "INSERT INTO APPLIC_MSTR (APPLIC_ID, PROFILE_ID, STATUS_CODE, APPLIC_CODE, TRANS_CODE, LOCATION_CODE, DATERCVD, TIMERCVD, USER_ID) VALUES (:APPLIC_ID, :PROFILE_ID, :STATUS_CODE, :APPLIC_CODE, :TRANS_CODE, :LOCATION_CODE, :DATERCVD, :TIMERCVD, :USER_ID)";
                                        cmd.Parameters.Clear();
                                        cmd.CommandText = oQry2;
                                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.NVarchar2).Value = ApplicID;
                                        cmd.Parameters.Add("PROFILE_ID", OracleDbType.NVarchar2).Value = newProfileID;
                                        cmd.Parameters.Add("STATUS_CODE", OracleDbType.NVarchar2).Value = "031"; //FOR PAYMENT OF FEES
                                        cmd.Parameters.Add("APPLIC_CODE", OracleDbType.NVarchar2).Value = "604"; //EMIGRATION CLEARANCE CERTIFICATE
                                        cmd.Parameters.Add("TRANS_CODE", OracleDbType.NVarchar2).Value = "036"; //EMIGRATION CLEARANCE CERTIFICATE
                                        cmd.Parameters.Add("LOCATION_CODE", OracleDbType.NVarchar2).Value = "994"; //BIIS PORTAL
                                        cmd.Parameters.Add("DATERCVD", OracleDbType.Date).Value = DateTime.Now;
                                        cmd.Parameters.Add("TIMERCVD", OracleDbType.NVarchar2).Value = DateTime.Now.ToString("hh:mm:ff"); ;
                                        cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                                        cmd.ExecuteNonQuery();
                                    }


                                    //saving assess_items, opsmisc, opsexpr
                                    double totalOPSMisc = 0;
                                    double totalOPSExpr = 0;
                                    foreach (object itemlist in selectedIds)
                                    {
                                        IList item = itemlist as IList;
                                        string tempItemID = item[0].ToString();
                                        string tempItemQTY = item[1].ToString();
                                        string tempItemNAME = item[2].ToString();
                                        string tempItemPRICE = item[3].ToString();
                                        string tempItemTOTAL = item[4].ToString();

                                        //saveops one by one
                                        string oQry3 = "INSERT INTO ASSESS_ITEMS (APPLIC_ID, OPSNO, ITEM_ID, ITEM_QTY, ITEM_FEE) VALUES(:APPLIC_ID, :OPSNO, :ITEM_ID, :ITEM_QTY, :ITEM_FEE)";

                                        cmd.Parameters.Clear();
                                        cmd.CommandText = oQry3;
                                        cmd.Parameters.Add("APPLIC_ID", OracleDbType.NVarchar2).Value = ApplicID;
                                        cmd.Parameters.Add("OPSNO", OracleDbType.NVarchar2).Value = newOPSnumber;
                                        cmd.Parameters.Add("ITEM_ID", OracleDbType.NVarchar2).Value = tempItemID;
                                        cmd.Parameters.Add("ITEM_QTY", OracleDbType.NVarchar2).Value = tempItemQTY;
                                        cmd.Parameters.Add("ITEM_FEE", OracleDbType.Double).Value = tempItemPRICE;
                                        cmd.ExecuteNonQuery();
                                        //DONE 1 RECORD


                                        if (tempItemID != "88888")
                                        {
                                            //not express lane fee (save to opsmisc)
                                            totalOPSMisc += Convert.ToDouble(tempItemTOTAL);
                                        }
                                        else
                                        {
                                            //for express lane fee (save to opsexpr)
                                            totalOPSExpr += Convert.ToDouble(tempItemTOTAL);
                                        }


                                    }

                                    //save to opsmisc
                                    string oQry4 = "INSERT INTO OPSMISC (APPLIC_ID, MOPSNO, MOPSDATE, MOPSTIME, MOPSSTAT, MOPSAMT, ASSESSOR) VALUES(:APPLIC_ID, :MOPSNO, :MOPSDATE, :MOPSTIME, :MOPSSTAT, :MOPSAMT, :ASSESSOR)";

                                    cmd.Parameters.Clear();
                                    cmd.CommandText = oQry4;
                                    cmd.Parameters.Add("APPLIC_ID", OracleDbType.NVarchar2).Value = ApplicID;
                                    cmd.Parameters.Add("MOPSNO", OracleDbType.NVarchar2).Value = newOPSnumber;
                                    cmd.Parameters.Add("MOPSDATE", OracleDbType.Date).Value = DateTime.Now;
                                    cmd.Parameters.Add("MOPSTIME", OracleDbType.NVarchar2).Value = DateTime.Now.ToString("hh:mm:ff"); ;
                                    cmd.Parameters.Add("MOPSSTAT", OracleDbType.NVarchar2).Value = "ACTIVE";
                                    cmd.Parameters.Add("MOPSAMT", OracleDbType.Double).Value = totalOPSMisc;
                                    cmd.Parameters.Add("ASSESSOR", OracleDbType.NVarchar2).Value = CREATED_BY;
                                    cmd.ExecuteNonQuery();


                                    //save to opsexpr
                                    string oQry5 = "INSERT INTO OPSEXPR (APPLIC_ID, EOPSNO, EOPSDATE, EOPSTIME, EOPSSTAT, EOPSAMT, ASSESSOR) VALUES(:APPLIC_ID, :EOPSNO, :EOPSDATE, :EOPSTIME, :EOPSSTAT, :EOPSAMT, :ASSESSOR)";

                                    cmd.Parameters.Clear();
                                    cmd.CommandText = oQry5;
                                    cmd.Parameters.Add("APPLIC_ID", OracleDbType.NVarchar2).Value = ApplicID;
                                    cmd.Parameters.Add("EOPSNO", OracleDbType.NVarchar2).Value = newOPSnumber;
                                    cmd.Parameters.Add("EOPSDATE", OracleDbType.Date).Value = DateTime.Now;
                                    cmd.Parameters.Add("EOPSTIME", OracleDbType.NVarchar2).Value = DateTime.Now.ToString("hh:mm:ff"); ;
                                    cmd.Parameters.Add("EOPSSTAT", OracleDbType.NVarchar2).Value = "ACTIVE";
                                    cmd.Parameters.Add("EOPSAMT", OracleDbType.Double).Value = totalOPSExpr;
                                    cmd.Parameters.Add("ASSESSOR", OracleDbType.NVarchar2).Value = CREATED_BY;
                                    cmd.ExecuteNonQuery();



                                    msgStat = "";
                                    transaction.Commit();
                                }
                                catch (Exception ex)
                                {
                                    transaction.Rollback();
                                    msgStat = "ERROR SAVING (C)";
                                    return false;
                                }
                            }
                        }

                    }
                    //end saving old vims ==============================================================================================
                }

                //startsaving to new db
                using (var conn = Connstring.GetConnection())
                {
                    conn.Open();
                    using (var transaction = conn.BeginTransaction())
                    {
                        using (var cmd = conn.CreateCommand())
                        {
                            try
                            {
                                var nextStatus = "5"; //(for payment)

                                //start saving to app_fees
                                foreach (object itemlist in selectedIds)
                                {
                                    //string temp01 = itemlist.ToString();
                                    IList item = itemlist as IList;
                                    string tempItemID = item[0].ToString();
                                    string tempItemQTY = item[1].ToString();
                                    string tempItemNAME = item[2].ToString();
                                    string tempItemPRICE = item[3].ToString();

                                    //saveops one by one
                                    string query1 = "INSERT INTO APP_FEES (ID, APP_ID, ITMFEE_ID, QTY, ITEM_FEE, CREATED_BY, CREATED) VALUES(:ID, :APP_ID, :ITMFEE_ID, :QTY, :ITEM_FEE, :CREATED_BY, :CREATED)";

                                    cmd.Parameters.Clear();
                                    cmd.CommandText = query1;
                                    cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                                    cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                                    cmd.Parameters.Add("ITMFEE_ID", OracleDbType.NVarchar2).Value = tempItemID;
                                    cmd.Parameters.Add("QTY", OracleDbType.NVarchar2).Value = tempItemQTY;
                                    cmd.Parameters.Add("ITEM_FEE", OracleDbType.Double).Value = tempItemPRICE;
                                    cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                                    cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
                                    cmd.ExecuteNonQuery();
                                }


                                //update apps status to nextStatus
                                //generate ops number and update cq search field

                                //var oldCQSearch = getCQSearch(ApplicID);
                                //var newCQSearch = oldCQSearch + " " + newOPSnumber;
                                string query2 = "UPDATE APPS SET STATUS = :STATUS, OPS_ID = :OPS_ID WHERE ID = :ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query2;
                                cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = nextStatus;
                                cmd.Parameters.Add("OPS_ID", OracleDbType.NVarchar2).Value = newOPSnumber;
                                //cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = newCQSearch;
                                cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicID;
                                cmd.ExecuteNonQuery();

                                //save into app_action (ops)
                                string query3 = "INSERT INTO APP_ACTIONS (ID, APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:ID, :APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query3;
                                cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                                cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                                cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "ISSUED ORDER OF PAYMENT SLIP (OPS)";
                                cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = "";
                                cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                //cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
                                cmd.ExecuteNonQuery();

                                //update eservices transaction status to nextStatus
                                string query4 = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query4;
                                cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = nextStatus;
                                cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = REFNO;
                                cmd.ExecuteNonQuery();

                                //UPDATE ECC DETAILS TABLE OPS SECTION
                                //UPDATE ECC_DETAILS SAVED_TO_OLDVIMS_APPLICPROFILE TO 1 IF saveOPStoOldVims =TRUE

                                var tempSTOVAP = "0";
                                if (saveOPStoOldVims == true) tempSTOVAP = "1";

                                string query5 = "UPDATE ECC_DETAILS SET OPS_BY = :OPS_BY, OPS_BY_FULLNAME = :OPS_BY_FULLNAME, OPS_DATE = :OPS_DATE, SAVED_TO_OLDVIMS_APPLICPROFILE = :SAVED_TO_OLDVIMS_APPLICPROFILE  WHERE APP_ID = :APP_ID";

                                cmd.Parameters.Clear();
                                cmd.CommandText = query5;
                                cmd.Parameters.Add("OPS_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                                cmd.Parameters.Add("OPS_BY_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                                cmd.Parameters.Add("OPS_DATE", OracleDbType.Date).Value = DateTime.Now;
                                cmd.Parameters.Add("SAVED_TO_OLDVIMS_APPLICPROFILE", OracleDbType.NVarchar2).Value = tempSTOVAP;
                                cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                                cmd.ExecuteNonQuery();

                                transaction.Commit();
                                msgStat = "";
                                return true;
                            }
                            catch (Exception ex)
                            {
                                transaction.Rollback();
                                msgStat = "ERROR SAVING (N)";
                                return false;
                            }
                        }
                    }

                }


            }
        }

        private bool savePetitioner(string ApplicID, string petitionerID)
        {
            if (eh.updatePetitionerDetails(ApplicID, petitionerID, txtLegalGuardianRelation.Text) == true)
            {
                lblMsg.Text = "LEGAL GUARDIAN DETAILS SUCCESSFULLY SAVED";
                return true;
            }
            else return false;
        }

        #endregion

        #region opsGrid Codes
        protected void opsGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            
        }

        protected void opsGrid_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            //if (Session["USER_ID"] == null)
            //{
            //    e.Cancel = true;
            //    return;
            //}

            //try
            //{
            //    var tempAppFeeID = e.Values["ID"].ToString();
            //    eh.updateAppFeesStatus(tempAppFeeID, Session["USER_ID"].ToString());
            //}
            //catch
            //{

            //}
        }

        protected void opsGrid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            //if (Session["USER_ID"] == null)
            //{
            //    e.Cancel = true;
            //    return;
            //}

            //try
            //{
            //    e.NewValues["MODIFIED"] = DateTime.Now;
            //    e.NewValues["MODIFIED_BY"] = Session["USER_ID"];
            //}
            //catch
            //{

            //}
        }

        protected void opsGrid_StartRowEditing(object sender, DevExpress.Web.Data.ASPxStartRowEditingEventArgs e)
        {
            //opsGrid.DataColumns["NAME"].EditFormSettings.Visible = DevExpress.Utils.DefaultBoolean.False;
        }

        protected void opsGrid_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            try
            {
                ASPxGridView gridView = (ASPxGridView)sender;
                var ApplicID = hiddenSelectedID.Value;
                var appTypeTransId = pv.getApplicTypeTransID(eh.getApplicTypeIdByAppID(ApplicID));

                int tempOldQty = Convert.ToInt32(e.OldValues["QTY"].ToString());
                int tempNewQty = Convert.ToInt32(e.NewValues["QTY"].ToString());
                var tempName = e.OldValues["NAME"].ToString();

                //var result = conn.Query<OPSResponse>($"SELECT ig.ITEM_ID AS ID, i.NAME, i.PRICE, ig.ITEM_QTY AS QTY, (i.PRICE*ig.ITEM_QTY) AS TOTAL FROM ITEM_GROUP ig LEFT JOIN ITM_FEES i ON i.ID = ig.ITEM_ID WHERE ig.TRANS_ID = '{ appTypeTransId }'").ToList();
                var result = (List<OPSResponse>)Session["OPS_TEMP"];

                //var sqty = result.Find(tempName);
                var sqty = result.FirstOrDefault(w => w.NAME == tempName);

                if (tempName.Contains("I-CARD"))
                {
                    string ERDate;
                    var latest_dollar_rate = eh.getLatest_ExchangeRate(out ERDate);
                    var tmpACRIcardTotal = Convert.ToDouble(latest_dollar_rate) * Convert.ToDouble(tempNewQty);
                    //var tmpACRIcardTotalPrice = Math.Ceiling(tmpACRIcardTotal);
                    sqty.QTY = tempNewQty;
                    //sqty.TOTAL = tmpACRIcardTotal.ToString();
                }
                else
                {
                    var tmpPrice = sqty.PRICE.ToString();
                    var tmpTotal = Convert.ToInt32(tmpPrice) * tempNewQty;
                    sqty.QTY = tempNewQty;
                    //sqty.TOTAL = tmpTotal.ToString();
                }

                Session["OPS_TEMP"] = result;
                opsGrid.DataSource = Session["OPS_TEMP"];
                opsGrid.DataBind();
                gridView.CancelEdit();
                e.Cancel = true;


            }
            catch (Exception ex)
            {
                var tempex = ex.ToString();
            }
        }

        protected void opsGrid_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e)
        {

            //if (!opsGrid.IsNewRowEditing) return;

            if (e.Column.FieldName == "NAME")
                e.Editor.ClientEnabled = false;
        }

        protected void opsGrid_SelectionChanged(object sender, EventArgs e)
        {

        }

        protected void selOPSSelectedItems_Callback(object sender, CallbackEventArgsBase e)
        {
            //var test = opsGrid.GetSelectedFieldValues("NAME", "PRICE", "QTY", "TOTAL");
            var test = opsGrid.GetSelectedFieldValues("DISP");
            var result = new List<string>();
            foreach (object row in test)
            {
                result.Add(row.ToString());
            }
            //foreach (object[] row in test)
            //{
            //    result.Add(string.Format("{0} @{1} x {2} ({3})", row[0], row[1], row[2], row[3]));
            //}

            selOPSSelectedItems.DataSource = result;
            selOPSSelectedItems.DataBind();
        }
        #endregion



        
    }
}
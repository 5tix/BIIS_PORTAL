using BIIS_PORTAL.ecc.Helper;
using BIIS_PORTAL.ecc_approval.Helper;
using DevExpress.XtraPrinting;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ecc
{
    public partial class generate_or1 : System.Web.UI.Page
    {
        ConnectionString Connstring = new ConnectionString();
        evaluationHelper eh = new evaluationHelper();

        protected void Page_Load(object sender, EventArgs e)
        {

            tempPrintOR();

            if (Page.IsPostBack != true)
            {
                
            }
            loadList();
        }

        private void tempPrintOR()
        {
            bool printFlag;
            if (Request.QueryString["Print"] != null && Boolean.TryParse((string)Request.QueryString["Print"], out printFlag) && printFlag)
            {
                //Printing

                ECC_ORv2 or = new ECC_ORv2();
                or.Parameters["APP_ID"].Value = Session["SEL_APP_ID"].ToString();
                or.Parameters["BIRTHDAY"].Value = Session["SEL_BIRTHDAY"].ToString();
                or.Parameters["FULLNAME"].Value = Session["SEL_FULLNAME"].ToString();
                or.Parameters["NATIONALITY"].Value = Session["SEL_NATIONALITY"].ToString();
                or.xrBarCode1.Text = Session["SEL_APP_ID"].ToString();
                or.CreateDocument();

                using (MemoryStream ms = new MemoryStream())
                {
                    or.ExportToPdf(ms, new PdfExportOptions() { ShowPrintDialogOnOpen = true });
                    WriteDocumentToResponse(ms.ToArray(), "pdf", true, "ReportOR.pdf");
                }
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

        private void loadList()
        {

            var query = @"SELECT a.ID, a.REF_NO, a.PROFILE_ID AS ARPSID, p.SSRN, at.NAME, aa.STATUS_DESC FROM BI_VAIS_2.APPS a LEFT JOIN BI_ARP.""Profile"" p ON p.""Id"" = a.PROFILE_ID LEFT JOIN BI_VAIS_2.APP_TYPES at ON at.ID = a.APPTYPE_ID LEFT JOIN BI_VAIS_2.APP_STATUS aa ON aa.ID = a.STATUS WHERE a.STATUS IN ('5')";
            sqldtList.SelectCommand = query;
            sqldtList.DataBind();
        }

        protected void lblPANEL_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var ApplicID = hiddenSelectedID.Value;
            lblSelectedApplicID.Text = ApplicID;
            lblSelectedSSRN.Text = "SSRN: " + hiddenSelectedSSRN.Value;
            lblSelectedREFNO.Text = "Reference No: " + hiddenSelectedREFNO.Value;
            lblSelectedApplicType.Text = hiddenSelectedApplicType.Value;

            //ARPS details
            GET_ARPS_DETAILS(hiddenSelectedSSRN.Value);
            var tempArpsID = txtArpsID.Text;
            LoadImage(tempArpsID);

            Session["SEL_APP_ID"] = hiddenSelectedID.Value;
            Session["SEL_BIRTHDAY"] = txtArpsDOB1.Text;
            Session["SEL_FULLNAME"] = txtArpsFname.Text + " " + txtArpsLname.Text;
            Session["SEL_NATIONALITY"] = txtArpsCitz.Text;

            lblOPSBy.Text = eh.getOPSByName(ApplicID) +" (" + eh.getOPSByDate(ApplicID) +")";

            //fill assessed items
            dtAssessedItems.SelectParameters["APP_ID"].DefaultValue = ApplicID;

        }

        #region ARPS Details 

        void LoadImage(string ARPS_ID)
        {
            try
            {
                byte[] bytes;
                using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
                {
                    conn.Open();
                    //string query = @"Select ""Face"" From BI_ARP.""ProfileFaceRecog"" WHERE (""ProfileId""= :ProfileID)";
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

        private Boolean GET_ARPS_DETAILS(string searchData)
        {
            dtARPSDetails.SelectParameters["SRCHDATA"].DefaultValue = searchData;
            frmARPSData.DataBind();
            return true;
        }

        public class ArpsSearchResponse
        {
            public string Id { get; set; }
            public string SSRN { get; set; }
            public string FullName { get; set; }
            public string LastName { get; set; }
            public string FirstName { get; set; }
            public string MiddleName { get; set; }
            public string Suffix { get; set; }
            public DateTime BirthDate { get; set; }
            public string Sex { get; set; }
            public string Citizenship { get; set; }
            public string CivilStatus { get; set; }
            public string VisaStatus { get; set; }

        }

        //protected void txtArpsDOB_DataBound(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        //txtArpsDOB.Text = String.Format("{0:d}", Convert.ToDateTime(txtArpsDOB.Text));
        //        txtArpsDOB.Text = String.Format("{0:MMMM dd, yyyy}", Convert.ToDateTime(txtArpsDOB.Text));

        //        //var ndFormat = String.Format("{0:yyyy-MM-dd}", Convert.ToDateTime(txtArpsDOB.Text));
        //        //hiddenARPSDOB.Value = ndFormat;

        //    }
        //    catch
        //    {

        //    }
        //}

        //protected void txtArpsPassportExpiry_DataBound(object sender, EventArgs e)
        //{
        //    try
        //    {
        //        txtArpsPassportExpiry.Text = String.Format("{0:MMMM dd, yyyy}", Convert.ToDateTime(txtArpsPassportExpiry.Text));
        //    }
        //    catch
        //    {

        //    }
        //}

        #endregion

        protected void cbpActions_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var ApplicID = hiddenSelectedID.Value;
            var SSRN = hiddenSelectedSSRN.Value;
            var REFNO = hiddenSelectedREFNO.Value;
            var tempCallbackAction = e.Parameter.ToString();
            successcallback.Value = "";

            //SAVE OR DETAILS
            if (tempCallbackAction == "saveORDetails")
            {
                if (saveORDetails(ApplicID, REFNO) == false)
                {
                    successcallback.Value = "failed";
                    lblMsg.Text = "CALL ADMINISTRATOR. ERROR ON SAVING ECC DETAILS";
                }
                else
                {
                    //showPrintOR();
                    successcallback.Value = "finished";
                }
            }

            if (tempCallbackAction == "printORDetails")
            {
                lblMsg.Text = "PRINTING OR";
                successcallback.Value = "finished";
                //try
                //{
                //    ECC_ORv2 or = new ECC_ORv2();
                //    or.Parameters["APP_ID"].Value = ApplicID;
                //    or.Parameters["BIRTHDAY"].Value = txtArpsDOB.Text;
                //    or.Parameters["FULLNAME"].Value = txtArpsFname.Text + " " + txtArpsLname.Text;
                //    or.Parameters["NATIONALITY"].Value = txtArpsCitz.Text;
                //    or.xrBarCode1.Text = ApplicID;
                //    or.CreateDocument();
                //    PrintToolBase tool = new PrintToolBase(or.PrintingSystem);
                //    tool.PrintingSystem.StartPrint += PrintingSystem_StartPrint;
                //    tool.Print();
                //    successcallback.Value = "finished";
                //    lblMsg.Text = "PRINTING OR";
                //}
                //catch (Exception ex)
                //{
                //    successcallback.Value = "errorPrinting";
                //    //lblMsg.Text = "CALL ADMINISTRATOR. ERROR ON PRINTING";
                //    lblMsg.Text = ex.ToString();
                //}

            }

        }

        private void PrintingSystem_StartPrint(object sender, PrintDocumentEventArgs e)
        {
            e.PrintDocument.PrinterSettings.Copies = 1;
        }

        private bool saveORDetails(string ApplicID, string REFNO)
        {
            if (startSavingOR(ApplicID, REFNO, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString()) == true)
            {
                lblMsg.Text = "OR DETAILS SUCCESSFULLY SAVED";
                //show print button
                return true;
            }
            else return false;
        }

        public string GET_OR_NUMBER()
        {
            using (var conn = Connstring.GetConnection())
            {
                conn.Open();

                string query = "select OR_SEQ.nextval from dual";
                using (var cmd = new OracleCommand(query, conn))
                {
                    OracleDataReader reader = cmd.ExecuteReader();
                    var dt = new DataTable();
                    dt.Load(reader);
                    if (dt.Rows.Count > 0)
                    {
                        var number = Convert.ToInt32(dt.Rows[0]["NEXTVAL"].ToString());
                        var tempNumber = $"{number:000000}";

                        string opsNumber = DateTime.Now.Year.ToString() + tempNumber;
                        return opsNumber;
                    }
                }
            }
            return null;
        }

        public Boolean startSavingOR(string ApplicID, string REFNO, string CREATED_BY, string CREATED_BY_FULLNAME)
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
                            var nextStatus = "6"; //(for REVIEWING)

                            //update app_fees status
                            string query1 = "UPDATE APP_FEES SET STATUS = :STATUS WHERE APP_ID = :APP_ID AND STATUS IS NULL";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "PAID";
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();

                            //update apps status to NEXT STATUS
                            //generate ops number and update cq search field
                            var newORnumber = GET_OR_NUMBER();
                            var oldCQSearch = eh.getCQSearch(ApplicID);
                            var newCQSearch = oldCQSearch + " " + newORnumber;
                            string query2 = "UPDATE APPS SET STATUS = :STATUS, OR_ID = :OR_ID, CQ_SEARCH = :CQ_SEARCH WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query2;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = nextStatus;
                            cmd.Parameters.Add("OR_ID", OracleDbType.NVarchar2).Value = newORnumber;
                            cmd.Parameters.Add("CQ_SEARCH", OracleDbType.NVarchar2).Value = newCQSearch;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.ExecuteNonQuery();


                            //save into app_action (or)
                            string query3 = "INSERT INTO APP_ACTIONS (ID, APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:ID, :APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query3;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = System.Guid.NewGuid().ToString();
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "ISSUED OFFICIAL RECEIPT (OR)";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = ""; 
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                            //cmd.Parameters.Add("CREATED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.ExecuteNonQuery();

                            //update eservices transaction status to NEXT STATUS
                            string query4 = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query4;
                            cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = nextStatus;
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = REFNO;
                            cmd.ExecuteNonQuery();

                            //UPDATE ECC DETAILS TABLE OR SECTION
                            string query5 = "UPDATE ECC_DETAILS SET OR_BY = :OR_BY, OR_BY_FULLNAME = :OR_BY_FULLNAME, OR_DATE = :OR_DATE  WHERE APP_ID = :APP_ID";

                            cmd.Parameters.Clear();
                            cmd.CommandText = query5;
                            cmd.Parameters.Add("OR_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                            cmd.Parameters.Add("OR_BY_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                            cmd.Parameters.Add("OR_DATE", OracleDbType.Date).Value = DateTime.Now;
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

        //void showPrintOR()
        //{
        //    var ApplicID = hiddenSelectedID.Value;
        //    var or = new ECC_ORv2();
        //    or.sqlDataSource1.ConnectionName = ConfigurationManager.ConnectionStrings["ECC_OPS_REPORT"].Name;
        //    or.Parameters["APP_ID"].Value = ApplicID;
        //    //or.Parameters["ASSESSOR"].Value = tempUserID;
        //    or.Parameters["BIRTHDAY"].Value = txtArpsDOB.Text;
        //    or.Parameters["FULLNAME"].Value = txtArpsFname.Text + " " + txtArpsLname.Text;
        //    or.Parameters["NATIONALITY"].Value = txtArpsCitz.Text;
        //    or.CreateDocument();
        //    ASPxDocumentViewer2.Report = or;
        //}

        //protected void cbpPrintOR_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        //{
        //    ECC_ORv2 or = new ECC_ORv2();
        //    //report.sqlDataSource1.ConnectionName = ConfigurationManager.ConnectionStrings["ECC_OPS_REPORT"].Name;
        //    var ApplicID = hiddenSelectedID.Value;

        //    //var tempUserID = Session["USER_ID"].ToString();
        //    //var tempUserFullname = Session["FULLNAME"].ToString();


        //    or.Parameters["APP_ID"].Value = ApplicID;
        //    or.Parameters["BIRTHDAY"].Value = txtArpsDOB.Text;
        //    or.Parameters["FULLNAME"].Value = txtArpsFname.Text + " " + txtArpsLname.Text;
        //    or.Parameters["NATIONALITY"].Value = txtArpsCitz.Text;
        //    or.xrBarCode1.Text = ApplicID;
        //    or.CreateDocument();
        //    //ASPxDocumentViewer1.Report = or;
        //    //docviewer1.Report = report;
        //    //DocumentViewwePrint.OpenReport(or);
        //    or.CreateDocument();
        //    PrintToolBase tool = new PrintToolBase(or.PrintingSystem);
        //    tool.Print();
        //}
    }
}
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.Helper;
using Dapper;
using DevExpress.Web;
using DevExpress.Web.Data;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using RestSharp;

namespace BIIS_PORTAL.ecompliance
{
    public partial class weg_approval : System.Web.UI.Page
    {
        public class WEG_COMPANION
        {
            public string COMPANION_FIRST_NAME { get; set; }
            public string COMPANION_MIDDLE_NAME { get; set; }
            public string COMPANION_LAST_NAME { get; set; }
            public string COMPANION_RELATIONSHIP { get; set; }
            public string COMPANION_PASSPORT_NO { get; set; }
            public string COMPANION_PLACE_OF_ISSUANCE { get; set; }
            public string PASSPORT_EXPIRY { get; set; }
        }

        public class ResultBody
        {
            public string Message { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            //Session["USER_LOC_CODE"] = "500";
            //Session["USER_LOC_NAME"] = "Main Office";
            //Session["USERNAME"] = "lr";
            //Session["FULLNAME"] = "sampleF";
            //Session["USER_ID"] = "123";

            var userLoc = Convert.ToString(Session["USER_LOC_NAME"]);
            var location = !String.IsNullOrEmpty(userLoc) ? "Location: " + userLoc : "LOCATION NOT FOUND";
            lblUserLocation.Text = location;
            detailUserLocation.Text = location;
            detailUser.Text = !String.IsNullOrEmpty(userLoc) ? "User: " + Convert.ToString(Session["USERNAME"]) : "";

            loadPDFViewer(Convert.ToString(hiddenPdfId.Value));
        }

        protected void cbPdfViewer_OnCallback(object sender, CallbackEventArgsBase e)
        {
            loadPDFViewer(Convert.ToString(e.Parameter));
        }

        protected void cbApproval_OnCallback(object sender, CallbackEventArgsBase e)
        {
            ASPxCallbackPanel callbackPanel = (ASPxCallbackPanel)sender;
            bool isValid = ASPxEdit.ValidateEditorsInContainer(callbackPanel);

            if (isValid)
            {
                var appId = hiddenAppId.Value;
                var refNo = hiddenReferenceNo.Value;
                if (appId != null)
                {
                    var status = Convert.ToInt32(Status.Value);
                    var remarks = Convert.ToString(Remarks.Value);
                    var insertAppActionData = new
                    {
                        APP_ID = appId,
                        USER_ID = Session["USER_ID"],
                        USER_FULLNAME = Session["FULLNAME"],
                        ACT_TAKEN = Convert.ToInt32(Status.Value) == 9 ? "APPROVED" : "DISAPPROVED",
                        REMARKS = remarks,
                        CREATED_BY = Session["FULLNAME"],
                    };

                    using (OracleConnection conn =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2"].ConnectionString))
                    {
                        conn.Open();
                        using (OracleTransaction tran = conn.BeginTransaction())
                        {
                            try
                            {
                                cbApproval.JSProperties["cpType"] = "DB";
                                if (status == 102)
                                {
                                    callDisapproveAPI(new
                                    {
                                        Status = Convert.ToString(Status.Value),
                                        ReferenceNo = refNo,
                                        Remarks = remarks,
                                    });
                                }
                                else
                                {
                                    conn.Execute("UPDATE APPS SET STATUS = :STATUS WHERE ID = :APP_ID", new
                                    {
                                        STATUS = status,
                                        APP_ID = appId
                                    }, transaction: tran);

                                    conn.Execute(
                                        "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS WHERE REFERENCE_NO = :REFERENCE_NO",
                                        new
                                        {
                                            STATUS = status,
                                            REFERENCE_NO = refNo
                                        }, transaction: tran);

                                    conn.Execute(
                                        "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)",
                                        insertAppActionData,
                                        transaction: tran
                                    );

                                    tran.Commit();
                                }

                                cbApproval.JSProperties["cpResponseStatus"] = "SUCCESS";
                                cbApproval.JSProperties["cpResponseMessage"] =
                                    String.Format("You have successfully updated Reference No : {0}", refNo);
                            }
                            catch (Exception ex)
                            {
                                tran.Rollback();
                                cbApproval.JSProperties["cpResponseStatus"] = "FAILED";
                                cbApproval.JSProperties["cpResponseMessage"] =
                                    "Something went wrong. Please try again later";
                            }
                        }

                    }
                }
            }
            else
            {
                cbApproval.JSProperties["cpType"] = "Wrong Password";
            }
        }

        private void callDisapproveAPI(object data)
        {
            var uri = "BISYSTEMCENTRAL/api/eservices/weg/update_status";
            try
            {
                var client = new RestClient(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI_2"] + uri);
                var request = new RestRequest();

                request.Method = Method.POST;
                request.AddHeader("Content-Type", "application/json");
                request.RequestFormat = DataFormat.Json;
                request.AddBody(data);
                request.AddParameter("application/json",  ParameterType.RequestBody);

                var clientResponse = client.Execute(request);
                if (clientResponse != null && clientResponse.StatusCode != HttpStatusCode.OK)
                {
                    var content = "";
                    if (clientResponse.StatusCode == HttpStatusCode.BadRequest)
                    {
                        content = JsonConvert.DeserializeObject<ResultBody>(clientResponse.Content).Message;
                        throw new Exception(content);
                    }
                }
            }
            catch (Exception exception)
            {
                throw exception;
            }

        }

        protected void txtConfirmPW_OnValidation(object sender, ValidationEventArgs e)
        {
            var username = Session["USERNAME"] != null ? Convert.ToString(Session["USERNAME"]) : "";
            var password = Convert.ToString(txtConfirmPW.Value);

            var isLoginValid = LoginHelper.IsValidLoginCredentials(username, password);

            e.IsValid = isLoginValid;
            e.ErrorText = isLoginValid ? "" : "Wrong Password";
        }

        private void loadPDFViewer(string id)
        {
            try
            {
                if (id != "")
                {
                    String dbCommandString = "";
                    using (OracleConnection dbConnect =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2"]
                               .ConnectionString))
                    {

                        dbConnect.Open();
                        dbCommandString =
                            String.Format("SELECT ATTACHMENT_FILE FROM EFORMS_WEG_REQUIREMENTS WHERE ID = '{0}'", id);
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                            {
                                if (dbReader.Read())
                                {
                                    pdfViewer.PdfData = (byte[])dbReader[0];
                                }
                            }
                        }

                        dbConnect.Close();
                    }
                }
            }
            catch (Exception ex)
            {
                throw ex;
            }
        }

        protected void cbCompanion_OnCallback(object sender, CallbackEventArgsBase e)
        {
            var refNo = e.Parameter;
            using (OracleConnection conn =
                   new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2"].ConnectionString))
            {
                conn.Open();
                using (OracleTransaction tran = conn.BeginTransaction())
                {
                    try
                    {
                        var query = $"SELECT ew.*, TO_CHAR(ew.COMPANION_PASSPORT_EXPIRY, 'mm/dd/yyyy') PASSPORT_EXPIRY FROM EFORMS_WEG ew WHERE ew.REFERENCE_NO = '{refNo}'";
                        var result = conn.QueryFirstOrDefault<WEG_COMPANION>(query);

                        var middleName = result.COMPANION_MIDDLE_NAME == null ? " " : result.COMPANION_MIDDLE_NAME;
                        var fullName = result.COMPANION_FIRST_NAME +  middleName + result.COMPANION_LAST_NAME;

                        companionFullName.Text =
                            concatString(result.COMPANION_FIRST_NAME, "Companion Fullname: ", fullName);
                        companionRelationship.Text = concatString( result.COMPANION_RELATIONSHIP, "Companion Relationship: ");
                        companionPassportNo.Text = concatString(result.COMPANION_PASSPORT_NO, "Companion Passport No: ");
                        companionPlaceOfIssuance.Text = concatString(result.COMPANION_PLACE_OF_ISSUANCE, "Companion Place of Issuance: ");
                        companionPassportExpiry.Text = concatString(result.PASSPORT_EXPIRY, "Companion Passport Expiry: ");
                    }
                    catch (Exception ex)
                    {
                        throw ex;
                    }
                }
            }
        }

        private string concatString(string field, string label, string text = null)
        {
            if (field == null)
            {
                return label + "N/A";
            }
            return text == null ? label + field : label + text;
        }
    }
}
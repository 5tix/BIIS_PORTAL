using BIIS_PORTAL.Helper;
using Dapper;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ecompliance
{
    public partial class tve_approval : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            if (!IsPostBack)
            {
                // Note: For testing
                //Session["USER_LOC_CODE"] = "500";
                //Session["USERNAME"] = "lr";
                //Session["FULLNAME"] = "sampleF";
                //Session["USER_ID"] = "123";

                lblUserLocation.Text = Convert.ToString(Session["USER_LOC_NAME"]);
            }

        }

        protected void cbApproval_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            ASPxCallbackPanel callbackPanel = (ASPxCallbackPanel)sender;
            bool isValid = ASPxEdit.ValidateEditorsInContainer(callbackPanel);

            if (isValid)
            {
                var appId = hiddenAppId.Value;
                var refNo = hiddenReferenceNo.Value;
                if(appId != null)
                {
                    var status = Convert.ToInt32(Status.Value) == 1 ? 9 : 102;
                    var remarks = Convert.ToString(Remarks.Value);
                    var insertAppActionData = new
                    {
                        APP_ID = appId,
                        USER_ID = Session["USER_ID"],
                        USER_FULLNAME = Session["FULLNAME"],
                        ACT_TAKEN = Convert.ToInt32(Status.Value) == 1 ? "APPROVED" : "DISAPPROVED",
                        REMARKS = remarks,
                        CREATED_BY = Session["USER_ID"],
                    };

                    using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2"].ConnectionString))
                    {
                        conn.Open();
                        using (OracleTransaction tran = conn.BeginTransaction())
                        {
                            try
                            {
                                cbApproval.JSProperties["cpType"] = "DB";
                                conn.Execute("UPDATE APPS SET STATUS = :STATUS WHERE ID = :APP_ID", new
                                {
                                    STATUS = status,
                                    APP_ID = appId
                                }, transaction: tran);

                                conn.Execute("INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)",
                                insertAppActionData,
                                transaction: tran
                                );

                                tran.Commit();

                                cbApproval.JSProperties["cpResponseStatus"] = "SUCCESS";
                                cbApproval.JSProperties["cpResponseMessage"] = String.Format("You have successfully updated Reference No : {0}", refNo);
                            }
                            catch (Exception ex)
                            {
                                tran.Rollback();
                                cbApproval.JSProperties["cpResponseStatus"] = "FAILED";
                                cbApproval.JSProperties["cpResponseMessage"] = "Something went wrong. Please try again later";
                            }
                        }

                    }
                }

            }
            else
            {
                cbApproval.JSProperties["cpType"] = "VALIDATE";
                
            }
        }

        protected void cbBinaryImage_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if(e.Parameter != null)
            {
                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES"].ConnectionString))
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {
                        cmd.Parameters.Clear();
                        cmd.CommandText = string.Format("SELECT VISA_FILE FROM EFORMS_TVE WHERE REFERENCE_NO = '{0}' ", e.Parameter);

                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                try
                                {
                                    visaFile.Value = (dr.GetValue(0) as byte[]);
                                }
                                catch (Exception)
                                {
                                }

                            }
                        }
                    }
                }
            }
        }

        protected void txtConfirmPW_Validation(object sender, ValidationEventArgs e)
        {
            var username = Session["USERNAME"] != null ? Convert.ToString(Session["USERNAME"]) : "";
            var password = Convert.ToString(txtConfirmPW.Value);
            var isLoginValid = LoginHelper.IsValidLoginCredentials(username, password);

       

            e.IsValid = isLoginValid;
            e.ErrorText = isLoginValid ? "" : "Wrong Password";
        }
    }
}
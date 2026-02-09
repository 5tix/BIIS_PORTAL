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
    public partial class cancel_pb : System.Web.UI.Page
    {
        EvaluationModel em = new EvaluationModel();
        EvaluationClass ec = new EvaluationClass();
        EvaluationQuery eq = new EvaluationQuery();

        protected void Page_Load(object sender, EventArgs e)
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

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await eq.GetMainGridLists_ExemtedReleased(Session["USER_LOC_CODE"].ToString());
        }

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (getRegistrationDetails_paperBased() == true)
            {
                lblSelApplicID.Text = hidApplicID.Value;
                lblSelRefNo.Text = "Ref No.: " + hidRefNo.Value;
                lblSelICardNo.Text = "I-Card No.: " + hidICardNo.Value;
            }
            else
            {
                //show popup message that icard number does not exist
            }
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
                    cmd.CommandText = "SELECT * FROM ARIS_REGISTRATIONS ar INNER JOIN ARIS_PROFILE ap ON ap.REG_ID = AR.ID INNER JOIN ARIS_ADDRESS_DETAILS ad ON ad.REG_ID = ar.ID WHERE ar.ID = :ID";
                    cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = hidArisRegId.Value;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {
                                lblICard.Text = dr["ICARD_NO"].ToString();
                                lblICFullname.Text = dr["LAST_NAME"].ToString() + ", " + dr["FIRST_NAME"].ToString();
                                lblICDOB.Text = Convert.ToDateTime(dr["DOB"].ToString()).ToString("MM/dd/yyyy");
                                lblICCitz.Text = dr["COUNTRY_CITIZENSHIP"].ToString();
                                lblICGender.Text = dr["GENDER"].ToString();

                                lblICAuthStay.Text = dr["AUTHORIZED_STAY"].ToString();
                                lblICDocIssuedAt.Text = dr["DOCUMENT_ISSUED_AT"].ToString();
                                lblICDocIssuedDate.Text = Convert.ToDateTime(dr["DOCUMENT_ISSUED_DATE"].ToString()).ToString("MM/dd/yyyy");

                                cbPanelAction.Value = "200"; //OK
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
                if (startCanelExempted(hidApplicID.Value) == true)
                {
                    btnCancelAnnual.Visible = false;
                    cbActionResult.Value = "success";
                    lblMsg.Text = "ANNUAL REPORT SUCCESSFULLY CANCELLED";
                }
                else
                {
                    cbActionResult.Value = "error";
                    lblMsg.Text = "ERROR..";
                }
            }
        }

        public bool startCanelExempted(string ApplicID)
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

                            string query2 = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query2;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "CANCELLED EXEMPTED ANNUAL REPORT";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = "ICard No.: " + hidICardNo.Value + ", Remarks: " + txtRemarks.Text;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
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

                            string query3 = "UPDATE ARIS_PAYMENTS SET STATUS = :STATUS WHERE APPLIC_ID = :APPLIC_ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query3;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "0";
                            cmd.Parameters.Add("APPLIC_ID", OracleDbType.NVarchar2).Value = ApplicID;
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
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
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
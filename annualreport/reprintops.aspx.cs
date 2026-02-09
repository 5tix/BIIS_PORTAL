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

namespace BIIS_PORTAL.annualreport
{
    public partial class RePrintOPS : System.Web.UI.Page
    {
        EvaluationModel em = new EvaluationModel();
        EvaluationClass ec = new EvaluationClass();
        EvaluationQuery eq = new EvaluationQuery();

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST LAYDIA";

            //Session["PRINT_APPLICID"] = hidApplicID.Value;
            //Session["PRINT_OPSNUM"] = hidOPSno.Value;

            //Session["PRINT_DOB"] = Convert.ToDateTime(DateTime.Now).ToString("MM/dd/yyyy");
            //Session["PRINT_CITZ"] = "South Korea Test";
            //Session["PRINT_FULLNAME"] = "TEST NAME";
            //Session["PRINT_TYPECODE"] = "086";
            //Session["PRINT_REFNO"] = hidRefNo.Value;
            //END TEST

            string user_loc_code = null;
            if (Session["USER_LOC_CODE"] != null) user_loc_code = Session["USER_LOC_CODE"].ToString();

            if (string.IsNullOrEmpty(user_loc_code) == false)
            {
                MainGrid.DataBind();
                lblUserLocation.Text = Session["USER_LOC_NAME"].ToString();
                lblLoggedInUser.Text = Session["USERNAME"].ToString();
            }
            else lblUserLocation.Text = "LOCATION NOT FOUND";
        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await eq.GetMainGridLists_RePrintOPS(Session["USER_LOC_CODE"].ToString());
        }

        protected void cbpGetDetails_Callback(object sender, CallbackEventArgsBase e)
        {
            //TEST
            //hidStat.Value = "success"; //OK

            //UNCOMMENT IF NOT TESTING
            if (saveAction(hidApplicID.Value) == true)
            {
                if (GetDetails() == true)
                {
                    lblMsg.Text = "CLICKED RE-PRINT FOR APPLICATION " + hidApplicID.Value;
                }
                else
                {
                    lblMsg.Text = "ERROR [1]";
                }     
            }
            else
            {
                lblMsg.Text = "ERROR [0]";
            }
            
        }

        private bool GetDetails()
        {
            string tempJsonResp = ec.GetWR(ec.URI_Icard_GetInfo + hidICardNo.Value);

            if (tempJsonResp != null)
            {
                //check if response contains error word
                if (tempJsonResp.Contains("Error") == false)
                {
                    try
                    {
                        dynamic data = JObject.Parse(tempJsonResp);
                        Session["PRINT_APPLICID"] = hidApplicID.Value;
                        Session["PRINT_OPSNUM"] = hidOPSno.Value;

                        Session["PRINT_DOB"] = Convert.ToDateTime(data.BIRTHDATE).ToString("MM/dd/yyyy");
                        Session["PRINT_CITZ"] = data.COUNTRYNAME;
                        Session["PRINT_FULLNAME"] = data.FULLNAME;
                        Session["PRINT_TYPECODE"] = hidAppTypeID.Value;
                        Session["PRINT_REFNO"] = hidRefNo.Value;
                        hidStat.Value = "success"; //OK
                        return true;
                    }
                    catch (Exception ex)
                    {
                        hidStat.Value = "error"; //ERROR
                        return false;   
                    }
                }
                else
                {
                    hidStat.Value = "data not found"; //DATA NOT FOUND
                    return false;
                }
            }
            else
            {
                hidStat.Value = "error"; //ERROR
                return false;
            }

        }

        public bool saveAction(string ApplicID)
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
                            string query = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = ApplicID;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "CLICKED RE-PRINT OPS";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = "OPS No.: " + hidOPSno.Value;
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.ExecuteNonQuery();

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
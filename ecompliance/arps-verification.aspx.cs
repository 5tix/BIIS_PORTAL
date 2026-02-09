using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Net.NetworkInformation;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ecompliance
{
    public partial class arps_verification : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST LAYDIA";
            //END TEST


            if (Session["USER_LOC_CODE"].ToString() != "")
            {
                MainGrid.DataBind();
                //lblUserLocation.Text = Session["USER_LOC_NAME"].ToString();
                //lblUser_Location.Text = "Location: " + Session["USER_LOC_NAME"].ToString();
                //lblUser_Name.Text = "User: " + Session["USERNAME"].ToString();
            }
        }

        #region "Connections"
        public static OracleConnection GetConnection_EServices()
        {
            String connection = ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient_ECC"].ToString();
            return new OracleConnection(connection);
        }
        public OracleConnection GetConnection_EServices2()
        {
            String connection = ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient_ECC"].ToString();
            return new OracleConnection(connection);
        }
        public static OracleConnection GetConnection_Vais()
        {
            String connection = ConfigurationManager.ConnectionStrings["BI_VAIS_2_153"].ToString();
            return new OracleConnection(connection);
        }
        public OracleConnection GetConnection_Vais2()
        {
            String connection = ConfigurationManager.ConnectionStrings["BI_VAIS_2_153"].ToString();
            return new OracleConnection(connection);
        }
        #endregion

        #region "Main Grid"


        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await GetMainGridLists_ForProfileVerification();
        }

        public async Task<IEnumerable<GridLists_ForProfileVerification>> GetMainGridLists_ForProfileVerification()
        {
            using (IDbConnection connection = GetConnection_Vais())
                return await connection.QueryAsync<GridLists_ForProfileVerification>(sql: @"SELECT A.ID, A.REF_NO, A.SSRN, A.APP_NAME, A.APPTYPE_ID, A.CREATED, CONCAT(AP.FIRSTNAME, (' ' || AP.LASTNAME)) AS APPLICANT_NAME FROM APPS A LEFT JOIN APP_PROFILES AP ON AP.APP_ID = A.ID WHERE A.STATUS='1'");
        }

        public class GridLists_ForProfileVerification
        {
            public string ID { get; set; }
            public string REF_NO { get; set; }
            public string SSRN { get; set; }
            public string APPLICANT_NAME { get; set; }
            public DateTime CREATED { get; set; }
            public string APP_NAME { get; set; }
            public string APPTYPE_ID { get; set; }
        }


        #endregion

        #region "Get Application Details and ARPS"

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            

            string tempSSRN;
            try
            {
                tempSSRN = hidDetails["SSRN"].ToString();
            }
            catch
            {
                hidDetails["SSRN"] = "";
                tempSSRN = null;
            }

            if (getRegistrationDetails_AppProfiles(hidDetails["Id"].ToString(), tempSSRN) == true)
            {
                lblSelRefNo.Text = hidDetails["RefNo"].ToString();
                lblSelServiceName.Text = hidDetails["AppName"].ToString();

                lblUser_Location.Text = "Location :" + Session["USER_LOC_NAME"].ToString();
                lblUser_Name.Text = "User :" + Session["USERNAME"].ToString();

                string srchData = "";
                if (string.IsNullOrEmpty(tempSSRN) == true)
                {
                    srchData = txtRegFirstname.Text + " " + txtRegLastname.Text;
                    cbGetDetailsAction.Value = "load_reg_details_success"; //OK
                }
                else
                {
                    srchData = hidDetails["SSRN"].ToString();
                    //cbGetDetailsAction.Value = "load_reg_details_success_ssrn"; //OK with ssrn

                    var tempParam = e.Parameter.ToString();
                    if (tempParam == "LoadRegistrationDetails")
                    {
                        cbGetDetailsAction.Value = "load_reg_details_success_ssrn"; //OK with ssrn
                    }
                    else if (tempParam == "ReLoadRegistrationDetails")
                    {
                        cbGetDetailsAction.Value = "reload_reg_details_success"; //OK reload
                    }

                }

                //load arps
                Session["srchData"] = srchData;
                if (Load_ARPS_Grid(srchData) == false)
                {
                    cbGetDetailsAction.Value = "load_reg_details_success_failed_arps"; //failed to load ssrn
                }
            }
            else cbGetDetailsAction.Value = "load_reg_details_error"; //failed to load details
        }

        private Boolean getRegistrationDetails_AppProfiles(string AppId, string tmpSSRN)
        {
            bool tempBool;
            using (var conn = GetConnection_Vais2())
            {
                conn.Open();
                using (var cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = "SELECT * FROM APP_PROFILES WHERE APP_ID = :APP_ID";
                    cmd.Parameters.Add("APP_ID", OracleDbType.Varchar2).Value = AppId;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {
                                lblRegSSRN.Text = tmpSSRN;

                                txtRegFirstname.Text = dr["FIRSTNAME"].ToString();
                                txtRegLastname.Text = dr["LASTNAME"].ToString();

                                lblRegMiddlename.Text = dr["MIDDLENAME"].ToString();
                                //lblRegSuffix.Text = dr["SUFFIX"].ToString();
                                lblRegDOB.Text = Convert.ToDateTime(dr["DOB"].ToString()).ToString("MMM dd, yyyy");
                               
                                lblRegGender.Text = dr["SEX"].ToString();
                                //lblRegCivilStatus.Text = dr["CIVIL_STATUS_ID"].ToString();
                                lblRegCitz.Text = dr["CITZ"].ToString(); // + " (" + dr["SHORT_NAME"].ToString() + ")";

                                hidDetails["DOB1"] = Convert.ToDateTime(dr["DOB"].ToString()).ToString("MM/dd/yyyy");
                                //hidDetails["Alpha3Code"]..Value = dr["ALPHA_CODE_3"].ToString();

                                tempBool = true;
                            }
                            else tempBool = false;
                        }
                        catch (Exception ex)
                        {
                            tempBool = false;
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }


        }

        private Boolean Load_ARPS_Grid(string srchData)
        {
            bool tempBool;
            Ping myPing = new Ping();
            PingReply reply = myPing.Send("172.15.0.181", 1000); //BI_ARP_CONN IP
            if (reply.Status == IPStatus.Success)
            {
                if (GET_ARPS_LIST(srchData) == true) tempBool = true;
                else tempBool = false;
            }
            else tempBool = false;

            return tempBool;
        }

        public class ArpsSearchResponse
        {
            public decimal SCORE { get; set; }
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
            public string PassportNo { get; set; }
            public string IssuedAt { get; set; }
            public DateTime Expiry { get; set; }
            public byte[] Face { get; set; }
        }

        private Boolean GET_ARPS_LIST(string searchData)
        {

            try
            {
                var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ARP_CONN"].ConnectionString);
                var result = conn.Query<ArpsSearchResponse>($"SELECT p.\"Id\", p.\"SSRN\", p.\"LastName\", p.\"FirstName\", p.\"MiddleName\", p.\"Suffix\", p.\"BirthDate\", p.\"Sex\", p.\"Citizenship\", p.\"CivilStatus\", pp.\"PassportNo\", pp.\"IssuedAt\", pp.\"Expiry\", pfr.\"Face\" FROM BI_ARP.\"Profile\" p LEFT JOIN BI_ARP.\"ProfileFaceImage\" pfr ON pfr.\"ProfileId\" = p.\"Id\" LEFT JOIN BI_ARP.\"ProfilePassport\" pp ON pp.\"ProfileId\" = p.\"Id\" WHERE CATSEARCH(p.CQ_SEARCH, '{ searchData }', NULL) > 0").ToList();

                if (result.Count != 0)
                {
                    var ssrnhit = result.FirstOrDefault(w => w.SSRN == lblRegSSRN.Text);
                    if (ssrnhit != null)
                    {
                        ssrnhit.SCORE += 100;
                    }

                    string temp1 = Convert.ToDateTime(hidDetails["DOB1"].ToString(), CultureInfo.InvariantCulture).ToString("yyyyMMdd");
                    var dobHits = result.Where(w => w.BirthDate.ToString("yyyyMMdd") == temp1).ToList();
                    dobHits.ForEach(fe => fe.SCORE += 75);

                    var citzHits = result.Where(w => w.Citizenship == lblRegCitz.Text).ToList();
                    citzHits.ForEach(fe => fe.SCORE += 25);


                    var lastNameHits = result.Where(w => w.LastName == txtRegFirstname.Text.Trim() || w.FirstName == txtRegLastname.Text.Trim()).ToList();
                    lastNameHits.ForEach(fe => fe.SCORE += 50);

                    var firstNameHits = result.Where(w => w.LastName == txtRegLastname.Text.Trim() || w.FirstName == txtRegFirstname.Text.Trim()).ToList();
                    lastNameHits.ForEach(fe => fe.SCORE += 50);


                    Session["PV_ARPS_DS"] = result.OrderByDescending(o => o.SCORE);
                    gridARPS.DataSource = Session["PV_ARPS_DS"];
                    
                }
                else
                {
                    Session["PV_ARPS_DS"] = null;
                    gridARPS.DataSource = null;
                }

                gridARPS.DataBind();
                return true;
            }
            catch (Exception ex)
            {
                return false;
            }

        }

        protected void gridARPS_DataBound(object sender, EventArgs e)
        {
            try
            {
                var temp_ssrn = hidDetails["SSRN"].ToString();
                if (string.IsNullOrEmpty(temp_ssrn) == true)
                {
                    gridARPS.Columns["Action"].Visible = true;
                }
                else
                {
                    gridARPS.Columns["Action"].Visible = false;
                }
            }
            catch (Exception ex)
            {

            }
        }

        protected void gridARPS_PageIndexChanged(object sender, EventArgs e)
        {
            Load_ARPS_Grid(Session["srchData"].ToString());
        }

        protected void gridARPS_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            try
            {
                string tempOLDOB = Convert.ToDateTime(hidDetails["DOB1"].ToString(), CultureInfo.InvariantCulture).ToString("yyyyMMdd");
                string tempArpsDOB = Convert.ToDateTime(e.GetValue("BirthDate")).ToString("yyyyMMdd"); //Convert.ToDateTime(e.GetValue("BirthDate")).ToString("dd/mm/yyyy");

                if (tempArpsDOB == tempOLDOB)
                {
                    if (e.DataColumn.FieldName == "BirthDate")
                    {
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ee6c4d");
                        e.Cell.Font.Bold = true;
                    }

                    //if (e.DataColumn.FieldName == "Sex")
                    //{
                    //    if (e.GetValue("Sex").ToString() == lblRegGender.Text)
                    //    {
                    //        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ee6c4d");
                    //        e.Cell.Font.Bold = true;
                    //    }
                    //}

                    if (e.DataColumn.FieldName == "Citizenship")
                    {
                        if (e.GetValue("Citizenship").ToString() == lblRegCitz.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ee6c4d");
                            e.Cell.Font.Bold = true;
                        }
                    }

                    //if (e.DataColumn.FieldName == "CivilStatus")
                    //{
                    //    if (e.GetValue("CivilStatus").ToString() == lblRegCivilStatus.Text)
                    //    {
                    //        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ee6c4d");
                    //        e.Cell.Font.Bold = true;
                    //    }
                    //}

                    if (e.DataColumn.FieldName == "LastName")
                    {
                        if (e.GetValue("LastName").ToString() == txtRegLastname.Text || e.GetValue("LastName").ToString() == txtRegFirstname.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ee6c4d");
                            e.Cell.Font.Bold = true;
                        }
                    }

                    if (e.DataColumn.FieldName == "FirstName")
                    {
                        if (e.GetValue("FirstName").ToString() == txtRegFirstname.Text || e.GetValue("FirstName").ToString() == txtRegLastname.Text)
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ee6c4d");
                            e.Cell.Font.Bold = true;
                        }
                    }

                    if (e.DataColumn.FieldName == "SSRN")
                    {
                        if (e.GetValue("SSRN").ToString() == hidDetails["SSRN"].ToString())
                        {
                            e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ee6c4d");
                            e.Cell.Font.Bold = true;
                        }
                    }
                }


            }
            catch
            {

            }
        }

        #endregion

        protected void cbpAction_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();
            if (tempParam == "save_selected_arps_to_profile")
            {
                if (save_selected_arps_to_profile() == true)
                {
                    //hidDetails["SSRN"]= hidSelARPS["SSRN"].ToString();
                    hidcbpAction.Value = "save_selected_arps_to_profile_success";
                }
                else hidcbpAction.Value = "save_selected_arps_to_profile_error";
            }
            
        }

        private Boolean save_selected_arps_to_profile()
        {
            string arpsId = hidSelARPS["Id"].ToString();
            string arpsSSRN = hidSelARPS["SSRN"].ToString();
            //string tempProfileUserID = hidSelOLProfileId.Value;

            if (string.IsNullOrEmpty(arpsSSRN) == false)
            {
                if (UpdateApplicationSSRN(arpsId, arpsSSRN, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString()) == true)
                {
                    return true;
                }
                else return false;
            }
            else return false;
        }

        public bool UpdateApplicationSSRN(string ARPS_ID, string SSRN_NO, string CREATED_BY, string CREATED_BY_FULLNAME)
        {
            Boolean tmpBool;
            using (var conn = GetConnection_Vais2())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string tmpId = hidDetails["Id"].ToString();
                            string query = "UPDATE APPS SET SSRN = :SSRN, STATUS = :STATUS WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query;
                            cmd.Parameters.Add("SSRN", OracleDbType.NVarchar2).Value = SSRN_NO;
                            cmd.Parameters.Add("STATUS", OracleDbType.NVarchar2).Value = "71";
                            //cmd.Parameters.Add("MODIFIED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                            //cmd.Parameters.Add("MODIFIED", OracleDbType.Date).Value = DateTime.Now;
                            cmd.Parameters.Add("ID", OracleDbType.NVarchar2).Value = tmpId;
                            cmd.ExecuteNonQuery();

                            string query2 = "UPDATE RECOG_APPLICATIONS SET APP_STATUS_ID = :APP_STATUS_ID, PREVIOUS_APP_STATUS_ID = :PREVIOUS_APP_STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query2;
                            cmd.Parameters.Add("APP_STATUS_ID", OracleDbType.NVarchar2).Value = "71";
                            cmd.Parameters.Add("PREVIOUS_APP_STATUS_ID", OracleDbType.NVarchar2).Value = "1";
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = hidDetails["RefNo"].ToString(); ;
                            cmd.ExecuteNonQuery();

                            string queryUpOLTransStatus = "UPDATE BI_ESERVICES.TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFERENCE_NO";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryUpOLTransStatus;
                            cmd.Parameters.Add("STATUS_ID", OracleDbType.NVarchar2).Value = "71";
                            cmd.Parameters.Add("REFERENCE_NO", OracleDbType.NVarchar2).Value = hidDetails["RefNo"].ToString();
                            cmd.ExecuteNonQuery();

                            string query3 = "INSERT INTO APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query3;
                            cmd.Parameters.Add("APP_ID", OracleDbType.NVarchar2).Value = tmpId;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = CREATED_BY;
                            cmd.Parameters.Add("USER_FULLNAME", OracleDbType.NVarchar2).Value = CREATED_BY_FULLNAME;
                            cmd.Parameters.Add("ACT_TAKEN", OracleDbType.NVarchar2).Value = "VERIFY APPLICATION SSRN";
                            cmd.Parameters.Add("REMARKS", OracleDbType.NVarchar2).Value = "";
                            cmd.Parameters.Add("CREATED_BY", OracleDbType.NVarchar2).Value = CREATED_BY;
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tmpBool = true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tmpBool = false;
                        }
                    }
                }
                conn.Close();
                return tmpBool;
            }
        }

    }
}
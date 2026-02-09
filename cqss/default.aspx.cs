using DevExpress.Web;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Dapper;
using BIIS_PORTAL.Helper;
using System.Data;
using BIIS_PORTAL.cqss.data;
using DevExpress.Xpo;
using DevExpress.Xpo.DB;

namespace BIIS_PORTAL.cqss
{
    public partial class cqss : System.Web.UI.Page
    {
        OracleConnection ConnTravel = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString);
        OracleConnection ConnDero = new OracleConnection(ConfigurationManager.ConnectionStrings["DERO_CONN_CQ"].ConnectionString);
        OracleConnection ConnTravelImage = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_IMG_CQ"].ConnectionString);
        OracleConnection ConnARPS = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ARP_CONN"].ConnectionString);
        OracleConnection ConnVims = new OracleConnection(ConfigurationManager.ConnectionStrings["VIMS_CONN_CQ"].ConnectionString);
        OracleConnection ConnAnnual = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString);
        OracleConnection ConnDrvs = new OracleConnection(ConfigurationManager.ConnectionStrings["DRVS_OracleDataAccessClient"].ConnectionString);

        protected void Page_Init(object sender, EventArgs e)
        {

            var list = Session["USER_GROUPS"] as List<BISystemCentralHelper.Usergroup>;

            foreach (TabPage tab in ASPxPageControlMain.TabPages)
            {
                // Comment to test
                 tab.ClientVisible = false;
            }

            if (list != null)
            {
                if (list.Find(f => f.GroupId == "3E606064BE9F4932B1B25C1A9537B2C7") != null)
                {
                    ASPxPageControlMain.TabPages.FindByName("TabArps").ClientVisible = true;
                }
                if (list.Find(f => f.GroupId == "E0C226848D3B493F82AC403FFF66A1DD") != null)
                {
                    ASPxPageControlMain.TabPages.FindByName("TabTravel").ClientVisible = true;
                }
                if (list.Find(f => f.GroupId == "E5D6AE1884BF46E69367B0D88C01979D") != null)
                {
                    ASPxPageControlMain.TabPages.FindByName("TabDero").ClientVisible = true;
                }
                if (list.Find(f => f.GroupId == "1C91E9805A2C4C26AABA4B432ABF9470") != null)
                {
                    ASPxPageControlMain.TabPages.FindByName("TabVims").ClientVisible = true;
                }
                if (list.Find(f => f.GroupId == "EFA2BE3CE7AB4D129F8CD93A20507E6E") != null)
                {
                    ASPxPageControlMain.TabPages.FindByName("TabAnnual").ClientVisible = true;
                }
                if (list.Find(f => f.GroupId == "55CF42308AB941C38C214A528A0A1C88") != null)
                {
                    ASPxPageControlMain.TabPages.FindByName("TabArps").ClientVisible = true;
                    ASPxPageControlMain.TabPages.FindByName("TabDero").ClientVisible = true;
                    ASPxPageControlMain.TabPages.FindByName("TabTravel").ClientVisible = true;
                    ASPxPageControlMain.TabPages.FindByName("TabVims").ClientVisible = true;
                    ASPxPageControlMain.TabPages.FindByName("TabAnnual").ClientVisible = true;
                    ASPxPageControlMain.TabPages.FindByName("TabDrvs").ClientVisible = true;
                    // EXTERNAL TAB / DATABASES
                    ASPxPageControlExternal.TabPages.FindByName("TabInterpolNominal").ClientVisible = true;
                    ASPxPageControlExternal.TabPages.FindByName("TabInterpolSltdandTdawn").ClientVisible = true;
                }

                // EXTERNAL TAB / DATABASES
                if (list.Find(f => f.GroupId == "A2152283458B478591F19D4462FC0861") != null)
                {

                    ASPxPageControlExternal.TabPages.FindByName("TabInterpolNominal").ClientVisible = true;
                    ASPxPageControlExternal.TabPages.FindByName("TabInterpolSltdandTdawn").ClientVisible = true;

                }

            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                return;
            Rebind();
        }
        void Rebind()
        {
            ASPxGridViewARPS.DataSource = Session["DS_ARPS"];
            ASPxGridViewDero.DataSource = Session["DS_DERO"];
            ASPxGridViewTravel.DataSource = Session["DS_TRAVEL"];
            ASPxGridView_Vims.DataSource = Session["DS_vims"];
            ASPxGridView_Annual.DataSource = Session["DS_annual"];
            ASPxGridView_Drvs.DataSource = Session["DS_drvs"];

            ASPxGridViewInterpol.DataSource = Session["DS_INTERPOL"];
            ASPxGridViewInterpolSltdTdawn.DataSource = Session["DS_INTERPOL_SLTDTDAWN"];

        } 
        protected void ASPxGridViewARPS_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            if (ASPxPageControlMain.TabPages.FindByName("TabArps").ClientVisible == true)
            {

                if (e.Parameters == "search")
                {
                    var sw = Stopwatch.StartNew();
                    ASPxGridViewARPS.DataSource = null;
                    ASPxGridViewARPS.DataBind();
                    ASPxGridViewARPS.JSProperties["cpError"] = null;

                    try
                    {
                        var result = ConnARPS.Query<ArpsSearchResponse>("SELECT \"Profile\".\"Id\", \"Profile\".SSRN, \"Profile\".\"LocationCode\", \"Profile\".\"LastName\", \"Profile\".\"FirstName\", \"Profile\".\"MiddleName\", \"Profile\".\"Suffix\", \"Profile\".\"BirthDate\", \"Profile\".\"Sex\", \"Profile\".\"Citizenship\",  \"Profile\".\"CivilStatus\", \"Profile\".\"MobileNumber\", \"Profile\".\"EMail\", \"Profile\".\"VisaStatus\", \"Profile\".\"ModifiedBy\", \"Profile\".\"Modified\", \"Profile\".\"CreatedBy\", \"Profile\".\"Created\", \"V_LocationCode\".\"LocationName\" FROM \"Profile\" INNER JOIN \"V_LocationCode\" ON \"Profile\".\"LocationCode\" = \"V_LocationCode\".\"LocationCode\" WHERE CATSEARCH(CQ_SEARCH, '" + txtSearchBox.Text + "' , null) > 0").ToList();

                        ASPxGridViewARPS.JSProperties["cpRecordCount"] = result.Count;
                        ASPxGridViewARPS.DataSource = result;
                        ASPxGridViewARPS.DataBind();
                        ASPxGridViewARPS.PageIndex = 0;

                        Session["DS_ARPS"] = result;

                        CreateLogs("ARPS", new { Request = txtSearchBox.Text, Response = result.Count }, "OK", sw.ElapsedMilliseconds, "CQSS_ARPS_LOGS", result.Select(s => s.Id));
                    }
                    catch (Exception ex)
                    {
                        ASPxGridViewARPS.JSProperties["cpError"] = ex.Message;
                        try
                        {
                            CreateLogs("ARPS", new { Request = txtSearchBox.Text, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_ARPS_LOGS");
                        }
                        catch (Exception ex1)
                        {

                        }

                    }

                }
            }
        }
        protected void ASPxGridViewTravel_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {

            if (ASPxPageControlMain.TabPages.FindByName("TabTravel").ClientVisible == true)
            {
                if (e.Parameters == "search")
                {
                    var sw = Stopwatch.StartNew();
                    ASPxGridViewTravel.DataSource = null;
                    ASPxGridViewTravel.DataBind();
                    ASPxGridViewTravel.JSProperties["cpError"] = null;
                    var result = new List<TravelSearchResponse>();

                    try
                    {
                        if (ConnTravel.State != ConnectionState.Open)
                        {
                            ConnTravel.Open();
                        }

                        using (var cmd = ConnTravel.CreateCommand())
                        {
                            cmd.CommandText = "SELECT * FROM TRAVEL_MSTR WHERE CATSEARCH(CQ_SEARCH, '" + txtSearchBox.Text + "' , null) > 0 ORDER BY TRAVEL_DATE DESC";
                            using (var dr = cmd.ExecuteReader())
                            {
                                cmd.FetchSize = cmd.RowSize * 1000;
                                if (cmd.RowSize > 10000)
                                {
                                    cmd.FetchSize = cmd.RowSize * 10000;
                                }
                                while (dr.Read())
                                {
                                    var data = new TravelSearchResponse()
                                    {
                                        TRAVEL_ID = dr["TRAVEL_ID"],
                                        LASTNAME = dr["LASTNAME"],
                                        GIVENNAME = dr["GIVENNAME"],
                                        BDATE = dr["BDATE"],
                                        MIDDLENAME = dr["MIDDLENAME"],
                                        GENDER = dr["GENDER"],
                                        CTRY_CITZ = dr["CTRY_CITZ"],
                                        TRAVEL_TYPE = dr["TRAVEL_TYPE"],
                                        TRAVEL_DATE = dr["TRAVEL_DATE"],
                                        TRAVEL_PORT = dr["TRAVEL_PORT"],
                                        FLIGHT_NO = dr["FLIGHT_NO"],
                                        ORIGIN = dr["ORIGIN"],
                                        DESTINATION = dr["DESTINATION"],
                                        TRAVEL_DOC_NUM = dr["TRAVEL_DOC_NUM"],
                                        FULLNAME = dr["FULLNAME"],
                                        ADMIT_STATUS = dr["ADMIT_STATUS"],
                                        DataSource = "TRAVEL_MSTR",
                                    };
                                    result.Add(data);
                                }
                            }

                        }

                        //Travel DOT
                        using (var cmd = ConnTravel.CreateCommand())
                        {
                            cmd.CommandText = " SELECT PORT AS TRAVEL_PORT, SURNAME AS LASTNAME, FIRSTNAME AS GIVENNAME, MIDDLENAME, CITZ AS CTRY_CITZ, BIRTHDATE AS BDATE, TRAVEL_DATE, FLIGHT_NO, IMMIG_STAT AS ADMIT_STATUS, AUTHO_STAY AS PERIOD_OF_STAY, SEX AS GENDER, PASSPORT AS TRAVEL_DOC_NUM, EXPRY_DATE, TRAVEL_TYPE, TRAVEL_ID FROM BI_TRAVEL.TRAVEL_DOT WHERE CATSEARCH(CQ_SEARCH, '" + txtSearchBox.Text  + "', NULL) > 0 ORDER BY TRAVEL_DATE DESC";

                            using (var dr = cmd.ExecuteReader())
                            {
                                cmd.FetchSize = cmd.RowSize * 1000;

                                if (cmd.RowSize > 10000)
                                {
                                    cmd.FetchSize = cmd.RowSize * 10000;
                                }
                                while (dr.Read())
                                {
                                    var data = new TravelSearchResponse()
                                    {
                                        TRAVEL_ID = dr["TRAVEL_ID"],
                                        LASTNAME = dr["LASTNAME"],
                                        GIVENNAME = dr["GIVENNAME"],
                                        BDATE = dr["BDATE"],
                                        MIDDLENAME = dr["MIDDLENAME"],
                                        GENDER = dr["GENDER"],
                                        CTRY_CITZ = dr["CTRY_CITZ"],
                                        TRAVEL_TYPE = dr["TRAVEL_TYPE"],
                                        TRAVEL_DATE = dr["TRAVEL_DATE"],
                                        TRAVEL_PORT = dr["TRAVEL_PORT"],
                                        FLIGHT_NO = dr["FLIGHT_NO"],
                                        TRAVEL_DOC_NUM = dr["TRAVEL_DOC_NUM"],
                                        ADMIT_STATUS = dr["ADMIT_STATUS"],
                                        DataSource = "TRAVEL_DOT",
                                    };
                                    result.Add(data);
                                }
                            }
                        }

                        //////////////////////////////////////////////    ETRAVEL_MSTR
                        using (var cmd = ConnTravel.CreateCommand())
                        {
                            cmd.CommandText = " SELECT * FROM BI_TRAVEL.ETRAVEL_MSTR WHERE CATSEARCH(CQ_SEARCH, '" + txtSearchBox.Text + "', NULL) > 0 ORDER BY TRAVEL_DATE DESC";

                            using (var dr = cmd.ExecuteReader())
                            {
                                cmd.FetchSize = cmd.RowSize * 1000;

                                if (cmd.RowSize > 10000)
                                {
                                    cmd.FetchSize = cmd.RowSize * 10000;
                                }
                                while (dr.Read())
                                {
                                    var data = new TravelSearchResponse()
                                    {
                                        TRAVEL_ID = dr["TRAVEL_ID"],
                                        LASTNAME = dr["LASTNAME"],
                                        GIVENNAME = dr["GIVENNAME"],
                                        BDATE = dr["BDATE"],
                                        MIDDLENAME = dr["MIDDLENAME"],
                                        GENDER = dr["GENDER"],
                                        CTRY_CITZ = dr["CTRY_CITZ"],
                                        TRAVEL_TYPE = dr["TRAVEL_TYPE"],
                                        TRAVEL_DATE = dr["TRAVEL_DATE"],
                                        TRAVEL_PORT = dr["TRAVEL_PORT"],
                                        FLIGHT_NO = dr["FLIGHT_NO"],
                                        ORIGIN = dr["ORIGIN"],
                                        DESTINATION = dr["DESTINATION"],
                                        TRAVEL_DOC_NUM = dr["TRAVEL_DOC_NUM"],
                                        FULLNAME = dr["FULLNAME"],
                                        ADMIT_STATUS = dr["ADMIT_STATUS"],
                                        DataSource = "ETRAVEL_MSTR",
                                    };
                                    result.Add(data);
                                }
                            }
                        }


                        ////////////////////////////////////////////////
                        //Travel Without TravelId
                        using (var cmd = ConnTravel.CreateCommand())
                        {
                            cmd.CommandText = " SELECT PORT AS TRAVEL_PORT, SURNAME as LASTNAME, FIRSTNAME AS GIVENNAME, MIDDLENAME, CITZ AS CTRY_CITZ, BIRTHDATE AS BDATE, TRAVEL_TYPE, TRAVEL_DATE, TRAVEL_TIME, FLIGHT_NO, IMMIG_STAT AS ADMIT_STATUS, AUTHO_STAY AS PERIOD_OF_STAY, SEX AS GENDER, PASSPORT AS TRAVEL_DOC_NUM, EXPRY_DATE, TRAVEL_ID FROM BI_TRAVEL.TRAVEL_NO_TRAVEL_ID WHERE CATSEARCH(CQ_SEARCH, '" + txtSearchBox.Text + "', NULL) > 0 ORDER BY TRAVEL_DATE DESC";

                            using (var dr = cmd.ExecuteReader())
                            {

                                cmd.FetchSize = cmd.RowSize * 1000;

                                if (cmd.RowSize > 10000)
                                {
                                    cmd.FetchSize = cmd.RowSize * 10000;
                                }

                                while (dr.Read())
                                {
                                    var data = new TravelSearchResponse()
                                    {
                                        TRAVEL_ID = dr["TRAVEL_ID"],
                                        LASTNAME = dr["LASTNAME"],
                                        GIVENNAME = dr["GIVENNAME"],
                                        BDATE = dr["BDATE"],
                                        MIDDLENAME = dr["MIDDLENAME"],
                                        GENDER = dr["GENDER"],
                                        CTRY_CITZ = dr["CTRY_CITZ"],
                                        TRAVEL_TYPE = dr["TRAVEL_TYPE"],
                                        TRAVEL_DATE = dr["TRAVEL_DATE"],
                                        TRAVEL_PORT = dr["TRAVEL_PORT"],
                                        FLIGHT_NO = dr["FLIGHT_NO"],
                                        TRAVEL_DOC_NUM = dr["TRAVEL_DOC_NUM"],
                                        ADMIT_STATUS = dr["ADMIT_STATUS"],
                                        DataSource = "TRAVEL_NO_TRAVEL_ID",
                                    };
                                    result.Add(data);
                                }
                            }


                        }
                        ASPxGridViewTravel.JSProperties["cpRecordCount"] = result.Count;
                        ASPxGridViewTravel.DataSource = result;
                        ASPxGridViewTravel.PageIndex = 0;


                        ASPxGridViewTravel.DataBind();
                        Session["DS_TRAVEL"] = result;
                        CreateLogs("TRAVEL", new { Request = txtSearchBox.Text, Response = result.Count }, "OK", sw.ElapsedMilliseconds, "CQSS_TRAVEL_LOGS", result.Select(s => s.TRAVEL_ID.ToString()));


                    }
                    catch (Exception ex)
                    {
                        ASPxGridViewTravel.JSProperties["cpError"] = ex.Message;
                        try
                        {
                           CreateLogs("TRAVEL", new { Request = txtSearchBox.Text, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_TRAVEL_LOGS");
                        }
                        catch (Exception ex1)
                        {

                        }

                    }
                }
            }

        }
        protected void ASPxGridViewDero_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            if (ASPxPageControlMain.TabPages.FindByName("TabDero").ClientVisible == true)
            {
                if (e.Parameters == "search")
                {

                    var sw = Stopwatch.StartNew();

                    ASPxGridViewDero.DataSource = null;
                    ASPxGridViewDero.DataBind();
                    ASPxGridViewDero.JSProperties["cpError"] = null;
                    try
                    {
                        string sql = " SELECT {0} AS SCORE, CTRL_NO, DERO_TYPE, SURNAME, FIRSTNAME, MIDDLENAME, BYEAR, BMONTH, BDAY, BIRTHDATE, BIRTHPLACE, SEX, CIVIL_STAT, CITIZENSHIP, PROVINCE, CITY_MUN, SVILLAGE, STREET, STREET_NO, ZIP_NO, ADDRESS, PASSPORT_NO, PASSPORT_ISS_AT, PASSPORT_EXPIRY, AGENCY_CODE, BRANCH_CODE, PROVINCE_CODE, CITY_MUN_CODE, DOC_DATE, CASE_NO, CASE_DESC, CASE_AUTH, ORD_REF_NO, ORD_DATE, ORD_BY, DERO_STATUS, START_DATE, END_DATE, DAT_ENT, TIM_ENT, USERID, FULLNAME, REC_VALID, DAYS_VALID, TD_TYPE, TD_DATE, ADDR1, ADDR2, TIMESTAMP1, TERMINAL1, USERID1, FULLNAME1, AKA, PERSONAL_ID FROM DERO_FILE_ELASTIC";

                        var paramss = txtSearchBox.Text.Replace("-", " ").Split(' ').Where(s => !string.IsNullOrEmpty(s)).ToList();
                        var listScore = new List<string>();
                        var where = new List<string>();
                        for (int i = 0; i < paramss.Count; i++)
                        {
                            listScore.Add("SCORE(" + (i + 1) + ")");
                            where.Add(string.Format("CONTAINS(CQ_SEARCH, 'fuzzy({0}, 50, 5000, weight)', {1}) > 0", paramss[i], (i + 1)));
                        }
                        sql = string.Format(sql, string.Join("+", listScore)) + " WHERE " + string.Join(" AND ", where) + " ORDER BY SCORE DESC";
                        var result = ConnDero.Query<DeroSearchResponse>(sql).ToList();
                        var searchText = txtSearchBox.Text.Split(' ').Where(w => !string.IsNullOrEmpty(w));
                        foreach (var t in searchText)
                        {
                            result.Where(w => w.FIRSTNAME.ToUpper().Contains(t)).ToList().ForEach(f => f.SCORE += 50);
                            result.Where(w => w.SURNAME.ToUpper().Contains(t.ToUpper())).ToList().ForEach(f => f.SCORE += 50); ;
                            result.Where(w => w.PASSPORT_NO.ToUpper().Contains(t)).ToList().ForEach(f => f.SCORE += 100);
                        }
                        ASPxGridViewDero.JSProperties["cpRecordCount"] = result.Count;
                        ASPxGridViewDero.DataSource = result.OrderByDescending(o => o.SCORE);
                        ASPxGridViewDero.DataBind();
                        ASPxGridViewDero.PageIndex = 0;
                        Session["DS_DERO"] = ASPxGridViewDero.DataSource;
                        CreateLogs("DERO", new { Request = txtSearchBox.Text, Response = result.Count }, "OK", sw.ElapsedMilliseconds, "CQSS_DERO_LOGS", result.Select(s => s.CTRL_NO));
                    }
                    catch (Exception ex)
                    {
                        ASPxGridViewDero.JSProperties["cpError"] = ex.Message;
                        try
                        {
                            CreateLogs("DERO", new { Request = txtSearchBox.Text, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_DERO_LOGS");
                        }
                        catch (Exception ex1)
                        {

                        }
                    }

                }
            }
        }
        protected void cbTravelCert_Callback(object source, CallbackEventArgs e)
        {
            List<object> travelIDprint = ASPxGridViewTravel.GetSelectedFieldValues("TRAVEL_ID");
            string fieldID = "";
            for (var ctr = 0; ctr <= travelIDprint.Count - 1; ctr++)
                fieldID = fieldID + travelIDprint[ctr].ToString() + "','";
            // e.Result = string.Format("TravelCertificate.aspx?TRAVEL_ID={0}", fieldID);
            fieldID = fieldID.Remove(fieldID.Length - 3);
            Session["travel_value"] = fieldID;


            ///// insert purpose logts
            
            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO CQSS_PRINT_DETAILS (PRINT_PURPOSE, REMARKS, PRINT_COUNT, DATE_PRINT, USER_ID, USER_FULLNAME, DATABASE_TYPE ) VALUES (:PRINT_PURPOSE, :REMARKS, :PRINT_COUNT, :DATE_PRINT, :USER_ID, :USER_FULLNAME, :DATABASE_TYPE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":PRINT_PURPOSE", OracleDbType.Varchar2).Value = travel_txtpurposes.Text;
                    cmd.Parameters.Add(":REMARKS", OracleDbType.Varchar2).Value = travel_txtreason.Text;
                    cmd.Parameters.Add(":PRINT_COUNT", OracleDbType.Varchar2).Value = ASPxGridViewTravel.GetSelectedFieldValues("TRAVEL_ID").Count;
                    cmd.Parameters.Add(":DATE_PRINT", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":DATABASE_TYPE", OracleDbType.Varchar2).Value = "TRAVEL";

                    cmd.ExecuteNonQuery();
                }
            }

            Session["travel_purpose_value"] = travel_txtpurposes.Text;
            Session["travel_remarks"] = travel_txtreason.Text;
        }
        protected void cbDeroCert_Callback(object source, CallbackEventArgs e)
        {
            List<object> deroIDprint = ASPxGridViewDero.GetSelectedFieldValues("CTRL_NO");
            string fieldctrlno = "";
            for (var ctr = 0; ctr <= deroIDprint.Count - 1; ctr++)
                fieldctrlno = fieldctrlno + deroIDprint[ctr].ToString() + "','";
            // e.Result = string.Format("TravelCertificate.aspx?TRAVEL_ID={0}", fieldID);
            fieldctrlno = fieldctrlno.Remove(fieldctrlno.Length - 3);
            Session["dero_value"] = fieldctrlno;


            using (OracleConnection con = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString))
            {
                string sql = string.Format("INSERT INTO CQSS_PRINT_DETAILS (PRINT_PURPOSE, REMARKS, PRINT_COUNT, DATE_PRINT, USER_ID, USER_FULLNAME, DATABASE_TYPE) VALUES (:PRINT_PURPOSE, :REMARKS, :PRINT_COUNT, :DATE_PRINT, :USER_ID, :USER_FULLNAME, :DATABASE_TYPE)");

                con.Open();
                using (OracleCommand cmd = new OracleCommand(sql, con))
                {
                    cmd.Parameters.Add(":PRINT_PURPOSE", OracleDbType.Varchar2).Value = cb_txtpurpose_dero.Text;
                    cmd.Parameters.Add(":REMARKS", OracleDbType.Varchar2).Value = txt_reason_dero.Text;
                    cmd.Parameters.Add(":PRINT_COUNT", OracleDbType.Varchar2).Value = ASPxGridViewDero.GetSelectedFieldValues("CTRL_NO").Count;
                    cmd.Parameters.Add(":DATE_PRINT", OracleDbType.Date).Value = DateTime.Now;
                    cmd.Parameters.Add(":USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                    cmd.Parameters.Add(":USER_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];
                    cmd.Parameters.Add(":DATABASE_TYPE", OracleDbType.Varchar2).Value = "DERO";
                    cmd.ExecuteNonQuery();
                }
            }

            Session["dero_purpose_value"] = cb_txtpurpose_dero.Text;
            Session["dero_remarks"] = txt_reason_dero.Text;



        }
        protected string dbNullCheck(string x)
        {
            if (x == "")
            {
                return "-";
            }
            else
            {
                return x;
            }
        }
        void CreateLogs(string dbName, object details, string status, long elapsed, string tableName, IEnumerable<string> rowIds = null)
        {
            //
            //
           // return;

            var userId = Session["USER_ID"].ToString();
            var processId = Guid.NewGuid().ToString();
            var d = JsonConvert.SerializeObject(details);
            using (OracleConnection connLogs = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_APPLIC_OracleDataAccessClient"].ConnectionString))
            {
                connLogs.Open();

                using (var trans = connLogs.BeginTransaction())
                {
                    var cmd1 = connLogs.CreateCommand();
                    cmd1.Transaction = trans;

                    cmd1.CommandText = "INSERT INTO CQSS_LOGS (ID, USER_ID, API_NAME, STATUS, DETAILS, ELAPSED) VALUES (:ProcessId, :UserId, :ApiName, :Status, :Details, :Elapsed) ";

                    cmd1.Parameters.Add("ProcessId", processId);
                    cmd1.Parameters.Add("UserId", userId);
                    cmd1.Parameters.Add("ApiName", dbName);
                    cmd1.Parameters.Add("Status", status);
                    cmd1.Parameters.Add("Details", d);
                    cmd1.Parameters.Add("Elapsed", elapsed);

                    cmd1.ExecuteNonQuery();

                    if (rowIds != null)
                    {
                        var procIdsParam = new OracleParameter();
                        var rowIdsParam = new OracleParameter();

                        var ids = new string[rowIds.Count()];

                        for (int i = 0; i < ids.Length; i++)
                        {
                            ids[i] = processId;
                        }

                        procIdsParam.Value = ids;
                        rowIdsParam.Value = rowIds.ToArray();

                        var cmd2 = connLogs.CreateCommand();
                        cmd2.Transaction = trans;
                        cmd2.CommandText = "INSERT INTO " + tableName + " (CQSS_LOGS_ID, TABLE_ROW_ID) VALUES (:1, :2)";
                        cmd2.ArrayBindCount = ids.Length;
                        cmd2.Parameters.Add(procIdsParam);
                        cmd2.Parameters.Add(rowIdsParam);

                        cmd2.ExecuteNonQuery();
                    }
                    trans.Commit();
                }

            }
        }
        protected void ASPxGridViewTravel_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    expo_travel.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    expo_travel.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    expo_travel.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }
        protected void cbpanel_purpose_dero_Callback(object sender, CallbackEventArgsBase e)
        {
          
        }
        protected void cbpanel_purpose_travel_Callback(object sender, CallbackEventArgsBase e)
        {

        }
        protected void ASPxGridView_Vims_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
        }
        protected void ASPxGridView_Vims_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e)
        {

            //////////////////    for vims callback////////////////////////////////////////////////////////////
            ///
            if (ASPxPageControlMain.TabPages.FindByName("TabVims").ClientVisible == true)
            {
                if (e.Parameters == "search")
                {
                    var sw = Stopwatch.StartNew();
                    ASPxGridView_Vims.DataSource = null;
                    ASPxGridView_Vims.DataBind();
                    ASPxGridView_Vims.JSProperties["cpError"] = null;
                    var results = new List<VimsSearchResponse>();

                    try
                    {
                        if (ConnVims.State != ConnectionState.Open)
                        {
                            ConnVims.Open();
                        }

                        using (var cmd = ConnVims.CreateCommand())
                        {
                            cmd.CommandText = "SELECT * FROM CONSO_OR_MSTR WHERE CATSEARCH(CQ_SEARCH, '" + txtSearchBox.Text + "' , null) > 0 ORDER BY ORDATE DESC";
                            using (var dr = cmd.ExecuteReader())
                            {
                                cmd.FetchSize = cmd.RowSize * 1000;
                                if (cmd.RowSize > 10000)
                                {
                                    cmd.FetchSize = cmd.RowSize * 10000;
                                }
                                while (dr.Read())
                                {
                                    var data = new VimsSearchResponse()
                                    {
                                        APPLIC_ID = dr["APPLIC_ID"],
                                        PROFILE_ID = dr["PROFILE_ID"],
                                        LASTNAME = dr["LASTNAME"],
                                        FIRSTNAME = dr["FIRSTNAME"],
                                        MIDDLENAME = dr["MIDDLENAME"],
                                        BDATE = dr["BDATE"],
                                        GENDER = dr["GENDER"],
                                        CTRY_CITZ = dr["CTRY_CITZ"],
                                        APPLIC_DESC = dr["APPLIC_DESC"],
                                        ORDATE = dr["ORDATE"],
                                    };
                                    results.Add(data);
                                }
                            }
                        }
                        ASPxGridView_Vims.JSProperties["cpRecordCount"] = results.Count;
                        ASPxGridView_Vims.DataSource = results;
                        ASPxGridView_Vims.PageIndex = 0;

                        ASPxGridView_Vims.DataBind();
                        Session["DS_vims"] = results;
                        CreateLogs("VIMS", new { Request = txtSearchBox.Text, Response = results.Count }, "OK", sw.ElapsedMilliseconds, "CQSS_VIMS_LOGS", results.Select(s => s.APPLIC_ID.ToString()));
                    }
                    catch (Exception ex)
                    {
                        ASPxGridView_Vims.JSProperties["cpError"] = ex.Message;
                        try
                        {
                           CreateLogs("VIMS", new { Request = txtSearchBox.Text, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_VIMS_LOGS");
                       }
                       catch (Exception ex1)
                        {

                        }

                    }

                }
            }


        }
        protected void print_vims_Callback(object source, CallbackEventArgs e)
        {
            Session["applic_id"] = ASPxGridView_Vims.GetRowValues(ASPxGridView_Vims.FocusedRowIndex, "APPLIC_ID").ToString();

        }
        protected void ASPxGridView_Annual_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
        }
        protected void ASPxGridView_Annual_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e)
        {
            
            if (ASPxPageControlMain.TabPages.FindByName("TabAnnual").ClientVisible == true)
            {
                if (e.Parameters == "search")
                {
                    var sw = Stopwatch.StartNew();
                    ASPxGridView_Annual.DataSource = null;
                    ASPxGridView_Annual.DataBind();
                    ASPxGridView_Annual.JSProperties["cpError"] = null;
                    var results = new List<AnnualSearchResponse>();

                    try
                    {
                        if (ConnAnnual.State != ConnectionState.Open)
                        {
                            ConnAnnual.Open();
                        }

                        using (var cmd = ConnAnnual.CreateCommand())
                        {
                            cmd.CommandText = $"SELECT A.ID, A.ICARD_NO, B.VISA_TYPE, B.LAST_NAME, B.FIRST_NAME, B.MIDDLE_NAME, B.DOB, B.GENDER, B.COUNTRY_CITIZENSHIP FROM APPS A INNER JOIN ARIS_PROFILE B ON A.PROFILE_ID = B.REG_ID WHERE ('{txtSearchBox.Text.ToUpper()}') IN (B.LAST_NAME, B.FIRST_NAME, B.MIDDLE_NAME, B.LAST_NAME || ' ' || B.FIRST_NAME,B.FIRST_NAME || ' ' || B.LAST_NAME, B.LAST_NAME || ' ' || B.FIRST_NAME || ' ' || B.MIDDLE_NAME, B.LAST_NAME || ' ' || B.MIDDLE_NAME || ' ' || B.FIRST_NAME, B.FIRST_NAME || ' ' || B.MIDDLE_NAME || ' ' || B.LAST_NAME,B.FIRST_NAME || ' ' || B.LAST_NAME || ' ' || B.MIDDLE_NAME, A.ICARD_NO)";
                            using (var dr = cmd.ExecuteReader())
                            {
                                cmd.FetchSize = cmd.RowSize * 1000;
                                if (cmd.RowSize > 10000)
                                {
                                    cmd.FetchSize = cmd.RowSize * 10000;
                                }
                                while (dr.Read())
                                {
                                    var data = new AnnualSearchResponse()
                                    {
                                        ID = dr["ID"],
                                        ICARD_NO = dr["ICARD_NO"],
                                        VISA_TYPE = dr["VISA_TYPE"],
                                        LAST_NAME = dr["LAST_NAME"],
                                        FIRST_NAME = dr["FIRST_NAME"],
                                        MIDDLE_NAME = dr["MIDDLE_NAME"],
                                        DOB = dr["DOB"],
                                        GENDER = dr["GENDER"],
                                        COUNTRY_CITIZENSHIP = dr["COUNTRY_CITIZENSHIP"],
                                        //ORDATE = dr["ORDATE"],
                                    };
                                    results.Add(data);
                                }
                            }
                        }
                        ASPxGridView_Annual.JSProperties["cpRecordCount"] = results.Count;
                        ASPxGridView_Annual.DataSource = results;
                        ASPxGridView_Annual.PageIndex = 0;

                        ASPxGridView_Annual.DataBind();
                        Session["DS_annual"] = results;
                        CreateLogs("ANNUAL", new { Request = txtSearchBox.Text, Response = results.Count }, "OK", sw.ElapsedMilliseconds, "CQSS_ANNUAL_LOGS", results.Select(s => s.ID.ToString()));
                    }
                    catch (Exception ex)
                    {
                        ASPxGridView_Annual.JSProperties["cpError"] = ex.Message;
                        try
                        {
                            CreateLogs("ANNUAL", new { Request = txtSearchBox.Text, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_ANNUAL_LOGS");
                        }
                        catch (Exception ex1)
                        {

                        }

                    }

                }
            }


        }
        protected void ASPxGridView_Drvs_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e)
        {

            if (ASPxPageControlMain.TabPages.FindByName("TabDrvs").ClientVisible == true)
            {
                if (e.Parameters == "search")
                {
                    var sw = Stopwatch.StartNew();
                    ASPxGridView_Drvs.DataSource = null;
                    ASPxGridView_Drvs.DataBind();
                    ASPxGridView_Drvs.JSProperties["cpError"] = null;
                    var results = new List<DrvsSearchResponse>();
                    try
                    {
                        if (ConnDrvs.State != ConnectionState.Open)
                        {
                            ConnDrvs.Open();
                        }

                        using (var cmd = ConnDrvs.CreateCommand())
                        {
                            cmd.CommandText = "SELECT * FROM IMAGE_INDICES WHERE CATSEARCH(CQ_SEARCH, '" + txtSearchBox.Text.ToUpper() + "' , null) > 0 ";
                            using (var dr = cmd.ExecuteReader())
                            {
                                cmd.FetchSize = cmd.RowSize * 1000;
                                if (cmd.RowSize > 10000)
                                {
                                    cmd.FetchSize = cmd.RowSize * 10000;
                                }
                                while (dr.Read())
                                {
                                    var data = new DrvsSearchResponse()
                                    {
                                        SUBJECT_PROFILE = dr["SUBJECT_PROFILE"],
                                        FOLDER_NUMBER = dr["FOLDER_NUMBER"],
                                        RECORD_TYPE = dr["RECORD_TYPE"],
                                        RECORD_SUB_TYPE = dr["RECORD_SUB_TYPE"],
                                        REFERENCE_NUMBER = dr["REFERENCE_NUMBER"],
                                        NUMBER_OF_PAGES = dr["NUMBER_OF_PAGES"],
                                        DOCUMENT_PATH = dr["DOCUMENT_PATH"],
                                        
                                    };
                                    results.Add(data);
                                }
                            }
                        }
                        ASPxGridView_Drvs.JSProperties["cpRecordCount"] = results.Count;
                        ASPxGridView_Drvs.DataSource = results;
                        ASPxGridView_Drvs.PageIndex = 0;

                        ASPxGridView_Drvs.DataBind();

                        Session["DS_drvs"] = results;
                      //  CreateLogs("ANNUAL", new { Request = txtSearchBox.Text, Response = results.Count }, "OK", sw.ElapsedMilliseconds, "CQSS_ANNUAL_LOGS", results.Select(s => s.ID.ToString()));
                    }
                    catch (Exception ex)
                    {
                        ASPxGridView_Drvs.JSProperties["cpError"] = ex.Message;
                       // try
                      //  {
                       //     CreateLogs("ANNUAL", new { Request = txtSearchBox.Text, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_ANNUAL_LOGS");
                     //   }
                     //   catch (Exception ex1)
                     //   {

                      //  }

                    }

                }
            }





        }

        protected void ASPxGridViewInterpol_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e)
        {
            if (e.Parameters == "search")
            {
                var sw = Stopwatch.StartNew();

                var bdayInterpol = dateInterpolDob.Date.ToString("dd/MM/yyyy");

                try
                {
                    string NominalUsername = "ncb.manilafn.ph";
                    string NominalPassword = "xssf2257jkjd";

                    string SltdUsername = "ncb.manilafs.ph";
                    string SltdPassword = "mmess593pwb";

                    string InterpolUser = "BI-MISD-RDU";

                    var service = new Interpol.NominalService(InterpolUser, NominalUsername, NominalPassword);

                    var result = service.Search(txtInterpolName.Text, txtInterpolForename.Text, "", "", "", "", "", 20);

                    var ds = result.datas.search.origin[0].nominal;

                    ASPxGridViewInterpol.DataSource = ds;

                    ASPxGridViewInterpol.JSProperties["cpRecordCount"] = ds.Count();
                    ASPxGridViewInterpol.DataSource = ds;
                    ASPxGridViewInterpol.DataBind();
                    ASPxGridViewInterpol.PageIndex = 0;

                    Session["DS_INTERPOL"] = ds;

                    // CreateLogs("INTERPOL_NOMINAL", new { Request = new { Name = txtInterpolName.Text, Forename = txtInterpolForename.Text, Dob = bdayInterpol }, Response = result.Count() }, "OK", sw.ElapsedMilliseconds, "CQSS_INTERPOL_NOM_LOGS", result.Select(s => s.ItemId.ToString()));
                }
                catch (Exception ex)
                {
                    ASPxGridViewInterpol.JSProperties["cpError"] = ex.Message;
                    try
                    {
                        // CreateLogs("INTERPOL_NOMINAL", new { Request = new { Name = txtInterpolName.Text, Forename = txtInterpolForename.Text, Dob = bdayInterpol }, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_INTERPOL_NOM_LOGS");
                    }
                    catch (Exception ex1)
                    {

                    }
                }

            }
        }

        protected void ASPxGridViewInterpolSltdTdawn_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e)
        {
            if (e.Parameters == "search")
            {
                var sw = Stopwatch.StartNew();

                try
                {

                    string NominalUsername = "ncb.manilafn.ph";
                    string NominalPassword = "xssf2257jkjd";

                    string SltdUsername = "ncb.manilafs.ph";
                    string SltdPassword = "mmess593pwb";

                    string InterpolUser = "BI-MISD-RDU";

                    var service = new Interpol.TDAWNSLTDService(InterpolUser, SltdUsername, SltdPassword);

                    var result = service.Search(txtInterpolPassportNumber.Text, txtInterpolCountryOfRegistration.Text, txtTypeOfDocument.Text);

                    var ds = result.datas.search.origin[0].document;



                    ASPxGridViewInterpolSltdTdawn.DataSource = ds;

                    ASPxGridViewInterpolSltdTdawn.JSProperties["cpRecordCount"] = ds.Count();
                    ASPxGridViewInterpolSltdTdawn.DataSource = ds;
                    ASPxGridViewInterpolSltdTdawn.DataBind();
                    ASPxGridViewInterpolSltdTdawn.PageIndex = 0;

                    Session["DS_INTERPOL_SLTDTDAWN"] = ds;


                    //   CreateLogs("INTERPOL_SLTD_TDAWN", new { Request = new { PassportNumber = txtInterpolPassportNumber.Text, CountryRegistration = txtInterpolCountryOfRegistration.Text, DocType = txtTypeOfDocument.Text  }, Response = result.Count() }, "OK", sw.ElapsedMilliseconds, "CQSS_INTERPOL_SLTDTDAWN_LOGS", result.Select(s => s.ItemId.ToString()));
                }
                catch (Exception ex)
                {
                    ASPxGridViewInterpol.JSProperties["cpError"] = ex.Message;
                    try
                    {
                        //CreateLogs("INTERPOL_SLTD_TDAWN", new { Request = new { PassportNumber = txtInterpolPassportNumber.Text, CountryRegistration = txtInterpolCountryOfRegistration.Text, DocType = txtTypeOfDocument.Text }, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_INTERPOL_SLTDTDAWN_LOGS");
                    }
                    catch (Exception ex1)
                    {

                    }
                }

            }
        }

        protected void detailGridNominalDetails_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var grid = (sender as ASPxGridView);
            var key = grid.GetMasterRowKeyValue();

            string NominalUsername = "ncb.manilafn.ph";
            string NominalPassword = "xssf2257jkjd";

            string SltdUsername = "ncb.manilafs.ph";
            string SltdPassword = "mmess593pwb";

            string InterpolUser = "BI-MISD-RDU";

            var service = new Interpol.NominalService(InterpolUser, NominalUsername, NominalPassword);
            var result = service.GetDetail(key.ToString());


            if (grid.ID.Contains("Nationalities"))
            {
                grid.DataSource = result.datas.origin.nominal.nationalities;
            }
            else if (grid.ID.Contains("AddInfo"))
            {
                grid.DataSource = result.datas.origin.nominal.add_info;
            }
            else if (grid.ID.Contains("Caution"))
            {
                grid.DataSource = result.datas.origin.nominal.caution;
            }
            else if (grid.ID.Contains("Document"))
            {
                grid.DataSource = result.datas.origin.nominal.document;
            }
            else if (grid.ID.Contains(""))
            {
                grid.DataSource = result.datas.origin.nominal.@event;
            }
            else if (grid.ID.Contains(""))
            {

            }
            else if (grid.ID.Contains(""))
            {

            }
        }

    }
}
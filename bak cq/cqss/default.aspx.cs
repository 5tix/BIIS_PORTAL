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
				
				 if (list.Find(f => f.GroupId == "55CF42308AB941C38C214A528A0A1C88") != null)
                {
                    ASPxPageControlMain.TabPages.FindByName("TabArps").ClientVisible = true;
                    ASPxPageControlMain.TabPages.FindByName("TabDero").ClientVisible = true;
                    ASPxPageControlMain.TabPages.FindByName("TabTravel").ClientVisible = true;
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

                        var paramss = txtSearchBox.Text.Split(' ').Where(s => !string.IsNullOrEmpty(s)).ToList();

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
            return;

            var userId = Session["USER_ID"] == null ? "test" : Session["USER_ID"].ToString();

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
    }


}
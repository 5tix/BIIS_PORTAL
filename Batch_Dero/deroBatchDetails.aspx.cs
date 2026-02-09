
using Dapper;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.deropakshet
{
    public partial class deroBatchDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string qsLastname = Request.QueryString["ln"];
            string qsFistname = Request.QueryString["fn"];
            string qsPassportNo = Request.QueryString["pn"];
            string count = Request.QueryString["c"];
            string values = Request.QueryString["val"];
            string flight = Request.QueryString["flt"];
            string depDate = Request.QueryString["dd"];

            if (!IsPostBack)
            {
                var c = Convert.ToInt32(count);

                if (c >= 1000)
                {
                    cboScoreLimit.SelectedIndex = 4;
                }
            }



            gvMain.SettingsExport.FileName = "DeroResult-" + qsLastname + qsFistname;

            //h3Label.InnerText = $"{flight} {depDate} {qsLastname} {qsFistname} {qsPassportNo}";
            //new
            lblFullName.Text = $"{qsFistname} {qsLastname}";
            lblPassportNo.Text = "Passport Number: " + $"{qsPassportNo}";
            lblFlightNo.Text = "Flight Number: " + $"{flight}";
            lblDepDate.Text = "Departure Date: " + $"{depDate}";

            var sql = $"select /*+ FIRST_ROWS */ CTRL_NO, DERO_TYPE, DERO_STATUS, SURNAME, FIRSTNAME, MIDDLENAME, BIRTHDATE, PASSPORT_NO, ORD_REF_NO, SCORE(1) from DERO_FILE_ELASTIC where PASSPORT_NO = '{qsPassportNo}' OR contains(FULLNAME, 'ndata( FULLNAME, {qsLastname} {qsFistname}) ', 1) >= {cboScoreLimit.Value} ORDER BY SCORE(1) DESC";

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_DERO_BATCH"].ConnectionString))
            {
                dbConnect.Open();
                var apps = dbConnect.Query<deroBatchDetailList>(sql);
                dbConnect.Close();

                gvMain.DataSource = apps;
                gvMain.DataBind();

                CreateLogs("DERO", new { Request = qsFistname + " " + qsLastname + " " + qsPassportNo, Response = apps.Count() }, "OK", 1, "CQSS_DERO_LOGS", apps.Select(s => s.CTRL_NO));
            }

            void CreateLogs(string dbName, object details, string status, long elapsed, string tableName, IEnumerable<string> rowIds = null)
            {

                var userId = Session["USER_ID"];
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
        }

        protected void gvMain_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            if (e.Parameters == "saveTemp")
            {
                var selected = gvMain.GetSelectedFieldValues("ORD_REF_NO", "SURNAME", "FIRSTNAME", "MIDDLENAME", "BIRTHDATE", "DERO_TYPE");

                var userId = Session["USER_ID"] == null ? "" : Session["USER_ID"].ToString();

                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_APPLIC_OracleDataAccessClient"].ConnectionString))
                {
                    var sql = "INSERT INTO TEMP_BATCH_DERO (ID, FLIGHT_NO, SURNAME, FIRSTNAME, MIDDLENAME, PASSPORT_NO, DERO_REFERENCE, DERO_NAME, DERO_DOB, DEP_DATE, USER_ID, DATE_CREATED, DERO_TYPE) VALUES (:ID,:FLIGHT_NO, :SURNAME, :FIRSTNAME, :MIDDLENAME, :PASSPORT_NO, :DERO_REFERENCE, :DERO_NAME, :DERO_DOB, :DEP_DATE, :USER_ID, :DATE_CREATED, :DERO_TYPE)";

                    conn.Open();

                    using (var trans = conn.BeginTransaction())
                    {
                        foreach (var s in selected)
                        {
                            var o = s as object[];
                            string qsLastname = Request.QueryString["ln"];
                            string qsFistname = Request.QueryString["fn"];
                            string qsPassportNo = Request.QueryString["pn"];
                            string count = Request.QueryString["c"];
                            string values = Request.QueryString["val"];
                            string flight = Request.QueryString["flt"];
                            string depDate = Request.QueryString["dd"];


                            DateTime.TryParseExact(depDate, "yyyy MM dd", System.Globalization.CultureInfo.InvariantCulture, System.Globalization.DateTimeStyles.None, out DateTime saveDate);


                            var name = $"{o[1]} {o[2]} {o[3]}";

                            var toSave = new
                            {
                                ID = Guid.NewGuid().ToString("N").ToUpper(),
                                FLIGHT_NO = flight,
                                DERO_REFERENCE = o[0],
                                DERO_NAME = name,
                                DERO_DOB = o[4],
                                USER_ID = userId,
                                SURNAME = qsLastname,
                                FIRSTNAME = qsFistname,
                                MIDDLENAME = "",
                                PASSPORT_NO = qsPassportNo,
                                DEP_DATE = saveDate,
                                DATE_CREATED = DateTime.Now.Date,
                                DERO_TYPE = o[5]
                            };

                            conn.Execute(sql, toSave);

                        }


                        trans.Commit();

                        gvMain.JSProperties["cpSaveTempSuccess"] = "1";


                    }


                }
            }
        }
    }

    public class deroBatchDetailList
    {
        public string CTRL_NO { get; set; }
        public string DERO_TYPE { get; set; }
        public string DERO_STATUS { get; set; }
        public string SURNAME { get; set; }
        public string FIRSTNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public DateTime? BIRTHDATE { get; set; }
        public string PASSPORT_NO { get; set; }
        public string ORD_REF_NO { get; set; }
        public string SCORE { get; set; }

        public string STATUS_DISPLAY
        {
            get
            {
                if (DERO_STATUS == "1")
                {
                    return "ACTIVE";
                }
                else if (DERO_STATUS == "2")
                {
                    return "LIFTED";
                }
                else
                {
                    return DERO_STATUS;
                }
            }
        }
    }
}
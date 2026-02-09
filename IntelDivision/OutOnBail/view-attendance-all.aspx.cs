using Dapper;
using DevExpress.Export;
using DevExpress.XtraPrinting;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision.OutOnBail
{
    public partial class view_attendance_all : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {


                // GENERATE REPORTING HISTORY >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
                var connStr = ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString;

                var activeReportees = Modules.Module1.GetActiveReportee(connStr);

                foreach (var a in activeReportees)
                {
                    Modules.Module1.GenerateReporting(a, connStr, Session["USER_ID"]);
                }

                // <<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
            }

            IEnumerable<Location> dslocations;
            using (var connPortal = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                dslocations = connPortal.Query<Location>("SELECT LOCATION_CODE, LOCATION_NAME FROM LOCATION WHERE IS_REMOTE = '0'");
            }

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {

                var sql = "";



                sql = "SELECT DISTINCT INTEL_REPORTING.LOC_CODE, \"Profile\".\"ProfileId\" , \"Profile\".\"Surname\" , \"Profile\".\"GivenName\" , \"Profile\".\"MiddleName\" , \"Profile\".\"Alias\", REPORTING_HISTORY.REPORTING_SCHED, CASE WHEN REPORTING_DATE IS NOT NULL THEN 1 ELSE 0 END AS TOTAL FROM INTEL_REPORTING INNER JOIN REPORTING_HISTORY ON INTEL_REPORTING.ID = REPORTING_HISTORY.REPORT_ID INNER JOIN \"Profile\" ON INTEL_REPORTING.PROFILE_ID = \"Profile\".\"ProfileId\" WHERE INTEL_REPORTING.STATUS = 'ACTIVE'";


                var result = conn.Query<AttendanceAll>(sql);

                foreach (var r in result)
                {
                    r.SetLocationName(ref dslocations);
                }

                ASPxPivotGrid1.DataSource = result;
                ASPxPivotGrid1.DataBind();


                ASPxPivotGrid2.DataSource = result.Where(w => w.TOTAL == 0);
                ASPxPivotGrid2.DataBind();


            }
        }


        void BindPivot(string from, string to, string locCode, OracleConnection conn)
        {
            var p = new DynamicParameters();
            p.Add("DATEFROM", value: from);
            p.Add("DATETO", value: to);
            p.Add("STATUS", value: "ACTIVE");


            var sql = "";

            //if (locCode == "ALL")
            //{
            //    //sql = $"SELECT DISTINCT \"Profile\".\"ProfileId\" || ' - ' || \"Profile\".\"Surname\" || ', ' || \"Profile\".\"GivenName\" || ', ' || \"Profile\".\"MiddleName\" || ' ( ' || \"Profile\".\"Alias\" || ' )'  AS PROFILE , REPORTING_HISTORY.REPORTING_SCHED, CASE WHEN REPORTING_DATE IS NOT NULL THEN 1 ELSE 0 END AS TOTAL FROM INTEL_REPORTING INNER JOIN REPORTING_HISTORY ON INTEL_REPORTING.ID = REPORTING_HISTORY.REPORT_ID INNER JOIN \"Profile\" ON INTEL_REPORTING.PROFILE_ID = \"Profile\".\"ProfileId\" WHERE (INTEL_REPORTING.STATUS = :STATUS) AND (REPORTING_HISTORY.REPORTING_SCHED > TO_DATE(:DATEFROM, 'YYYYMMDD') AND REPORTING_HISTORY.REPORTING_SCHED < TO_DATE(:DATETO, 'YYYYMMDD'))";

            //}
            //else
            //{
            //    //sql = $"SELECT DISTINCT \"Profile\".\"ProfileId\" || ' - ' || \"Profile\".\"Surname\" || ', ' || \"Profile\".\"GivenName\" || ', ' || \"Profile\".\"MiddleName\" || ' ( ' || \"Profile\".\"Alias\" || ' )'  AS PROFILE , REPORTING_HISTORY.REPORTING_SCHED, CASE WHEN REPORTING_DATE IS NOT NULL THEN 1 ELSE 0 END AS TOTAL FROM INTEL_REPORTING INNER JOIN REPORTING_HISTORY ON INTEL_REPORTING.ID = REPORTING_HISTORY.REPORT_ID INNER JOIN \"Profile\" ON INTEL_REPORTING.PROFILE_ID = \"Profile\".\"ProfileId\" WHERE (INTEL_REPORTING.STATUS = :STATUS AND INTEL_REPORTING.LOC_CODE = :LOC_CODE) AND (REPORTING_HISTORY.REPORTING_SCHED > TO_DATE(:DATEFROM, 'YYYYMMDD') AND REPORTING_HISTORY.REPORTING_SCHED < TO_DATE(:DATETO, 'YYYYMMDD'))";

            //    p.Add("LOC_CODE", value: locCode);

            //}

            sql = "SELECT DISTINCT \"Profile\".\"ProfileId\" || ' - ' || \"Profile\".\"Surname\" || ', ' || \"Profile\".\"GivenName\" || ', ' || \"Profile\".\"MiddleName\" || ' ( ' || \"Profile\".\"Alias\" || ' )'  AS PROFILE , REPORTING_HISTORY.REPORTING_SCHED, CASE WHEN REPORTING_DATE IS NOT NULL THEN 1 ELSE 0 END AS TOTAL FROM INTEL_REPORTING INNER JOIN REPORTING_HISTORY ON INTEL_REPORTING.ID = REPORTING_HISTORY.REPORT_ID INNER JOIN \"Profile\" ON INTEL_REPORTING.PROFILE_ID = \"Profile\".\"ProfileId\" WHERE INTEL_REPORTING.STATUS = :STATUS";

            ASPxPivotGrid1.DataSource = conn.Query<object>(sql, p);
            ASPxPivotGrid1.DataBind();
        }

        protected void pivot1_CustomCellStyle(object sender, DevExpress.Web.ASPxPivotGrid.PivotCustomCellStyleEventArgs e)
        {
            if (e.RowValueType.ToString() == "Value" && e.ColumnValueType.ToString() == "Value")
            {
                if (e.Value == null)
                {
                    e.CellStyle.BackColor = System.Drawing.Color.Black;
                    // e.CellStyle.ForeColor = System.Drawing.Color.White;
                }
                else
                {
                    var value = e.Value.ToString();
                    if (value == "1")
                    {

                        e.CellStyle.BackColor = System.Drawing.Color.DarkGreen;
                        e.CellStyle.ForeColor = System.Drawing.Color.White;
                    }
                    else if (value == "0")
                    {
                        var x = e.GetCellValue(e.DataField);
                        var y = e.GetFieldValue(e.DataField);

                        e.CellStyle.BackColor = System.Drawing.Color.DarkRed;
                        e.CellStyle.ForeColor = System.Drawing.Color.White;
                    }

                }
            }
            else if (e.RowValueType.ToString() == "Value" && e.ColumnValueType.ToString() == "Total")
            {
                //if (e.Value == null)
                //{
                //    e.CellStyle.BackColor = System.Drawing.Color.Black;
                //    // e.CellStyle.ForeColor = System.Drawing.Color.White;
                //}
                //else
                //{
                //    var value = e.Value.ToString();
                //    if (value == "1")
                //    {

                //        e.CellStyle.BackColor = System.Drawing.Color.DarkOrange;
                //        e.CellStyle.ForeColor = System.Drawing.Color.White;
                //    }
                //    else if (value == "0")
                //    {
                //        e.CellStyle.BackColor = System.Drawing.Color.Red;
                //        e.CellStyle.ForeColor = System.Drawing.Color.White;
                //    }
                //    else
                //    {
                //        e.CellStyle.BackColor = System.Drawing.Color.ForestGreen;
                //        e.CellStyle.ForeColor = System.Drawing.Color.White;


                //    }

                //}
            }
        }

        protected void ASPxButton3_Click(object sender, EventArgs e)
        {
            var options = new XlsxExportOptionsEx()
            {
                ExportType = ExportType.WYSIWYG,
                AllowGrouping = DevExpress.Utils.DefaultBoolean.True,
                TextExportMode = TextExportMode.Text,
                AllowFixedColumns = DevExpress.Utils.DefaultBoolean.True,
                AllowFixedColumnHeaderPanel = DevExpress.Utils.DefaultBoolean.True,
                RawDataMode = false
            };
            pivotexporter.ExportXlsxToResponse("oob_export", options);
        }

        protected void ASPxButton1_Click(object sender, EventArgs e)
        {
            var options = new XlsxExportOptionsEx()
            {
                ExportType = ExportType.WYSIWYG,
                AllowGrouping = DevExpress.Utils.DefaultBoolean.True,
                TextExportMode = TextExportMode.Text,
                AllowFixedColumns = DevExpress.Utils.DefaultBoolean.True,
                AllowFixedColumnHeaderPanel = DevExpress.Utils.DefaultBoolean.True,
                RawDataMode = false
            };

            ASPxPivotGridExporter1.ExportXlsxToResponse("oob_export", options);
        }
    }


    public class AttendanceAll
    {
        public string LOC_CODE { get; set; }

        public string PROFILE => $"{ProfileId} | {Surname} {GivenName} {MiddleName} ({Alias})";
        public int TOTAL { get; set; }
        public string LOC_NAME { get; set; }

        public string Surname { get; set; }
        public string ProfileId { get; set; }
        public string GivenName { get; set; }
        public string MiddleName { get; set; }
        public string Alias { get; set; }
        public DateTime REPORTING_SCHED { get; set; }


        public void SetLocationName(ref IEnumerable<Location> locations)
        {
            var l = locations.FirstOrDefault(f => f.LOCATION_CODE == LOC_CODE);

            if (l != null)
            {
                LOC_NAME = l.DISPLAY_TEXT;
            }
        }
        public void SetLocationName(string locname)
        {
            LOC_NAME = locname;
        }

    }



    public class Location
    {
        public string LOCATION_CODE { get; set; }
        public string LOCATION_NAME { get; set; }

        public string DISPLAY_TEXT => LOCATION_NAME + $" ({LOCATION_CODE})";
    }
}
using BIIS_PORTAL.IntelDivision.Table;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.IntelDivision.Modules
{
    public class Module1
    {

        static DateTime GetReportDate(string sched, DateTime today)
        {
            var totalDaysThisMonth = DateTime.DaysInMonth(today.Year, today.Month);
            DateTime runDate = new DateTime(today.Year, today.Month, 1);

            var mondays = new List<DateTime>();
            var tuesdays = new List<DateTime>();
            var wednesdays = new List<DateTime>();
            var thursdays = new List<DateTime>();
            var fridays = new List<DateTime>();

            for (int i = 1; i <= totalDaysThisMonth; i++)
            {
                if (runDate.DayOfWeek == DayOfWeek.Monday)
                {
                    mondays.Add(runDate);
                }
                else if (runDate.DayOfWeek == DayOfWeek.Tuesday)
                {
                    tuesdays.Add(runDate);
                }
                else if (runDate.DayOfWeek == DayOfWeek.Wednesday)
                {
                    wednesdays.Add(runDate);
                }
                else if (runDate.DayOfWeek == DayOfWeek.Thursday)
                {
                    thursdays.Add(runDate);
                }
                else if (runDate.DayOfWeek == DayOfWeek.Friday)
                {
                    fridays.Add(runDate);
                }


                runDate = runDate.AddDays(1);

            }

            if (sched == "M1")
            {
                return mondays[0];
            }
            else if (sched == "M2")
            {
                return mondays[1];
            }
            else if (sched == "M3")
            {
                return mondays[2];
            }
            else if (sched == "M4")
            {
                return mondays[3];
            }
            else
            {
                return runDate;
            }

        }


        public static IEnumerable<INTEL_REPORTING> GetActiveReportee(string connStr)
        {
            using (var conn = new OracleConnection(connStr))
            {
                return conn.Query<INTEL_REPORTING>("SELECT * FROM INTEL_REPORTING WHERE STATUS = 'ACTIVE'");
            }

           
        }

        public static void GenerateReporting(INTEL_REPORTING report, string connStr, object userId)
        {

            if (report.STATUS != "ACTIVE")
            {
                return;
            }

            //REPORTING_SCHED 
            using (var connection = new OracleConnection(connStr))
            {
                connection.Open();

                var reportStart = report.REPORTING_START;
                var today = DateTime.Now;


                var totalMonths = Math.Abs(((reportStart.Year - today.Year) * 12) + reportStart.Month - today.Month);

                DateTime thisMonth = reportStart;

                totalMonths++; // advance 1 month: to generate next month also

                using (var trans = connection.BeginTransaction())
                {
                    try
                    {

                        for (int i = 0; i <= totalMonths; i++)
                        {

                            var totalDaysThisMonth = DateTime.DaysInMonth(thisMonth.Year, thisMonth.Month);

                            var start = new DateTime(thisMonth.Year, thisMonth.Month, 1).AddDays(-1); // minus 1
                            var end = new DateTime(thisMonth.Year, thisMonth.Month, totalDaysThisMonth).AddDays(1); // plus 1;

                            var sql = "SELECT * FROM REPORTING_HISTORY WHERE REPORT_ID = :REPORT_ID AND PROFILE_ID = :PROFILE_ID AND (REPORTING_SCHED > :STARTDATE AND REPORTING_SCHED < :ENDDATE)";

                            var history = connection.Query<REPORTING_HISTORY>(sql, new { REPORT_ID = report.ID, PROFILE_ID = report.PROFILE_ID, STARTDATE = start, ENDDATE = end });

                            if (history.Count() < 1)
                            {
                                // insert history
                                var scheds = report.REPORTING_SCHED.Split(',');

                                var report1st = GetReportDate(scheds[0], thisMonth);
                                var report2nd = GetReportDate(scheds[1], thisMonth);

                                if (report1st >= report.REPORTING_START.Date)
                                {
                                    // mag save lang kung yung date ay mas mataas sa reporting start - kasi no way na rin na makapag report ka sa Past Dates
                                    var reportOrder = 1;
                                    InsertReport(report.ID, report.PROFILE_ID, reportOrder, report1st, userId, connection);
                                }

                                if (report2nd >= report.REPORTING_START.Date)
                                {
                                    // mag save lang kung yung date ay mas mataas sa reporting start - kasi no way na rin na makapag report ka sa Past Dates
                                    var reportOrder = 2;
                                    InsertReport(report.ID, report.PROFILE_ID, reportOrder, report2nd, userId, connection);
                                }

                            }

                            thisMonth = thisMonth.AddMonths(1);
                        }

                        trans.Commit();
                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();
                    }
                }

            }
        }

        static void InsertReport(string reportId, string profileId, int order, DateTime sched, object userId, OracleConnection conn)
        {


            var sql = "INSERT INTO REPORTING_HISTORY (ID, REPORT_ID, PROFILE_ID, REPORTING_ORDER, REPORTING_SCHED, CREATED_BY, MODIFIED, MODIFIED_BY, CREATED) VALUES (:ID, :REPORT_ID, :PROFILE_ID, :REPORTING_ORDER, :REPORTING_SCHED, :CREATED_BY, :MODIFIED, :MODIFIED_BY, :CREATED)";


            var id = Guid.NewGuid().ToString("N");


            var data = new
            {

                ID = id,
                REPORT_ID = reportId,
                PROFILE_ID = profileId,
                REPORTING_ORDER = order,
                REPORTING_SCHED = sched,
                CREATED_BY = userId,
                MODIFIED = DateTime.Now,
                MODIFIED_BY = userId,
                CREATED = DateTime.Now,
            };


            conn.Execute(sql, data);

        }

        public static byte[] ConvertHttpPostedFileToByteArray(HttpPostedFile file)
        {
            byte[] fileData = null;
            using (var binaryReader = new BinaryReader(file.InputStream))
            {
                fileData = binaryReader.ReadBytes(file.ContentLength);
            }

            return fileData;
        }


        public static string GetStringFromEval(object obj)
        {
            return Convert.ToString(obj);
        }

    }
}
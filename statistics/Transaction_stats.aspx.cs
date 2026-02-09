using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.statistics
{
    public partial class Transaction_stats : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (dateFrom.Text == "")
            {

                dateFrom.Value = DateTime.Now;
                // dateFrom.Value = new DateTime(2023, 1, 1);
                dateTo.Value = DateTime.Now;
            }

            var from = dateFrom.Date.ToString("yyyyMMdd");
            var to = dateTo.Date.ToString("yyyyMMdd");

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CASH_NEW_OracleDataAccessClient"].ConnectionString))
            {
                transactionall(conn);
            }




            void transactionall(OracleConnection con)
            {

                var dsTravel = con.Query<transactions>("SELECT APPLIC_DESC ,ORDATE, LOCATION_NAME ,SUM(ORAMT) AS AMOUNT, Count(1) AS ITEM_COUNT FROM OR_MSTR WHERE  OR_TYPE = 'M' AND ( TRUNC(ORDATE) BETWEEN TO_DATE(:DATEFROM, 'YYYYMMDD') AND TO_DATE(:DATETO, 'YYYYMMDD'))  AND ORSTAT = 'RELEASED'  GROUP BY APPLIC_DESC, LOCATION_NAME,ORDATE ORDER BY APPLIC_DESC, LOCATION_NAME,ORDATE", new { DATEFROM = from, DATETO = to });

                var dsAllArrivalFlights = dsTravel.GroupBy(g => new { g.LOCATION_NAME }).Select(s => new
                {
                    s.Key.LOCATION_NAME,
                    ITEM_COUNT = s.Sum(x => x.ITEM_COUNT)
                });

                BootstrapPieChartAllTopArrivalFlights.DataSource = dsAllArrivalFlights.OrderByDescending(o => o.ITEM_COUNT).Take(10);
                BootstrapPieChartAllTopArrivalFlights.DataBind();



                //// expr
                var dsTravelexpr = con.Query<transactions>("SELECT APPLIC_DESC ,ORDATE, LOCATION_NAME ,SUM(ORAMT) AS AMOUNT, Count(1) AS ITEM_COUNT FROM OR_MSTR WHERE  OR_TYPE = 'E' AND ( TRUNC(ORDATE) BETWEEN TO_DATE(:DATEFROM, 'YYYYMMDD') AND TO_DATE(:DATETO, 'YYYYMMDD'))  AND ORSTAT = 'RELEASED'  GROUP BY APPLIC_DESC, LOCATION_NAME,ORDATE ORDER BY APPLIC_DESC, LOCATION_NAME,ORDATE", new { DATEFROM = from, DATETO = to });


                var dsAllPHLVSALIENexpr = dsTravelexpr.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                    TOTAL = s.Sum(x => x.AMOUNT)

                }).ToList<dynamic>();




                //var dsAllPHLVSALIENexpr = dsTravelexpr.GroupBy(g => new { g.ORDATE }).Select(s => new
                //{
                //    ORDATE = s.Key.ORDATE,
                //    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                //    TOTAL = s.Sum(x => x.AMOUNT)

                //}).ToList<dynamic>();

                var GROUPBYDATE = dsTravelexpr.GroupBy(a => a.ORDATE);
                var groupbydatetwogroups = dsTravelexpr.GroupBy(g => new { g.ORDATE, g.LOCATION_NAME });

                var selected = GROUPBYDATE.Select(d => new { Key = d.Key, Data = d.ToList() });







                BootstrapChart1.DataSource = dsAllPHLVSALIENexpr.OrderBy(o => o.ORDATE);
                BootstrapChart1.DataBind();

                ////expr



                //var concatinate = dsAllPHLVSALIENexpr.Concat(dsTravel).ToList();






                /// sample lang
                BAR1.DataSource = dsAllArrivalFlights.OrderByDescending(o => o.ITEM_COUNT).Take(10);
                BAR1.DataBind();

                BootstrapPieChart1.DataSource = dsAllArrivalFlights.OrderByDescending(o => o.ITEM_COUNT).Take(10);
                BootstrapPieChart1.DataBind();

                ////////
                ///

                // TOP OFFICE PER TRANSACTION
                // TOP OFFICE PER COLLECTION

                var dsAllPHLVSALIEN = dsTravel.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                   TOTAL = s.Sum(x => x.AMOUNT)
                   
                }).ToList<dynamic>();

                BootstrapChartAllPHLVsAlien.DataSource = dsAllPHLVSALIEN.OrderBy(o => o.ORDATE);
                BootstrapChartAllPHLVsAlien.DataBind();



                var dsALLTRANSACTION = dsTravel.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                    TOTAL = s.Sum(x => x.ITEM_COUNT)

                }).ToList<dynamic>();

                TOTALTRANSACT.DataSource = dsALLTRANSACTION.OrderBy(o => o.ORDATE);
                TOTALTRANSACT.DataBind();

            }

        }

        

        public class transactions 
        {
            public string LOCATION_NAME { get; set; }
            public string APPLIC_DESC { get; set; }
            public DateTime ORDATE { get; set; }
            public float AMOUNT { get; set; }
            public int ITEM_COUNT { get; set; }
        }







    }


}
using Dapper;
using DevExpress.Web.Bootstrap;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_stats
{
    public partial class travel_dashboard_1 : System.Web.UI.Page
    {
      


        protected void Page_Load(object sender, EventArgs e)
        {


            if (!IsPostBack)
            {
                dateFrom.Value = DateTime.Now;


                 dateFrom.Value = DateTime.Now.Date.AddMonths(-1);

                dateTo.Value = DateTime.Now;
            }
          



            var from = dateFrom.Date.ToString("yyyyMMdd");
            var to = dateTo.Date.ToString("yyyyMMdd");

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STATS_TRAVEL"].ConnectionString))
            {

                var dsTravel = conn.Query<TRAVEL_ALL>("SELECT TRUNC(TRAVEL_DATE) as TRAVEL_DATE, TRAVEL_PORT, TRAVEL_TYPE, FLIGHT_NO, CTRY_CITZ, ADMIT_STATUS, FILIPINO_TRAVELER_TYPE , LAST_ACTION_TYPE, COUNT(*) AS COUNT FROM ETRAVEL_MSTR WHERE TRUNC(TRAVEL_DATE) BETWEEN TO_DATE(:DATEFROM,'YYYYMMDD') AND TO_DATE(:DATETO,'YYYYMMDD') GROUP BY TRUNC(TRAVEL_DATE), TRAVEL_PORT, TRAVEL_TYPE, FLIGHT_NO, CTRY_CITZ, ADMIT_STATUS, FILIPINO_TRAVELER_TYPE, LAST_ACTION_TYPE ORDER BY COUNT DESC", new { DATEFROM = from, DATETO = to });

                // var dsTravel = Newtonsoft.Json.JsonConvert.DeserializeObject<List<TRAVEL_ALL>>(System.IO.File.ReadAllText(@"C:\Users\BI-MISD\Desktop\dashboard1.txt"));

                int counter = 1;

                foreach (var terminal in dsTravel.GroupBy(g => g.TRAVEL_PORT).Select(s => s.Key).OrderBy(o => o))
                {
                    

                    var uc = LoadControl("~/bi_stats/AirportTemplate1.ascx") as AirportTemplate1;
                    uc.ID = "USERCONTROL" + counter;
                    uc.TerminalName = terminal;
                    uc.dsTravel = dsTravel.Where(w => w.TRAVEL_PORT == terminal);
                  
                    //PanelTerminal.Controls.Add(uc);

                    var page = new DevExpress.Web.TabPage(terminal, terminal);
                    page.Controls.Add(uc);
                    PageControl1.TabPages.Add(page);

                    counter++;
                }



                var dsAll = dsTravel.GroupBy(g => new { g.TRAVEL_DATE }).Select(s => new
                {

                    TRAVEL_DATE = s.Key.TRAVEL_DATE,
                    MONTH_DAY = s.Key.TRAVEL_DATE.ToString("MM.dd"),
                    ARRIVAL = s.Where(w => w.TRAVEL_TYPE == "A").Sum(sum => sum.COUNT),
                    DEPARTURE = s.Where(w => w.TRAVEL_TYPE == "D").Sum(sum => sum.COUNT),

                }).ToList<dynamic>();



                BootstrapChartALL.DataSource = dsAll.OrderBy(o => o.TRAVEL_DATE);
                BootstrapChartALL.DataBind();


                var dsAllPHLVSALIEN = dsTravel.GroupBy(g => new { g.TRAVEL_DATE }).Select(s => new
                {

                    TRAVEL_DATE = s.Key.TRAVEL_DATE,
                    MONTH_DAY = s.Key.TRAVEL_DATE.ToString("MM.dd"),
                    FILIPINO_ARRIVAL = s.Where(w => w.TRAVEL_TYPE == "A" && w.CTRY_CITZ == "PHL").Sum(sum => sum.COUNT),
                    FILIPINO_DEPARTURE = s.Where(w => w.TRAVEL_TYPE == "D" && w.CTRY_CITZ == "PHL").Sum(sum => sum.COUNT),
                    FOREIGN_ARRIVAL = s.Where(w => w.TRAVEL_TYPE == "A" && w.CTRY_CITZ != "PHL").Sum(sum => sum.COUNT),
                    FOREIGN_DEPARTURE = s.Where(w => w.TRAVEL_TYPE == "D" && w.CTRY_CITZ != "PHL").Sum(sum => sum.COUNT),

                }).ToList<dynamic>();

                BootstrapChartAllPHLVsAlien.DataSource = dsAllPHLVSALIEN.OrderBy(o => o.TRAVEL_DATE);
                BootstrapChartAllPHLVsAlien.DataBind();

                BootstrapChartAllFlights.DataSource = dsAllPHLVSALIEN.OrderBy(o => o.TRAVEL_DATE);
                BootstrapChartAllFlights.DataBind();


                var dsAllTerminals = dsTravel.GroupBy(g => new { g.TRAVEL_DATE }).Select(s => new
                {

                    TRAVEL_DATE = s.Key.TRAVEL_DATE,
                    MONTH_DAY = s.Key.TRAVEL_DATE.ToString("MM.dd"),



                    PPIA = s.Where(w => w.TRAVEL_PORT == "PPIA").Sum(sum => sum.COUNT),
                    MPT = s.Where(w => w.TRAVEL_PORT == "MPT").Sum(sum => sum.COUNT),
                    BCIA = s.Where(w => w.TRAVEL_PORT == "BCIA").Sum(sum => sum.COUNT),
                    TIA = s.Where(w => w.TRAVEL_PORT == "TIA").Sum(sum => sum.COUNT),
                    MPTL = s.Where(w => w.TRAVEL_PORT == "MPTL").Sum(sum => sum.COUNT),
                    MPH = s.Where(w => w.TRAVEL_PORT == "MPH").Sum(sum => sum.COUNT),
                    NAIA2 = s.Where(w => w.TRAVEL_PORT == "NAIA2").Sum(sum => sum.COUNT),
                    NAIA3 = s.Where(w => w.TRAVEL_PORT == "NAIA3").Sum(sum => sum.COUNT),
                    NAIA1 = s.Where(w => w.TRAVEL_PORT == "NAIA1").Sum(sum => sum.COUNT),
                    NAIA4 = s.Where(w => w.TRAVEL_PORT == "NAIA4").Sum(sum => sum.COUNT),
                    CIA = s.Where(w => w.TRAVEL_PORT == "CIA").Sum(sum => sum.COUNT),
                    MCIA = s.Where(w => w.TRAVEL_PORT == "MCIA").Sum(sum => sum.COUNT),
                    DIA = s.Where(w => w.TRAVEL_PORT == "DIA").Sum(sum => sum.COUNT),
                    IIA = s.Where(w => w.TRAVEL_PORT == "IIA").Sum(sum => sum.COUNT),
                    AIA = s.Where(w => w.TRAVEL_PORT == "AIA").Sum(sum => sum.COUNT),
                    LIA = s.Where(w => w.TRAVEL_PORT == "LIA").Sum(sum => sum.COUNT),
                    AIG = s.Where(w => w.TRAVEL_PORT == "AIG").Sum(sum => sum.COUNT),
                    ZSP = s.Where(w => w.TRAVEL_PORT == "ZSP").Sum(sum => sum.COUNT),
                    BSP = s.Where(w => w.TRAVEL_PORT == "BSP").Sum(sum => sum.COUNT),


                }).ToList<dynamic>();


                BootstrapChartAllTerminals1.DataSource = dsAllTerminals;
                BootstrapChartAllTerminals1.DataBind();

                BootstrapChartAllTerminals2.DataSource = dsAllTerminals;
                BootstrapChartAllTerminals2.DataBind();


                var dsCitzAll = dsTravel.GroupBy(g => g.CTRY_CITZ).Select(s => new
                {
                    CTRY_CITZ = s.Key,
                    TOTAL = s.Sum(x => x.COUNT)
                });

                BootstrapPieChartAllTopNationality.DataSource = dsCitzAll.OrderByDescending(o => o.TOTAL).Take(10);
                BootstrapPieChartAllTopNationality.DataBind();


                var dsAdmitStatusAll = dsTravel.GroupBy(g => g.ADMIT_STATUS).Select(s => new
                {
                    ADMIT_STATUS = s.Key,
                    TOTAL = s.Sum(x => x.COUNT)
                });

                BootstrapPieChartALLAdmission.DataSource = dsAdmitStatusAll.OrderByDescending(o => o.TOTAL).Take(10);
                BootstrapPieChartALLAdmission.DataBind();


                var dsActionAll = dsTravel.GroupBy(g => g.LAST_ACTION_TYPE).Select(s => new
                {
                    LAST_ACTION_TYPE = s.Key,
                    TOTAL = s.Sum(x => x.COUNT)
                });

                BootstrapPieChartAllActionType.DataSource = dsActionAll.OrderByDescending(o => o.TOTAL);
                BootstrapPieChartAllActionType.DataBind();


                var dsAllTraveller = dsTravel.GroupBy(g => g.FILIPINO_TRAVELER_TYPE).Select(s => new
                {
                    FILIPINO_TRAVELER_TYPE = s.Key,
                    TOTAL = s.Sum(x => x.COUNT)
                });

                BootstrapPieChartAllTraveller.DataSource = dsAllTraveller.OrderByDescending(o => o.TOTAL);
                BootstrapPieChartAllTraveller.DataBind();




                var dsAllArrivalFlights = dsTravel.GroupBy(g => new { g.FLIGHT_NO }).Select(s => new
                {
                    s.Key.FLIGHT_NO,
                    TOTAL = s.Where(w => w.TRAVEL_TYPE == "A").Sum(x => x.COUNT),
                });

                var dsAllDepartureFlights = dsTravel.GroupBy(g => new { g.FLIGHT_NO }).Select(s => new
                {
                    s.Key.FLIGHT_NO,
                    TOTAL = s.Where(w => w.TRAVEL_TYPE == "D").Sum(x => x.COUNT),
                });







                BootstrapPieChartAllTopArrivalFlights.DataSource = dsAllArrivalFlights.OrderByDescending(o => o.TOTAL).Take(10);
                BootstrapPieChartAllTopArrivalFlights.DataBind();

                BootstrapPieChartAllTopDepartureFlights.DataSource = dsAllDepartureFlights.OrderByDescending(o => o.TOTAL).Take(10);
                BootstrapPieChartAllTopDepartureFlights.DataBind();

            }







        }

        

    }

    public class TRAVEL_ALL
    {
        public DateTime TRAVEL_DATE { get; set; }
        public string TRAVEL_PORT { get; set; }
        public string LAST_ACTION_TYPE { get; set; }
        public string TRAVEL_TYPE { get; set; }
        public string FLIGHT_NO { get; set; }
        public string CTRY_CITZ { get; set; }
        public string ADMIT_STATUS { get; set; }
        public string FILIPINO_TRAVELER_TYPE { get; set; }

        public bool IS_FILIPINO
        {
            get
            {
                if (CTRY_CITZ == "PHL")
                {
                    return true;
                }

                return false;
            }
        }

        public int COUNT { get; set; }
    }

    public class T1
    {
        public string TRAVEL_PORT { get; set; }
        public int ARRIVAL { get; set; }
        public int DEPARTURE { get; set; }

        public int TOTAL => ARRIVAL + DEPARTURE;
        public DateTime TRAVEL_DATE { get; set; }

    }


    public class T2
    {
        public DateTime TRAVEL_DATE { get; set; }

        public string MONTH_ONLY => TRAVEL_DATE.ToString("MMMM");

        public string MONTH_DAY => TRAVEL_DATE.ToString("MM.dd");
        public string TRAVEL_PORT { get; set; }
        public int ARRIVAL { get; set; }
        public int DEPARTURE { get; set; }

        public int TOTAL => ARRIVAL + DEPARTURE;
    }

    public class T3
    {
        public DateTime TRAVEL_DATE { get; set; }

        public string MONTH_ONLY => TRAVEL_DATE.ToString("MMMM");

        public string MONTH_DAY => TRAVEL_DATE.ToString("MM.dd");

        public int ARRIVAL { get; set; }
        public int DEPARTURE { get; set; }
    }

    public class Citizenship
    {
        public string CTRY_CITZ { get; set; }

        public string TRAVEL_PORT { get; set; }

        public int COUNT { get; set; }
    }

    public class ActionType
    {
        public string LAST_ACTION_TYPE { get; set; }

        public string TRAVEL_PORT { get; set; }

        public int COUNT { get; set; }
    }

    public class AdmitStatus
    {
        public string ADMIT_STATUS { get; set; }

        public string TRAVEL_PORT { get; set; }

        public int COUNT { get; set; }
    }
}
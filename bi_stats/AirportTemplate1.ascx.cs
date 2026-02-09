using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_stats
{
    public partial class AirportTemplate1 : System.Web.UI.UserControl
    {
        public string TerminalName { get; set; }
        public IEnumerable<TRAVEL_ALL> dsTravel { get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {
            var dict = new Dictionary<string, string>();
           

            dict.Add("CIA", "CLARK INTERNATIONAL AIRPORT");
            dict.Add("MCIA", "MACTAN CEBU INTERNATIONAL AIRPORT");
            dict.Add("DIA", "DAVAO INTERNATIONAL AIRPORT");
            dict.Add("IIA", "ILOILO INTERNATIONAL AIRPORT");

            dict.Add("AIA", "AKLAN INTERNATIONAL AIRPORT");
            dict.Add("LIA", "LAOAG INTERNATIONAL AIRPORT");
            dict.Add("AIG", "ALBAY INTERNATIONAL GATEWAY");
            dict.Add("ZSP", "ZAMBOANGA SEAPORT");
            dict.Add("BSP", "BONGAO SEAPORT");

            dict.Add("ZSP2", "ZAMBOANGA SEAPORT 2");
            dict.Add("LAO", "LAOAG SEAPORT");
            dict.Add("LEG", "LEGAZPI SEAPORT");
            dict.Add("LUSP", "LA UNION SEAPORT");

            if (dict.TryGetValue(TerminalName, out string value))
            {
                TerminalName = $"{value} [{TerminalName}]";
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
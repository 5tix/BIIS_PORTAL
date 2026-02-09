using Dapper;
using System;
using System.Collections.Generic;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_stats
{
    public partial class personnel_dashboard_1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STATS_PERSONNEL"].ConnectionString))
            {
                //DIVISION_CLUSTER.CLUSTER_PARENT
                var ds = conn.Query<Query1>("SELECT DIVISION_CLUSTER.CLUSTER_NAME, LK_NATURE_APPOINT.NATURE_APPOINT, LK_EMPLOY_STATUS.EMPLOY_STATUS, LK_PLANTILLA.PLANTILLA, COUNT(EMP_INFO.USER_ID) AS TOTAL FROM EMP_INFO INNER JOIN DIVISION_CLUSTER ON EMP_INFO.PRESENT_DIV_CLUSTER = DIVISION_CLUSTER.ID INNER JOIN LK_NATURE_APPOINT ON EMP_INFO.NATURE_APPOINT = LK_NATURE_APPOINT.ID INNER JOIN LK_EMPLOY_STATUS ON EMP_INFO.EMPLOY_STATUS = LK_EMPLOY_STATUS.ID INNER JOIN LK_PLANTILLA ON EMP_INFO.PLANTILLA = LK_PLANTILLA.ID GROUP BY DIVISION_CLUSTER.CLUSTER_NAME, LK_NATURE_APPOINT.NATURE_APPOINT, LK_EMPLOY_STATUS.EMPLOY_STATUS, LK_PLANTILLA.PLANTILLA");


                var dsPersonal = conn.Query<Query2>("SELECT BIRTHDATE, SEX FROM PDS_PERSONAL");

                var dsAge = dsPersonal.GroupBy(g => g.AGE_BRACKET).Select(s => new
                {
                    BRACKET = s.Key,
                    TOTAL = s.Where(w => w.AGE_BRACKET == s.Key).Count()
                });

                BootstrapPieChartAge.DataSource = dsAge.OrderBy(o => o.BRACKET);
                BootstrapPieChartAge.DataBind();

                var dsSex = dsPersonal.GroupBy(g => g.SEX).Select(s => new
                {
                    SEX = s.Key,
                    TOTAL = s.Where(w => w.SEX == s.Key).Count()
                });

                BootstrapPieChartSex.DataSource = dsSex;
                BootstrapPieChartSex.DataBind();



                pivot1.DataSource = ds;
                pivot1.DataBind();

                pivot2.DataSource = ds;
                pivot2.DataBind();



                // var ds = Newtonsoft.Json.JsonConvert.DeserializeObject<List<Query1>>(System.IO.File.ReadAllText(@"C:\Users\BI-MISD\Desktop\personnel-dashboard-1.txt"));

                //int counter = 1;
                //foreach (var office in ds.GroupBy(g => g.CLUSTER_NAME).Select(s => s.Key).OrderBy(o => o))
                //{
                //    var uc = LoadControl("~/bi_stats/PersonnelTemplate1.ascx") as PersonnelTemplate1;
                //    uc.ID = "USERCONTROL" + counter;
                //    uc.OfficeName = office;
                //    uc.ds = ds.Where(w => w.CLUSTER_NAME == office);

                //    PanelOffices.Controls.Add(uc);

                //    counter++;
                //}



                var dsNatureAppointment = ds.GroupBy(g => g.NATURE_APPOINT).Select(s => new
                {
                    NATURE_APPOINTMENT = s.Key,
                    TOTAL = s.Sum(x => x.TOTAL)
                });

                BootstrapPieChartNatureAppoint.DataSource = dsNatureAppointment;
                BootstrapPieChartNatureAppoint.DataBind();

                var dsPlantilla = ds.GroupBy(g => g.PLANTILLA).Select(s => new
                {
                    PLANTILLA = s.Key,
                    TOTAL = s.Sum(x => x.TOTAL)
                });

                BootstrapPieChartTopPlantilla.DataSource = dsPlantilla.OrderByDescending(o => o.TOTAL).Take(10);
                BootstrapPieChartTopPlantilla.DataBind();

              
                //var dsOfficesPerNature = ds.GroupBy(g => g.CLUSTER_NAME).Select(s => new
                //{
                //    OFFICES = s.Key,
                //    DETAILED = s.Where(w => w.NATURE_APPOINT == "DETAILED").Sum(x => x.TOTAL),
                //    PERMANENT = s.Where(w => w.NATURE_APPOINT == "PERMANENT").Sum(x => x.TOTAL),
                //    COTERMINOUS = s.Where(w => w.NATURE_APPOINT == "COTERMINOUS").Sum(x => x.TOTAL),
                //    CONFIDENTIALAGENT = s.Where(w => w.NATURE_APPOINT == "CONFIDENTIAL AGENT").Sum(x => x.TOTAL),
                //    JOBORDER = s.Where(w => w.NATURE_APPOINT == "JOB ORDER").Sum(x => x.TOTAL),
                //    CONTRACTUAL = s.Where(w => w.NATURE_APPOINT == "CONTRACTUAL").Sum(x => x.TOTAL),
                //});

                //BootstrapChartOfficerPerNature.DataSource = dsOfficesPerNature.OrderBy(o => o.OFFICES);
                //BootstrapChartOfficerPerNature.DataBind();


            }
        }
    }


    public class Query1
    {
        public string CLUSTER_NAME { get; set; }
        public string NATURE_APPOINT { get; set; }
        public string EMPLOY_STATUS { get; set; }
        public string PLANTILLA { get; set; }
        public string CLUSTER_PARENT { get; set; }
        public int TOTAL { get; set; }
    }

    public class Query2
    {
        public DateTime BIRTHDATE { get; set; }
        public string SEX { get; set; }

        public int AGE
        {
            get
            {
                var today = DateTime.Today;

                var a = (today.Year * 100 + today.Month) * 100 + today.Day;
                var b = (BIRTHDATE.Year * 100 + BIRTHDATE.Month) * 100 + BIRTHDATE.Day;

                return (a - b) / 10000;
            }
        }

        public string AGE_BRACKET
        {
            get
            {

                if (AGE < 31)
                {
                    return "18-30";
                }
                else if (AGE < 41)
                {
                    return "31-40";
                }
                else if (AGE < 51)
                {
                    return "41-50";
                }
                else if (AGE < 61)
                {
                    return "51-60";
                }
                else if (AGE < 71)
                {
                    return "61-70";
                }
                else
                {
                    return "AGE";
                }
            }
        }
    }
}
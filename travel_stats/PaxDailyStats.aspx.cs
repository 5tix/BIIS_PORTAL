using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DailyStats.Models;
using Dapper;
using DevExpress.DashboardWeb;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using System.Drawing;
using System.Net.NetworkInformation;
using System.Web.Services.Description;
using DevExpress.XtraVerticalGrid;
using System.Data;

namespace BIIS_PORTAL.report
{
    public partial class PaxDailyStats : System.Web.UI.Page
    {

        List<ServerStatusModel> ServerStatusList = new List<ServerStatusModel>();
        List<ETRAVEL_MSTR> sourceStatsList = new List<ETRAVEL_MSTR>();


        List<portDB> PortsDBList = new List<portDB>
            {


                new portDB(){PrimaryDB = "NAIA1P", BackUpDB = "NAIA1B", Port = "NAIA1", PrimaryIpAddress = "172.31.5.250", BackUpIpAddress = "172.31.5.250"},

                new portDB(){PrimaryDB = "NAIA2P", BackUpDB = "NAIA2B", Port = "NAIA2", PrimaryIpAddress = "172.16.2.5", BackUpIpAddress = "172.16.2.6"},

                new portDB(){PrimaryDB = "NAIA3P", BackUpDB = "NAIA3B", Port = "NAIA3", PrimaryIpAddress = "172.16.3.27", BackUpIpAddress = "172.16.3.27"},

                new portDB(){PrimaryDB = "CIAP", BackUpDB = "CIAB", Port = "CIA2", PrimaryIpAddress = "172.16.58.205", BackUpIpAddress = "172.16.58.206"},

                new portDB(){PrimaryDB = "MCIAP", BackUpDB = "MCIAB", Port = "MCIA", PrimaryIpAddress = "172.16.27.5", BackUpIpAddress = "172.16.27.6"},

                new portDB(){PrimaryDB = "DIAP", BackUpDB = "DIAB", Port = "DIA", PrimaryIpAddress = "172.16.39.7", BackUpIpAddress = "172.16.39.8"},

                new portDB(){PrimaryDB = "KIAP", BackUpDB = "KIAB", Port = "AIA", PrimaryIpAddress = "172.16.30.7", BackUpIpAddress = "172.16.30.9"},

                new portDB(){PrimaryDB = "BPIAP", BackUpDB = null, Port = "BPIA", PrimaryIpAddress = "172.16.22.7", BackUpIpAddress = null},

                new portDB(){PrimaryDB = "MPTL", BackUpDB = null, Port = "MPTL", PrimaryIpAddress = "172.16.70.7", BackUpIpAddress = null},

                new portDB(){PrimaryDB = "SBIA", BackUpDB = null, Port = "SBIA", PrimaryIpAddress = "172.16.26.7", BackUpIpAddress = null},

                new portDB(){PrimaryDB = "IRD", BackUpDB = null, Port = "IRD", PrimaryIpAddress = "172.15.0.149", BackUpIpAddress = null},

                new portDB(){PrimaryDB = "SOS_CENTRAL", BackUpDB = null, Port = "SOS_CENTRAL", PrimaryIpAddress = "172.15.0.149", BackUpIpAddress = null},

                new portDB(){PrimaryDB = "BCIAP_ARR", BackUpDB = "BIAB_ARR", Port = "BCIA", PrimaryIpAddress = "172.16.101.141", BackUpIpAddress = "172.16.101.140"},

                new portDB(){PrimaryDB = "BCIAP_DEP", BackUpDB = "BIAB_DEP", Port = "BCIA1", PrimaryIpAddress = "172.16.101.107", BackUpIpAddress = "172.16.101.108"},

                new portDB(){PrimaryDB = "PPIAP", BackUpDB = null, Port = "PPIA", PrimaryIpAddress = "172.16.17.7", BackUpIpAddress = null},

                new portDB(){PrimaryDB = "TOTAL", BackUpDB = null,  Port = "TOTAL", PrimaryIpAddress = null , BackUpIpAddress = null },
            };


        //FLightStats
        public List<StatsByPort> FlightStatsMethod(DateTime TravelDateFrom, DateTime TravelDateTo)
        {
            List<StatsByPort> StatsbyPorts = new List<StatsByPort>();



            IEnumerable<ETRAVEL_MSTR> StatsRowPrimary = new List<ETRAVEL_MSTR>();
            IEnumerable<ETRAVEL_MSTR> StatsRowBackUp = new List<ETRAVEL_MSTR>();

            foreach (var Ports in PortsDBList)
            {
                if (Ports.PrimaryDB != "TOTAL")
                {

                    if (PingDB(Ports.PrimaryIpAddress))
                    {
                        try
                        {
                            using (OracleConnection connection =
                                   new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"]
                                       .ConnectionString))
                            {
                                //primary db
                                StatsRowPrimary = connection.Query<ETRAVEL_MSTR>(
                                    $"SELECT TRAVEL_PORT, TRAVEL_TYPE, COUNT(DISTINCT(FLIGHT_NO)) AS TOTAL FROM {Ports.PrimaryDB} WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE",
                                    new { TRAVEL_DATE_FROM = TravelDateFrom, TRAVEL_DATE_TO = TravelDateTo });
                            }
                        }
                        catch (Exception e)
                        {
                            System.Console.WriteLine("Port: " + Ports.PrimaryDB + " Disconnected");
                        }

                    }

                    //backup
                    if (Ports.BackUpDB != null)
                    {
                        if (PingDB(Ports.BackUpIpAddress))
                        {
                            try
                            {
                                using (OracleConnection connection =
                                       new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"]
                                           .ConnectionString))
                                {
                                    //backup db
                                    StatsRowBackUp = connection.Query<ETRAVEL_MSTR>(
                                        $"SELECT TRAVEL_PORT, TRAVEL_TYPE, COUNT(DISTINCT(FLIGHT_NO)) AS TOTAL FROM {Ports.BackUpDB} WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE",
                                        new { TRAVEL_DATE_FROM = TravelDateFrom, TRAVEL_DATE_TO = TravelDateTo });

                                }
                            }
                            catch (Exception e)
                            {
                                System.Console.WriteLine("Port: " + Ports.BackUpDB + " Disconnected");
                            }
                        }
                    }

                    var StatsRow = StatsRowPrimary.Concat(StatsRowBackUp);

                    var StatsByPort = new StatsByPort() { Port = Ports.Port, ArrivalTotal = 0, DepartureTotal = 0, TotalFlight = 0 };

                    foreach (var Item in StatsRow)
                    {

                        if (Item.TRAVEL_PORT == Ports.Port)
                        {
                            if (Item.TRAVEL_TYPE == "A")
                            {
                                StatsByPort.ArrivalTotal = +Item.TOTAL;
                            }
                            if (Item.TRAVEL_TYPE == "A")
                            {
                                StatsByPort.DepartureTotal = +Item.TOTAL;
                            }
                            StatsByPort.TotalFlight = StatsByPort.DepartureTotal + StatsByPort.ArrivalTotal;
                        }
                    }

                    StatsbyPorts.Add(StatsByPort);
                }
            }



            return StatsbyPorts;

        }


        //DATABASE COMPARISON
        public List<StatsbyDB> DBcomp(DateTime TravelDateFrom, DateTime TravelDateTo)
        {
            string partition = "ARRDEP" + TravelDateFrom.Year;

            List<StatsbyDB> dbStats = new List<StatsbyDB>();
            IEnumerable<ETRAVEL_MSTR> DBSVR18 = new List<ETRAVEL_MSTR>();
            IEnumerable<ETRAVEL_MSTR> TRAVEL_DR315 = new List<ETRAVEL_MSTR>();
            IEnumerable<ETRAVEL_MSTR> TRAVEL_DR318 = new List<ETRAVEL_MSTR>();
            IEnumerable<ETRAVEL_MSTR> TRAVEL_DR164 = new List<ETRAVEL_MSTR>();

            List<string> ActionTypes = new List<string>()
            {
                "A","C","E","F","S(D)","S(H)","S(T)"
            };

            if (PingDB("172.15.0.18"))
            {
                try
                {
                    ServerStatus("DBSVR18", "Connected");
                    using (OracleConnection connection =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"]
                               .ConnectionString))
                    {
                        DBSVR18 = connection.Query<ETRAVEL_MSTR>(
                            $"SELECT TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE, 'DBSVR18' AS DB_FROM, Count(*) AS TOTAL FROM ETRAVEL_MSTR_018 PARTITION({partition}) WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE",
                            new
                            {
                                TRAVEL_DATE_FROM = TravelDateFrom,
                                TRAVEL_DATE_TO = TravelDateTo,
                            });
                    }
                }
                catch (Exception e)
                {
                    ServerStatus("DBSVR18", "Disconnected");
                    System.Console.WriteLine("CONSO: DBSVR18 Disconnected");
                }

            }
            else
            {
                ServerStatus("DBSVR18", "Not Connected");
            }

            if (PingDB("172.16.3.15"))
            {
                try
                {
                    ServerStatus("TRAVEL_DR315", "Connected");
                    using (OracleConnection connection =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"]
                               .ConnectionString))
                    {
                        TRAVEL_DR315 = connection.Query<ETRAVEL_MSTR>(
                            $"SELECT TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE, 'TRAVEL_DR315' AS DB_FROM, Count(*) AS TOTAL FROM ETRAVEL_MSTR_315 PARTITION({partition}) WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE",
                            new
                            {
                                TRAVEL_DATE_FROM = TravelDateFrom,
                                TRAVEL_DATE_TO = TravelDateTo,
                            });
                    }
                }
                catch (Exception e)
                {
                    ServerStatus("TRAVEL_DR315", "Disconnected");
                    System.Console.WriteLine("CONSO: TRAVEL_DR315 Disconnected");
                }

            }
            else
            {
                ServerStatus("TRAVEL_DR315", "Not Connected");
            }

            if (PingDB("172.16.3.18"))
            {
                try
                {
                    ServerStatus("TRAVEL_DR318", "Connected");
                    using (OracleConnection connection =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"]
                               .ConnectionString))
                    {
                        TRAVEL_DR318 = connection.Query<ETRAVEL_MSTR>(
                            $"SELECT TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE, 'TRAVEL_DR318' AS DB_FROM, Count(*) AS TOTAL FROM ETRAVEL_MSTR_318 PARTITION({partition}) WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE",
                            new
                            {
                                TRAVEL_DATE_FROM = TravelDateFrom,
                                TRAVEL_DATE_TO = TravelDateTo
                            });
                    }
                }
                catch (Exception e)
                {
                    ServerStatus("TRAVEL_DR318", "Disconnected");
                    System.Console.WriteLine("CONSO: TRAVEL_DR318 Disconnected");
                }

            }
            else
            {
                ServerStatus("TRAVEL_DR318", "Not Connected");
            }

            if (PingDB("172.15.0.164"))
            {
                try
                {
                    ServerStatus("TRAVEL_DR164", "Connected");
                    using (OracleConnection connection =
                       new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"]
                           .ConnectionString))
                    {
                        TRAVEL_DR164 = connection.Query<ETRAVEL_MSTR>(
                            $"SELECT TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE, 'TRAVEL_DR164' AS DB_FROM, Count(*) AS TOTAL FROM ETRAVEL_MSTR_164 PARTITION({partition}) WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE, LAST_ACTION_TYPE",
                            new
                            {
                                TRAVEL_DATE_FROM = TravelDateFrom,
                                TRAVEL_DATE_TO = TravelDateTo
                            });
                    }
                }
                catch (Exception e)
                {
                    ServerStatus("TRAVEL_DR164", "Disconnected");
                    System.Console.WriteLine("CONSO: TRAVEL_DR164 Disconnected");
                }
            }
            else
            {
                ServerStatus("TRAVEL_DR164", "Not Connected");
            }

            foreach (var Ports in PortsDBList)
            {
                if (Ports.PrimaryDB != "TOTAL")
                {
                    IEnumerable<ETRAVEL_MSTR> SOURCE = new List<ETRAVEL_MSTR>();


                    SOURCE = sourceStatsList;

                    var DBstatsRow = SOURCE.Concat(DBSVR18).Concat(TRAVEL_DR315).Concat(TRAVEL_DR318)
                        .Concat(TRAVEL_DR164);

                    foreach (var type in ActionTypes)
                    {

                        var Source = new StatsbyDB() { Port = Ports.Port, ActionType = type, sourceArr = 0, db018Arr = 0, db315Arr = 0, db318Arr = 0, db3164Arr = 0, DBArrivalTotal = 0, sourceDep = 0, db018Dep = 0, db315Dep = 0, db318Dep = 0, db3164Dep = 0, DBDepartureTotal = 0 };


                        foreach (var Row in DBstatsRow)
                        {
                            if (Row.TRAVEL_PORT == Ports.Port)
                            {
                                if (Row.LAST_ACTION_TYPE == type)
                                {
                                    if (Row.TRAVEL_TYPE == "A")
                                    {
                                        if (Row.DB_FROM == "SOURCE")
                                        {
                                            Source.sourceArr += Row.TOTAL;
                                        }
                                        else if (Row.DB_FROM == "DBSVR18")
                                        {
                                            Source.db018Arr += Row.TOTAL;
                                        }
                                        else if (Row.DB_FROM == "TRAVEL_DR315")
                                        {
                                            Source.db315Arr += Row.TOTAL;
                                        }
                                        else if (Row.DB_FROM == "TRAVEL_DR318")
                                        {
                                            Source.db318Arr += Row.TOTAL;
                                        }
                                        else if (Row.DB_FROM == "TRAVEL_DR164")
                                        {
                                            Source.db3164Arr += Row.TOTAL;
                                        }
                                        Source.DBArrivalTotal = Source.sourceArr + Source.db018Arr + Source.db315Arr + Source.db318Arr + Source.db3164Arr;
                                    }
                                    else
                                    {
                                        if (Row.DB_FROM == "SOURCE")
                                        {
                                            Source.sourceDep += Row.TOTAL;
                                        }
                                        else if (Row.DB_FROM == "DBSVR18")
                                        {
                                            Source.db018Dep += Row.TOTAL;
                                        }
                                        else if (Row.DB_FROM == "TRAVEL_DR315")
                                        {
                                            Source.db315Dep += Row.TOTAL;
                                        }
                                        else if (Row.DB_FROM == "TRAVEL_DR318")
                                        {
                                            Source.db318Dep += Row.TOTAL;
                                        }
                                        else if (Row.DB_FROM == "TRAVEL_DR164")
                                        {
                                            Source.db3164Dep += Row.TOTAL;
                                        }
                                        Source.DBDepartureTotal = Source.sourceDep + Source.db018Dep + Source.db315Dep + Source.db318Dep + Source.db3164Dep;
                                    }
                                }
                            }

                        }
                        dbStats.Add(Source);

                    }

                }


            }

            return dbStats;
        }






        //Primary TABLE
        public List<PaxStats> PaxStatsMethod(DateTime TravelDateFrom, DateTime TravelDateTo)
        {
            sourceStatsList.Clear();
            List<PaxStats> PaxStatistics = new List<PaxStats>();
            //FIX THESE
            int AForPrimary = 0, AForBackup = 0, AFilPrimary = 0, AFilBackup = 0, DForPrimary = 0, DForBackup = 0, DFilPrimary = 0, DFilBackup = 0;
            int AForPrimaryA = 0, AForBackupA = 0, AFilPrimaryA = 0, AFilBackupA = 0, DForPrimaryA = 0, DForBackupA = 0, DFilPrimaryA = 0, DFilBackupA = 0;
            int AForPrimaryC = 0, AForBackupC = 0, AFilPrimaryC = 0, AFilBackupC = 0, DForPrimaryC = 0, DForBackupC = 0, DFilPrimaryC = 0, DFilBackupC = 0;
            int AForPrimaryE = 0, AForBackupE = 0, AFilPrimaryE = 0, AFilBackupE = 0, DForPrimaryE = 0, DForBackupE = 0, DFilPrimaryE = 0, DFilBackupE = 0;
            int AForPrimaryF = 0, AForBackupF = 0, AFilPrimaryF = 0, AFilBackupF = 0, DForPrimaryF = 0, DForBackupF = 0, DFilPrimaryF = 0, DFilBackupF = 0;
            int AForPrimarySD = 0, AForBackupSD = 0, AFilPrimarySD = 0, AFilBackupSD = 0, DForPrimarySD = 0, DForBackupSD = 0, DFilPrimarySD = 0, DFilBackupSD = 0;
            int AForPrimarySH = 0, AForBackupSH = 0, AFilPrimarySH = 0, AFilBackupSH = 0, DForPrimarySH = 0, DForBackupSH = 0, DFilPrimarySH = 0, DFilBackupSH = 0;
            int AForPrimaryST = 0, AForBackupST = 0, AFilPrimaryST = 0, AFilBackupST = 0, DForPrimaryST = 0, DForBackupST = 0, DFilPrimaryST = 0, DFilBackupST = 0;







            int TotalAA = 0, TotalAC = 0, TotalAE = 0, TotalAF = 0, TotalASD = 0, TotalASH = 0, TotalAST = 0;
            int TotalDA = 0, TotalDC = 0, TotalDE = 0, TotalDF = 0, TotalDSD = 0, TotalDSH = 0, TotalDST = 0;




            List<string> ActionTypes = new List<string>()
                {
                    "A","C","E","F","S(D)","S(H)","S(T)"
                };


            foreach (var ports in PortsDBList)
            {
                IEnumerable<ETRAVEL_MSTR> StatsRowPrimary = new List<ETRAVEL_MSTR>();
                IEnumerable<ETRAVEL_MSTR> StatsRowBackUp = new List<ETRAVEL_MSTR>();

                if (ports.PrimaryDB != "TOTAL")
                {
                    //primary
                    if (PingDB(ports.PrimaryIpAddress))
                    {
                        try
                        {

                            ServerStatus(ports.Port, "Connected");
                            var con1 = string.Format("DATA SOURCE={0};PASSWORD={1};USER ID={2}", "172.16.3.12:1521/DRDAUDBSVRREPLIC", "TRAVEL_INQ$", "TRAVEL_INQ");
                            using (OracleConnection connection =
                                   new OracleConnection(con1))
                            {
                                //primary db
                                connection.Open();
                                string query = "SELECT * FROM NAIA2P";
                                var test = connection.Query(query);
                            }
                        }
                        catch (OracleException oraException)
                        {
                            System.Console.WriteLine("Port: " + ports.PrimaryDB + " Disconnected");
                            ServerStatus(ports.Port, "Disconnected");
                        }
                        catch (Exception e)
                        {
                            System.Console.WriteLine("Port: " + ports.PrimaryDB + " Disconnected");
                            ServerStatus(ports.Port, "Disconnected");
                        }

                    }
                    else
                    {
                        ServerStatus(ports.Port, "Not Connected");
                    }



                    //backup
                    if (ports.BackUpDB != null)
                    {

                        if (PingDB(ports.BackUpIpAddress))
                        {
                            try
                            {
                                ServerStatus(ports.Port + "-Back Up", "Connected");
                                using (OracleConnection connection =
                                       new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"]
                                           .ConnectionString))
                                {
                                    //backup db
                                    string query = $"SELECT TRAVEL_TYPE, LAST_ACTION_TYPE, 'BACKUP' AS TABLE_FROM, CTRY_CITZ, Count(*) AS TOTAL FROM {ports.BackUpDB} WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_TYPE, LAST_ACTION_TYPE, CTRY_CITZ ORDER BY TRAVEL_TYPE, LAST_ACTION_TYPE, CTRY_CITZ";
                                    StatsRowBackUp = connection.Query<ETRAVEL_MSTR>(
                                        query,
                                        new
                                        {
                                            TRAVEL_DATE_FROM = TravelDateFrom,
                                            TRAVEL_DATE_TO = TravelDateTo,
                                            PORT = ports.BackUpDB
                                        });

                                }
                            }
                            catch (Exception e)
                            {
                                System.Console.WriteLine("Port: " + ports.BackUpDB + " Disconnected");
                                ServerStatus(ports.Port + "-Back Up", "Disconnected");
                            }

                        }
                        else
                        {
                            ServerStatus(ports.Port + "-Back Up", "Not Connected");
                        }


                    }

                }
                var StatsRow = StatsRowPrimary.Concat(StatsRowBackUp);

                foreach (var ActionTypesItem in ActionTypes)
                {

                    var PaxStatsModel = new PaxStats() { Port = ports.Port, ActionType = ActionTypesItem, ForeignPrimaryArr = 0, ForeignBackupArr = 0, ForeignTotalArr = 0, FilipinoPrimaryArr = 0, FilipinoBackupArr = 0, FilipinoTotalArr = 0, TotalAllArr = 0, ForeignPrimaryDep = 0, ForeignBackupDep = 0, ForeignTotalDep = 0, FilipinoPrimaryDep = 0, FilipinoBackupDep = 0, FilipinoTotalDep = 0, TotalAllDep = 0 };

                    var SourceARR = new ETRAVEL_MSTR()
                    { TRAVEL_PORT = ports.Port, TRAVEL_TYPE = "A", LAST_ACTION_TYPE = ActionTypesItem, DB_FROM = "SOURCE", TOTAL = 0 };
                    var SourceDEP = new ETRAVEL_MSTR()
                    { TRAVEL_PORT = ports.Port, TRAVEL_TYPE = "D", LAST_ACTION_TYPE = ActionTypesItem, DB_FROM = "SOURCE", TOTAL = 0 };


                    if (ports.PrimaryDB == "TOTAL")
                    {

                        switch (ActionTypesItem)
                        {
                            case "A":
                                AForPrimary = AForPrimaryA;
                                AForBackup = AForBackupA;
                                AFilPrimary = AFilPrimaryA;
                                AFilBackup = AFilBackupA;
                                DForPrimary = DForPrimaryA;
                                DForBackup = DForBackupA;
                                DFilPrimary = DFilPrimaryA;
                                DFilBackup = DFilBackupA;
                                break;
                            case "C":
                                AForPrimary = AForPrimaryC;
                                AForBackup = AForBackupC;
                                AFilPrimary = AFilPrimaryC;
                                AFilBackup = AFilBackupC;
                                DForPrimary = DForPrimaryC;
                                DForBackup = DForBackupC;
                                DFilPrimary = DFilPrimaryC;
                                DFilBackup = DFilBackupC;
                                break;
                            case "E":
                                AForPrimary = AForPrimaryE;
                                AForBackup = AForBackupE;
                                AFilPrimary = AFilPrimaryE;
                                AFilBackup = AFilBackupE;
                                DForPrimary = DForPrimaryE;
                                DForBackup = DForBackupE;
                                DFilPrimary = DFilPrimaryE;
                                DFilBackup = DFilBackupE;
                                break;
                            case "F":
                                AForPrimary = AForPrimaryF;
                                AForBackup = AForBackupF;
                                AFilPrimary = AFilPrimaryF;
                                AFilBackup = AFilBackupF;
                                DForPrimary = DForPrimaryF;
                                DForBackup = DForBackupF;
                                DFilPrimary = DFilPrimaryF;
                                DFilBackup = DFilBackupF;
                                break;
                            case "S(D)":
                                AForPrimary = AForPrimarySD;
                                AForBackup = AForBackupSD;
                                AFilPrimary = AFilPrimarySD;
                                AFilBackup = AFilBackupSD;
                                DForPrimary = DForPrimarySD;
                                DForBackup = DForBackupSD;
                                DFilPrimary = DFilPrimarySD;
                                DFilBackup = DFilBackupSD;
                                break;
                            case "S(H)":
                                AForPrimary = AForPrimarySH;
                                AForBackup = AForBackupSH;
                                AFilPrimary = AFilPrimarySH;
                                AFilBackup = AFilBackupSH;
                                DForPrimary = DForPrimarySH;
                                DForBackup = DForBackupSH;
                                DFilPrimary = DFilPrimarySH;
                                DFilBackup = DFilBackupSH;
                                break;
                            case "S(T)":
                                AForPrimary = AForPrimaryST;
                                AForBackup = AForBackupST;
                                AFilPrimary = AFilPrimaryST;
                                AFilBackup = AFilBackupST;
                                DForPrimary = DForPrimaryST;
                                DForBackup = DForBackupST;
                                DFilPrimary = DFilPrimaryST;
                                DFilBackup = DFilBackupST;
                                break;
                        }


                        PaxStatsModel.ForeignPrimaryArr = AForPrimary;
                        PaxStatsModel.ForeignBackupArr = AForBackup;
                        PaxStatsModel.ForeignTotalArr = AForPrimary + AForBackup;

                        PaxStatsModel.FilipinoPrimaryArr = AFilPrimary;
                        PaxStatsModel.FilipinoBackupArr = AFilBackup;
                        PaxStatsModel.FilipinoTotalArr = AFilPrimary + AFilBackup;

                        PaxStatsModel.TotalAllArr = PaxStatsModel.ForeignTotalArr + PaxStatsModel.FilipinoTotalArr;

                        PaxStatsModel.ForeignPrimaryDep = DForPrimary;
                        PaxStatsModel.ForeignBackupDep = DForBackup;
                        PaxStatsModel.ForeignTotalDep = DForPrimary + DForBackup;

                        PaxStatsModel.FilipinoPrimaryDep = DFilPrimary;
                        PaxStatsModel.FilipinoBackupDep = DFilBackup;
                        PaxStatsModel.FilipinoTotalDep = DFilPrimary + DFilBackup;

                        PaxStatsModel.TotalAllDep = PaxStatsModel.ForeignTotalDep + PaxStatsModel.FilipinoTotalDep;

                        if (ActionTypesItem == "A")
                        {
                            TotalAA = PaxStatsModel.TotalAllArr;
                            TotalDA = PaxStatsModel.TotalAllDep;
                        }
                        if (ActionTypesItem == "C")
                        {
                            TotalAC = PaxStatsModel.TotalAllArr;
                            TotalDC = PaxStatsModel.TotalAllDep;

                        }
                        if (ActionTypesItem == "E")
                        {
                            TotalAE = PaxStatsModel.TotalAllArr;
                            TotalDE = PaxStatsModel.TotalAllDep;
                        }
                        if (ActionTypesItem == "F")
                        {
                            TotalAF = PaxStatsModel.TotalAllArr;
                            TotalDF = PaxStatsModel.TotalAllDep;
                        }
                        if (ActionTypesItem == "S(D)")
                        {
                            TotalASD = PaxStatsModel.TotalAllArr;
                            TotalDSD = PaxStatsModel.TotalAllDep;
                        }
                        if (ActionTypesItem == "S(H)")
                        {
                            TotalASH = PaxStatsModel.TotalAllArr;
                            TotalDSH = PaxStatsModel.TotalAllDep;
                        }
                        if (ActionTypesItem == "S(T)")
                        {
                            TotalAST = PaxStatsModel.TotalAllArr;
                            TotalDST = PaxStatsModel.TotalAllDep;
                        }



                        PaxStatistics.Add(PaxStatsModel);

                    }
                    else
                    {
                        foreach (var Item in StatsRow)
                        {
                            if (Item.LAST_ACTION_TYPE == ActionTypesItem)
                            {
                                if (Item.TRAVEL_TYPE == "A")
                                {
                                    if (Item.CTRY_CITZ == "PHL")
                                    {
                                        if (Item.TABLE_FROM == "PRIMARY")
                                        {
                                            PaxStatsModel.FilipinoPrimaryArr += Item.TOTAL;

                                            switch (Item.LAST_ACTION_TYPE)
                                            {
                                                case "A":
                                                    AFilPrimaryA += Item.TOTAL;
                                                    break;
                                                case "C":
                                                    AFilPrimaryC += Item.TOTAL;
                                                    break;
                                                case "E":
                                                    AFilPrimaryE += Item.TOTAL;
                                                    break;
                                                case "F":
                                                    AFilPrimaryF += Item.TOTAL;
                                                    break;
                                                case "S(D)":
                                                    AFilPrimarySD += Item.TOTAL;
                                                    break;
                                                case "S(H)":
                                                    AFilPrimarySH += Item.TOTAL;
                                                    break;
                                                case "S(T)":
                                                    AFilPrimaryST += Item.TOTAL;
                                                    break;
                                            }

                                        }
                                        else
                                        {
                                            PaxStatsModel.FilipinoBackupArr += Item.TOTAL;

                                            switch (Item.LAST_ACTION_TYPE)
                                            {
                                                case "A":
                                                    AFilBackupA += Item.TOTAL;
                                                    break;
                                                case "C":
                                                    AFilBackupC += Item.TOTAL;
                                                    break;
                                                case "E":
                                                    AFilBackupE += Item.TOTAL;
                                                    break;
                                                case "F":
                                                    AFilBackupF += Item.TOTAL;
                                                    break;
                                                case "S(D)":
                                                    AFilBackupSD += Item.TOTAL;
                                                    break;
                                                case "S(H)":
                                                    AFilBackupSH += Item.TOTAL;
                                                    break;
                                                case "S(T)":
                                                    AFilBackupST += Item.TOTAL;
                                                    break;
                                            }
                                        }

                                        PaxStatsModel.FilipinoTotalArr = PaxStatsModel.FilipinoPrimaryArr + PaxStatsModel.FilipinoBackupArr;
                                    }
                                    else if (Item.CTRY_CITZ != "PHL")
                                    {
                                        if (Item.TABLE_FROM == "PRIMARY")
                                        {
                                            PaxStatsModel.ForeignPrimaryArr += Item.TOTAL;
                                            switch (Item.LAST_ACTION_TYPE)
                                            {
                                                case "A":
                                                    AForPrimaryA += Item.TOTAL;
                                                    break;
                                                case "C":
                                                    AForPrimaryC += Item.TOTAL;
                                                    break;
                                                case "E":
                                                    AForPrimaryE += Item.TOTAL;
                                                    break;
                                                case "F":
                                                    AForPrimaryF += Item.TOTAL;
                                                    break;
                                                case "S(D)":
                                                    AForPrimarySD += Item.TOTAL;
                                                    break;
                                                case "S(H)":
                                                    AForPrimarySH += Item.TOTAL;
                                                    break;
                                                case "S(T)":
                                                    AForPrimaryST += Item.TOTAL;
                                                    break;
                                            }


                                        }
                                        else
                                        {
                                            PaxStatsModel.ForeignBackupArr += Item.TOTAL;
                                            switch (Item.LAST_ACTION_TYPE)
                                            {
                                                case "A":
                                                    AForBackupA += Item.TOTAL;
                                                    break;
                                                case "C":
                                                    AForBackupC += Item.TOTAL;
                                                    break;
                                                case "E":
                                                    AForBackupE += Item.TOTAL;
                                                    break;
                                                case "F":
                                                    AForBackupF += Item.TOTAL;
                                                    break;
                                                case "S(D)":
                                                    AForBackupSD += Item.TOTAL;
                                                    break;
                                                case "S(H)":
                                                    AForBackupSH += Item.TOTAL;
                                                    break;
                                                case "S(T)":
                                                    AForBackupST += Item.TOTAL;
                                                    break;
                                            }


                                        }

                                        PaxStatsModel.ForeignTotalArr = PaxStatsModel.ForeignPrimaryArr + PaxStatsModel.ForeignBackupArr;
                                    }
                                    PaxStatsModel.TotalAllArr = PaxStatsModel.FilipinoTotalArr + PaxStatsModel.ForeignTotalArr;
                                    SourceARR.TOTAL = +PaxStatsModel.TotalAllArr;

                                }
                                else
                                {
                                    if (Item.CTRY_CITZ == "PHL")
                                    {
                                        if (Item.TABLE_FROM == "PRIMARY")
                                        {
                                            PaxStatsModel.FilipinoPrimaryDep += Item.TOTAL;
                                            switch (Item.LAST_ACTION_TYPE)
                                            {
                                                case "A":
                                                    DFilPrimaryA += Item.TOTAL;
                                                    break;
                                                case "C":
                                                    DFilPrimaryC += Item.TOTAL;
                                                    break;
                                                case "E":
                                                    DFilPrimaryE += Item.TOTAL;
                                                    break;
                                                case "F":
                                                    DFilPrimaryF += Item.TOTAL;
                                                    break;
                                                case "S(D)":
                                                    DFilPrimarySD += Item.TOTAL;
                                                    break;
                                                case "S(H)":
                                                    DFilPrimarySH += Item.TOTAL;
                                                    break;
                                                case "S(T)":
                                                    DFilPrimaryST += Item.TOTAL;
                                                    break;
                                            }


                                        }
                                        else
                                        {
                                            PaxStatsModel.FilipinoBackupDep += Item.TOTAL;
                                            switch (Item.LAST_ACTION_TYPE)
                                            {
                                                case "A":
                                                    DFilBackupA += Item.TOTAL;
                                                    break;
                                                case "C":
                                                    DFilBackupC += Item.TOTAL;
                                                    break;
                                                case "E":
                                                    DFilBackupE += Item.TOTAL;
                                                    break;
                                                case "F":
                                                    DFilBackupF += Item.TOTAL;
                                                    break;
                                                case "S(D)":
                                                    DFilBackupSD += Item.TOTAL;
                                                    break;
                                                case "S(H)":
                                                    DFilBackupSH += Item.TOTAL;
                                                    break;
                                                case "S(T)":
                                                    DFilBackupST += Item.TOTAL;
                                                    break;
                                            }

                                        }

                                        PaxStatsModel.FilipinoTotalDep = PaxStatsModel.FilipinoPrimaryDep + PaxStatsModel.FilipinoBackupDep;
                                    }
                                    else if (Item.CTRY_CITZ != "PHL")
                                    {
                                        if (Item.TABLE_FROM == "PRIMARY")
                                        {
                                            PaxStatsModel.ForeignPrimaryDep += Item.TOTAL;
                                            switch (Item.LAST_ACTION_TYPE)
                                            {
                                                case "A":
                                                    DForPrimaryA += Item.TOTAL;
                                                    break;
                                                case "C":
                                                    DForPrimaryC += Item.TOTAL;
                                                    break;
                                                case "E":
                                                    DForPrimaryE += Item.TOTAL;
                                                    break;
                                                case "F":
                                                    DForPrimaryF += Item.TOTAL;
                                                    break;
                                                case "S(D)":
                                                    DForPrimarySD += Item.TOTAL;
                                                    break;
                                                case "S(H)":
                                                    DForPrimarySH += Item.TOTAL;
                                                    break;
                                                case "S(T)":
                                                    DForPrimaryST += Item.TOTAL;
                                                    break;
                                            }

                                        }
                                        else
                                        {
                                            PaxStatsModel.ForeignBackupDep += Item.TOTAL;
                                            switch (Item.LAST_ACTION_TYPE)
                                            {
                                                case "A":
                                                    DForBackupA += Item.TOTAL;
                                                    break;
                                                case "C":
                                                    DForBackupC += Item.TOTAL;
                                                    break;
                                                case "E":
                                                    DForBackupE += Item.TOTAL;
                                                    break;
                                                case "F":
                                                    DForBackupF += Item.TOTAL;
                                                    break;
                                                case "S(D)":
                                                    DForBackupSD += Item.TOTAL;
                                                    break;
                                                case "S(H)":
                                                    DForBackupSH += Item.TOTAL;
                                                    break;
                                                case "S(T)":
                                                    DForBackupST += Item.TOTAL;
                                                    break;
                                            }

                                        }

                                        PaxStatsModel.ForeignTotalDep = PaxStatsModel.ForeignPrimaryDep + PaxStatsModel.ForeignBackupDep;
                                    }
                                    PaxStatsModel.TotalAllDep = PaxStatsModel.FilipinoTotalDep + PaxStatsModel.ForeignTotalDep;
                                    SourceDEP.TOTAL = +PaxStatsModel.TotalAllDep;


                                }
                            }

                        }
                        sourceStatsList.Add(SourceARR);
                        sourceStatsList.Add(SourceDEP);

                        PaxStatistics.Add(PaxStatsModel);
                    }

                    //Session
                    Session["TotalAA"] = TotalAA;
                    Session["TotalAC"] = TotalAC;
                    Session["TotalAE"] = TotalAE;
                    Session["TotalAF"] = TotalAF;
                    Session["TotalASD"] = TotalASD;
                    Session["TotalASH"] = TotalASH;
                    Session["TotalAST"] = TotalAST;

                    Session["TotalDA"] = TotalDA;
                    Session["TotalDC"] = TotalDC;
                    Session["TotalDE"] = TotalDE;
                    Session["TotalDF"] = TotalDF;
                    Session["TotalDSD"] = TotalDSD;
                    Session["TotalDSH"] = TotalDSH;
                    Session["TotalDST"] = TotalDST;




                }



            }
            return PaxStatistics;
        }




        public List<DBmodel> DBstats(DateTime TravelDateFrom, DateTime TravelDateTo)
        {
            List<DBmodel> DbStatistics = new List<DBmodel>();
            IEnumerable<ETRAVEL_MSTR> DBSVR18 = new List<ETRAVEL_MSTR>();
            IEnumerable<ETRAVEL_MSTR> TRAVEL_DR315 = new List<ETRAVEL_MSTR>();
            IEnumerable<ETRAVEL_MSTR> TRAVEL_DR318 = new List<ETRAVEL_MSTR>();
            IEnumerable<ETRAVEL_MSTR> TRAVEL_DR164 = new List<ETRAVEL_MSTR>();

            string partition = "ARRDEP" + TravelDateFrom.Year;

            if (PingDB("172.15.0.18"))
            {
                try
                {
                    using (OracleConnection connection =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"]
                               .ConnectionString))
                    {
                        DBSVR18 = connection.Query<ETRAVEL_MSTR>(
                            $"SELECT TRAVEL_PORT, TRAVEL_TYPE, 'DBSVR18' AS DB_FROM, Count(*) AS TOTAL FROM ETRAVEL_MSTR_018 PARTITION({partition}) WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE",
                            new
                            {
                                TRAVEL_DATE_FROM = TravelDateFrom,
                                TRAVEL_DATE_TO = TravelDateTo
                            });
                    }
                }
                catch (Exception e)
                {
                    ServerStatus("DBSVR18", "Disconnected");
                    System.Console.WriteLine("Port: DBSVR18 Disconnected");
                }
            }

            if (PingDB("172.16.3.15"))
            {
                try
                {
                    using (OracleConnection connection = new OracleConnection(ConfigurationManager
                               .ConnectionStrings["SOURCE"].ConnectionString))
                    {
                        TRAVEL_DR315 = connection.Query<ETRAVEL_MSTR>(
                            $"SELECT TRAVEL_PORT, TRAVEL_TYPE, 'TRAVEL_DR315' AS DB_FROM, Count(*) AS TOTAL FROM ETRAVEL_MSTR_315 PARTITION({partition}) WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE",
                            new
                            {
                                TRAVEL_DATE_FROM = TravelDateFrom,
                                TRAVEL_DATE_TO = TravelDateTo
                            });
                    }
                }
                catch (Exception e)
                {
                    ServerStatus("TRAVEL_DR315", "Disconnected");
                    System.Console.WriteLine("Port: TRAVEL_DR315 Disconnected");
                }
            }
            if (PingDB("172.16.3.18"))
            {
                try
                {
                    using (OracleConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"].ConnectionString))
                    {
                        TRAVEL_DR318 = connection.Query<ETRAVEL_MSTR>($"SELECT TRAVEL_PORT, TRAVEL_TYPE, 'TRAVEL_DR318' AS DB_FROM, Count(*) AS TOTAL FROM ETRAVEL_MSTR_318 PARTITION({partition}) WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE", new { TRAVEL_DATE_FROM = TravelDateFrom, TRAVEL_DATE_TO = TravelDateTo });
                    }
                }
                catch (Exception e)
                {
                    ServerStatus("TRAVEL_DR318", "Disconnected");
                    System.Console.WriteLine("Port: TRAVEL_DR315 Disconnected");
                }

            }
            if (PingDB("172.15.0.164"))
            {
                try
                {
                    using (OracleConnection connection = new OracleConnection(ConfigurationManager.ConnectionStrings["SOURCE"].ConnectionString))
                    {
                        TRAVEL_DR164 = connection.Query<ETRAVEL_MSTR>($"SELECT TRAVEL_PORT, TRAVEL_TYPE, 'TRAVEL_DR164' AS DB_FROM, Count(*) AS TOTAL FROM ETRAVEL_MSTR_164 PARTITION({partition}) WHERE TRUNC(TRAVEL_DATE) BETWEEN :TRAVEL_DATE_FROM AND :TRAVEL_DATE_TO GROUP BY TRAVEL_PORT, TRAVEL_TYPE ORDER BY TRAVEL_PORT, TRAVEL_TYPE", new { TRAVEL_DATE_FROM = TravelDateFrom, TRAVEL_DATE_TO = TravelDateTo });
                    }
                }
                catch (Exception e)
                {
                    ServerStatus("TRAVEL_DR164", "Disconnected");
                    System.Console.WriteLine("Port: TRAVEL_DR315 Disconnected");
                }
            }

            foreach (var Ports in PortsDBList)
            {
                if (Ports.PrimaryDB != "TOTAL")
                {

                    List<ETRAVEL_MSTR> SOURCE = new List<ETRAVEL_MSTR>();

                    IEnumerable<ETRAVEL_MSTR> SourcePrimary = new List<ETRAVEL_MSTR>();
                    IEnumerable<ETRAVEL_MSTR> SourceBackup = new List<ETRAVEL_MSTR>();

                    var SourceARR = new ETRAVEL_MSTR()
                    { TRAVEL_PORT = Ports.Port, TRAVEL_TYPE = "A", DB_FROM = "SOURCE", TOTAL = 0 };
                    var SourceDEP = new ETRAVEL_MSTR()
                    { TRAVEL_PORT = Ports.Port, TRAVEL_TYPE = "D", DB_FROM = "SOURCE", TOTAL = 0 };

                    foreach (var Item in sourceStatsList)
                    {
                        if (Item.TRAVEL_PORT == Ports.Port)
                        {


                            if (Item.TRAVEL_TYPE == "A")
                            {
                                SourceARR.TOTAL += Item.TOTAL;
                            }
                            else
                            {
                                SourceDEP.TOTAL += Item.TOTAL;
                            }

                        }

                    }
                    SOURCE.Add(SourceARR);
                    SOURCE.Add(SourceDEP);



                    //change ip address


                    var DBstatsRow = SOURCE.Concat(DBSVR18).Concat(TRAVEL_DR315).Concat(TRAVEL_DR318).Concat(TRAVEL_DR164);

                    var Source = new DBmodel() { Port = Ports.Port, SRCArrivalTotal = 0, SRCDepartureTotal = 0, R18ArrivalTotal = 0, R18DepartureTotal = 0, R315ArrivalTotal = 0, R15DepartureTotal = 0, R318ArrivalTotal = 0, R318DepartureTotal = 0, R16ArrivalTotal = 0, R16DepartureTotal = 0 };


                    foreach (var Row in DBstatsRow)
                    {
                        if (Row.TRAVEL_PORT == Ports.Port)
                        {
                            if (Row.TRAVEL_TYPE == "A")
                            {
                                if (Row.DB_FROM == "SOURCE")
                                {
                                    Source.SRCArrivalTotal += Row.TOTAL;
                                }

                                else if (Row.DB_FROM == "DBSVR18")
                                {
                                    Source.R18ArrivalTotal += Row.TOTAL;
                                }

                                else if (Row.DB_FROM == "TRAVEL_DR315")
                                {
                                    Source.R315ArrivalTotal += Row.TOTAL;
                                }

                                else if (Row.DB_FROM == "TRAVEL_DR318")
                                {
                                    Source.R318ArrivalTotal += Row.TOTAL;
                                }

                                else if (Row.DB_FROM == "TRAVEL_DR164")
                                {
                                    Source.R16ArrivalTotal += Row.TOTAL;
                                }
                            }
                            else
                            {
                                if (Row.DB_FROM == "SOURCE")
                                {
                                    Source.SRCDepartureTotal += Row.TOTAL;
                                }
                                else if (Row.DB_FROM == "DBSVR18")
                                {
                                    Source.R18DepartureTotal += Row.TOTAL;
                                }
                                else if (Row.DB_FROM == "TRAVEL_DR315")
                                {
                                    Source.R15DepartureTotal += Row.TOTAL;
                                }
                                else if (Row.DB_FROM == "TRAVEL_DR318")
                                {
                                    Source.R318DepartureTotal += Row.TOTAL;
                                }
                                else if (Row.DB_FROM == "TRAVEL_DR164")
                                {
                                    Source.R16DepartureTotal += Row.TOTAL;
                                }
                            }
                        }
                    }
                    DbStatistics.Add(Source);
                }
            }
            return DbStatistics;
        }

        public void ServerStatus(string port, string status)
        {
            if (status == "Disconnected")
            {
                foreach (var Item in ServerStatusList)
                {
                    if (Item.Port == port)
                    {
                        Item.Status = "Disconnected";
                    }
                }
            }
            else
            {
                var stat = new ServerStatusModel() { Port = port, Status = status };
                ServerStatusList.Add(stat);
            }
        }

        public Boolean PingDB(string IpAddress)
        {
            Ping myPing = new Ping();
            PingReply reply = myPing.Send(IpAddress, 500);
            if (reply.Status == IPStatus.Success)
            {
                return true;
            }
            else
            {
                return false;
            }
        }




        protected void Page_Load(object sender, EventArgs e)
        {
            

            if (!IsPostBack)
            {

                deStart.Date = DateTime.Now;
                deEnd.Date = DateTime.Now;
                Session["USER_ID"] = "TEST_USER_ID";
                Session["FULLNAME"] = "TEST_FULLNAME";
                //RetrieveData();

            }
            else
            {
                var TravelDateFrom = Convert.ToDateTime(deStart.Text);
                var TravelDateTo = Convert.ToDateTime(deEnd.Text);

                btnSubmit.Click += Deploy_Clicked;

                btnPrint.Click += Print_Clicked;

                PaxStatsView.DataSource = Session["PaxStats"];
                PaxStatsView.DataBind();

                PortStatistics.DataSource = Session["FlightStats"];
                PortStatistics.DataBind();

                DBstatComp.DataSource = Session["DBStat"];
                DBstatComp.DataBind();

                DBStats.DataSource = Session["DBComp"];
                DBStats.DataBind();

                ServeStatus.DataSource = Session["ServerStatus"];
                ServeStatus.DataBind();
            }
        }

        protected void DataLoading(object sender, DataLoadingWebEventArgs e)
        {

        }

        void Print_Clicked(object sender, EventArgs e)
        {
            Session["USER_ID"] = "TEST_USER_ID";
            Session["FULLNAME"] = "TEST_FULLNAME";


            var ReportPref = "BI-";
            var Report_IDguid = Guid.NewGuid().ToString("N").ToUpper();
            var Report_ID = ReportPref + Report_IDguid.Substring(0, 9);

            if (PingDB("172.15.0.153"))
            {
                try
                {
                    using (OracleConnection dbConnect =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_STATS_LOGS"]
                               .ConnectionString))
                    {
                        string dbCommandString =
                            "INSERT INTO TRAVEL_STATS_LOGS (USER_ID, FULLNAME, ACTION , REPORT_ID, DATE_FROM, DATE_TO) VALUES(:USER_ID, :FULLNAME, :ACTION, :REPORT_ID, :DATE_FROM, :DATE_TO)";

                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                            dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"].ToString());
                            dbCommand.Parameters.Add("ACTION", "PRINT");
                            dbCommand.Parameters.Add("REPORT_ID", Report_ID);
                            dbCommand.Parameters.Add("DATE_FROM", Session["TravelDateFrom"]);
                            dbCommand.Parameters.Add("DATE_TO", Session["TravelDateTo"]);

                            dbConnect.Open();
                            dbCommand.ExecuteNonQuery();
                            dbConnect.Close();
                        }


                    }
                }
                catch (Exception exception)
                {

                }
            }
            Session["REPORT_ID"] = Report_ID;
            Response.Redirect("ReportViewer.aspx");

        }


        void Deploy_Clicked(object sender, EventArgs e)
        {

            RetrieveData();
        }

        void RetrieveData()
        {
            ServerStatusList.Clear();

            var TravelDateFrom = Convert.ToDateTime(deStart.Text);
            var TravelDateTo = Convert.ToDateTime(deEnd.Text);

            Session["TravelDateFrom"] = TravelDateFrom;
            Session["TravelDateTo"] = TravelDateTo;

            //Passenger Statistics
            var PaxStats = PaxStatsMethod(TravelDateFrom, TravelDateTo);
            PaxStatsView.DataSource = PaxStats;
            PaxStatsView.DataBind();
            Session["PaxStats"] = PaxStats;

            //FlightStats
            var FlightStats = FlightStatsMethod(TravelDateFrom, TravelDateTo);
            PortStatistics.DataSource = FlightStats;
            PortStatistics.DataBind();
            Session["FlightStats"] = FlightStats;

            //DBCOMP
            var DbComp = DBcomp(TravelDateFrom, TravelDateTo);
            DBStats.DataSource = DbComp;
            DBStats.DataBind();
            Session["DBComp"] = DbComp;

            //DBSTATS
            var DbStat = DBstats(TravelDateFrom, TravelDateTo);
            DBstatComp.DataSource = DbStat;
            DBstatComp.DataBind();
            Session["DBStat"] = DbStat;

            var ServerStatus = ServerStatusList;
            ServeStatus.DataSource = ServerStatus;
            ServeStatus.DataBind();
            Session["ServerStatus"] = ServerStatus;


            //logs
            if (PingDB("172.15.0.153"))
            {
                try
                {
                    using (OracleConnection dbConnect =
                           new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_STATS_LOGS"]
                               .ConnectionString))
                    {
                        string dbCommandString =
                            "INSERT INTO TRAVEL_STATS_LOGS  (USER_ID, FULLNAME, ACTION, DATE_FROM, DATE_TO) VALUES(:USER_ID, :FULLNAME, :ACTION,  :DATE_FROM, :DATE_TO)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                            dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"].ToString());
                            dbCommand.Parameters.Add("ACTION", "ACCESSED");
                            dbCommand.Parameters.Add("DATE_FROM", Session["TravelDateFrom"]);
                            dbCommand.Parameters.Add("DATE_TO", Session["TravelDateTo"]);


                            dbConnect.Open();
                            dbCommand.ExecuteNonQuery();
                            dbConnect.Close();
                        }
                    }
                }
                catch (Exception e)
                {

                }

            }
        }



        protected void PaxStatsView_DataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                string ActType = e.Row.Cells[1].Text;

                foreach (TableCell cell in e.Row.Cells)
                {

                    cell.BackColor = Color.Red;

                }
            }
        }

        protected void PaxStatsView_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {



            foreach (TableCell cell in e.Row.Cells)
            {
                if (e.GetValue("ActionType") == "A")
                {
                    e.Row.ForeColor = Color.LightSteelBlue;

                }

            }

        }

        protected void DBcomparison_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {



            foreach (TableCell cell in e.Row.Cells)
            {
                var num = e.GetValue("sourceArr");
                var numW = e.GetValue("db018Arr");
                var val = e.Row.Cells[0].Text;

                if (Convert.ToInt32(e.GetValue("sourceArr")) != Convert.ToInt32(e.GetValue("db018Arr")) ||
                   Convert.ToInt32(e.GetValue("sourceArr")) != Convert.ToInt32(e.GetValue("db315Arr")) ||
                   Convert.ToInt32(e.GetValue("sourceArr")) != Convert.ToInt32(e.GetValue("db318Arr")) ||
                   Convert.ToInt32(e.GetValue("sourceArr")) != Convert.ToInt32(e.GetValue("db3164Arr")))
                {
                    e.Row.ForeColor = Color.Red;
                }
                else
                {
                    e.Row.ForeColor = Color.Black;
                }

            }

        }

        protected void ServeStatus_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {
            foreach (TableCell cell in e.Row.Cells)
            {
                if (e.GetValue("Status") == "Connected")
                {
                    e.Row.ForeColor = Color.Green;

                }
                if (e.GetValue("Status") == "Not Connected")
                {
                    e.Row.ForeColor = Color.Red;

                }
                if (e.GetValue("Status") == "Disconnected")
                {
                    e.Row.ForeColor = Color.DarkOrange;

                }

            }
        }
    }
}
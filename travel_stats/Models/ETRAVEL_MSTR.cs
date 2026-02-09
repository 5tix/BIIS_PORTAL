using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace DailyStats.Models
{
    public class ETRAVEL_MSTR
    {
        public DateTime TRAVEL_DATE { get; set; }
        public string TRAVEL_TYPE { get; set; }
        public string TRAVEL_PORT { get; set; }
        public string LAST_ACTION_TYPE { get; set; }
        public int TOTAL { get; set; }
        public int FORTOTAL { get; set; }
        public string CTRY_CITZ { get; set; }
        public string TABLE_FROM { get; set; }
        public string DB_FROM { get; set; }

       

    }

    public class StatsbyDB
    {
        public string Port { get; set; }
        public string ActionType { get; set; }
        public int sourceArr { get; set; }
        public int db018Arr { get; set; }
        public int db315Arr { get; set; }
        public int db318Arr { get; set; }
        public int db3164Arr { get; set; }


        public int sourceDep { get; set; }
        public int db018Dep { get; set; }
        public int db315Dep { get; set; }
        public int db318Dep { get; set; }
        public int db3164Dep { get; set; }

        public int DBArrivalTotal { get; set; }
        public int DBDepartureTotal { get; set; }

    }


    public class PaxStats
    {
        public string Port { get; set; }
        public string TravelType { get; set; }
        public string ActionType { get; set; }
        public int ForeignPrimaryArr { get; set; }
        public int ForeignBackupArr { get; set; }
        public int ForeignTotalArr { get; set; }
        public int FilipinoPrimaryArr { get; set; }
        public int FilipinoBackupArr { get; set; }
        public int FilipinoTotalArr { get; set; }
        public int TotalAllArr { get; set; }
        public int ForeignPrimaryDep { get; set; }
        public int ForeignBackupDep { get; set; }
        public int ForeignTotalDep { get; set; }
        public int FilipinoPrimaryDep { get; set; }
        public int FilipinoBackupDep { get; set; }
        public int FilipinoTotalDep { get; set; }
        public int TotalAllDep { get; set; }
        public int OverallTOTAL { get; set; }



    }
    public class StatsByPort
    {
        public DateTime TravelDate { get; set; }
        public string Port { get; set; }
        public int ArrivalTotal { get; set; }
        public int DepartureTotal { get; set; }
        public int TotalFlight { get; set; }
    }

    class portDB
    {
        public string PrimaryDB { get; set; }
        public string BackUpDB { get; set; }
        public string Port { get; set; }
        public string PrimaryIpAddress { get; set; }
        public string BackUpIpAddress { get; set; }


    }


    public class DBmodel
    {
        public string Port { get; set; }
        public int SRCArrivalTotal { get; set; }
        public int SRCDepartureTotal { get; set; }

        public int R18ArrivalTotal { get; set; }
        public int R18DepartureTotal { get; set; }

        public int R315ArrivalTotal { get; set; }
        public int R15DepartureTotal { get; set; }

        public int R318ArrivalTotal { get; set; }
        public int R318DepartureTotal { get; set; }

        public int R16ArrivalTotal { get; set; }
        public int R16DepartureTotal { get; set; }
        
    }

    public class ServerStatusModel
    {
        public string Port { get; set; }
        public string Status { get; set; }

    }

}
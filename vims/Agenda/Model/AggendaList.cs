using System;

namespace BIIS_PORTAL.vims.Agenda.Model
{
    public class AggendaList
    {
        public AggendaList()
        {
            expressRecpt = new AggendaORExpr();
            miscellRecpt = new AggendaORMisc();
        }
        public decimal RNUMBER { get; set; }
        public decimal FOLDER_NO { get; set; }
        public string APPLIC_ID { get; set; }
        public string APPLICANT_NAME { get; set; }
        public string NATIONALITY { get; set; }
        public string PETITIONER { get; set; }
        public string NAME_DEPENDENTS { get; set; }
        public string VISA_TYPE { get; set; }
        public DateTime VALIDITY { get; set; }
        public string HEARING_OFFICER { get; set; }
        public string OFFICE { get; set; }
        public DateTime AGENDA_DATE { get; set; }
        public DateTime DATE_IMPLEMENTED { get; set; }
        public DateTime DATEACTION { get; set; }
        public DateTime ISSUEDATE { get; set; }
        public DateTime ISSUEDBY { get; set; }
        public string AGENDA_ID { get; set; }
        public string LOCATION_ID { get; set; }
        public string PREPARED_BY { get; set; }
        public DateTime PREPARED_DATE { get; set; }
        public string PREPARED_TIME { get; set; }
        public DateTime ORDATE { get; set; }
        public DateTime BDATE { get; set; }
        public string NO_DEPENDENTS { get; set; }
        public string YRS_VALIDITY { get; set; }
        public string DEPENDENT { get; set; }
        public string GROUP_NO { get; set; }
        public string SessionType { get; set; }
    public AggendaORExpr expressRecpt { get; set; }
        public AggendaORMisc miscellRecpt { get; set; }
        
}
}
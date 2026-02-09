using System;

namespace BIIS_PORTAL.vims.Agenda.Model
{
    public class AggendaORExpr
    {
        public string APPLIC_ID { get; set; }
        public string EORNO { get; set; }
        public string EOPSNO { get; set; }
        public DateTime EORDATE { get; set; }
        public string EORTIME { get; set; }
        public string EORSTAT { get; set; }
        public decimal EORAMT { get; set; }
        public string TELLER { get; set; }
        public string PAYTYPE { get; set; }
        public string PAYTYPENO { get; set; }
        public string REMARKS { get; set; }
        public DateTime LUPDATE { get; set; }
        public string LUPD_USERID { get; set; }
        public string TRANS_ID { get; set; }
    }
}

using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class CashModel
    {
        public string PROFILE_ID { get; set; }
        public string LASTNAME { get; set; }
        public string FIRSTNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public DateTime BDATE { get; set; }
        public string GENDER { get; set; }
        public string CTRY_CITZ { get; set; }
        public string FULLNAME { get; set; }
        public DateTime DATENTRD { get; set; }
        public string USER_ID { get; set; }
        public string FULLNAME1 { get; set; }
        public string SSRN { get; set; }
    }
    public class CashProfileModel : CashModel
    {
        public string APPLIC_ID { get; set; }
        public string STATUS_CODE { get; set; }
        public string APPLIC_CODE { get; set; }
        public string TRANS_CODE { get; set; }
        public string LOCATION_CODE { get; set; }
        public DateTime DATERCVD { get; set; }
        public string TIMERCVD { get; set; }
        public string DEPENDENT { get; set; }
        public string USER_ID { get; set; }
    }
    public class Assess_ItemsModel : CashProfileModel
    {
        public string APPLIC_ID { get; set; }
        public string OPSNO { get; set; }
        public string ITEM_ID { get; set; }
        public int ITEM_QTY { get; set; }
        public float ITEM_FEE { get; set; }
    }
    public class OpsMiscModel : Assess_ItemsModel
    {
        public string APPLIC_ID { get; set; }
        public string MOPSNO { get; set; }
        public DateTime MOPSDATE { get; set; }
        public string MOPSTIME { get; set; }
        public string MOPSSTAT { get; set; }
        public string MOPSAMT { get; set; }
        public string ASSESSOR { get; set; }
        public string TRANS_ID { get; set; }
    }
    public class OpsExprModel : OpsMiscModel
    {
        public string APPLIC_ID { get; set; }
        public string EOPSNO { get; set; }
        public DateTime EOPSDATE { get; set; }
        public string EOPSTIME { get; set; }
        public string EOPSSTAT { get; set; }
        public string EOPSAMT { get; set; }
        public string ASSESSOR { get; set; }
        public string OPSNUMBERS { get; set; }
        public string ITEM_DESC { get; set; }

    }
    public class CashApplicationModel : OpsExprModel
    {
        public string CASH_CODE { get; set; }
        public string Price { get; set; }
        public string ITEM_DESC { get; set; }

    }

    public class ORMisc
    {
        public string APPLIC_ID { get; set; }
        public string EORNO { get; set; }
        public DateTime EORDATE { get; set; }
    }

    public class ORExp : ORMisc
    {
        public string MORNO { get; set; }
    }

    public class Fee : ORExp
    {
        public string ORFEE { get; set; }
        public string ITEM_DESC { get; set; }
        public string ORNUMBERS { get; set; }
        public string Price { get; set; }
    }




}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.annualreport.models
{
    public class EvaluationModel
    {
        public class GridLists
        {
            public string ID { get; set; }
            public string REF_NO { get; set; }
            public string APPTYPE { get; set; }
            public string APPTYPE_ID { get; set; }
            public string APPLICANT { get; set; }
            public string ICARD_NO { get; set; }
            public string APB { get; set; }
            public string OLTID { get; set; }
            public DateTime APPOINTMENT_DATE { get; set; }
            
            
        }

        public class GridLists_ExemtedReleased
        {
            public string ID { get; set; }
            public string ARIS_REG_ID { get; set; }
            public string OL_TRANS_ID { get; set; }
            public string REF_NO { get; set; }
            public string APPLICANT_NAME { get; set; }
            public string ICARD_NO { get; set; }
            public string OPS_BY_USERNAME { get; set; }
            public DateTime OPS_DATE { get; set; }
            public string APPTYPE_ID { get; set; }

        }

        public class GridLists_RePrintOPS
        {
            public string ID { get; set; }
            public string ARIS_REG_ID { get; set; }
            public string OL_TRANS_ID { get; set; }
            public string REF_NO { get; set; }
            public string APPLICANT_NAME { get; set; }
            public string ICARD_NO { get; set; }
            public string OPS_NO { get; set; }
            public string OPS_BY_USERNAME { get; set; }
            public DateTime OPS_DATE { get; set; }
            public string APPTYPE_ID { get; set; }

        }

        public class GridLists_PaidOR
        {
            public string ID { get; set; }
            public string ARIS_REG_ID { get; set; }
            public string OL_TRANS_ID { get; set; }
            public string REF_NO { get; set; }
            public string APPLICANT_NAME { get; set; }
            public string ICARD_NO { get; set; }
            public string OR_NO { get; set; }
            public string OR_BY_USERNAME { get; set; }
            public DateTime OR_DATE { get; set; }
            public string APPTYPE_ID { get; set; }

        }

        public class AR_Payment_List
        {
            public string YEAR { get; set; }
            public string ORNUMBER { get; set; }
            public string OFFICER { get; set; }
            public string REMARKS { get; set; }
            public string REPDATE { get; set; }
            public string STATUS_DESC { get; set; }
        }

        public class AR_Notes
        {
            public string NOTEDATE { get; set; }
            public string OFFICER { get; set; }
            public string REMARKS { get; set; }
        }

        public class OL_AppDetails
        {
            public string ID { get; set; }
            public string FULLNAME { get; set; }
            public string OTHER_NAME { get; set; }
            public DateTime DOB { get; set; }
            public string GENDER { get; set; }
            public string CIVIL_STATUS { get; set; }
            public string VISA_TYPE { get; set; }
            public string COUNTRY_CITIZENSHIP { get; set; }
        }
        public class OL_PassportDetails
        {
            public string ID { get; set; }
            public string PASSPORT_NO { get; set; }
            public DateTime DATE_ISSUED { get; set; }
            public DateTime DATE_VALID { get; set; }
            public string PLACE_ISSUED { get; set; }
        }
        public class OL_AddressInfo
        {
            public string ID { get; set; }
            public string REGION { get; set; }
            public string PROVINCE { get; set; }
            public string MUNICIPALITY { get; set; }
            public string BARANGAY { get; set; }
            public string RESIDENTIAL_ADDRESS { get; set; }
            public string ZIP_CODE { get; set; }
        }
        public class OL_SpouseInfo
        {
            public string ID { get; set; }
            public string FULLNAME { get; set; }
            public string OTHER_NAME { get; set; }
            public DateTime DOB { get; set; }
            public string GENDER { get; set; }
            public string CIVIL_STATUS { get; set; }
            public string COUNTRY_CITIZENSHIP { get; set; }
            public string PASSPORT_NO { get; set; }
            public DateTime DATE_ISSUED { get; set; }
            public string VISA_TYPE { get; set; }
            public string ACR_ICARD_NO { get; set; }
            public string ICR_NO { get; set; }
        }
        public class OL_Petitioner1
        {
            public string ID { get; set; }
            public string PETITIONER { get; set; }
            public string PETITIONER_NO { get; set; }
            public string PURPOSE { get; set; }
            public string CONTACT_NO { get; set; }
            public string REPRESENTATIVE { get; set; }
            public string PETITIONER_POSITION { get; set; }
            public string PETITIONER_ADDRESS { get; set; }
        }
        public class OL_Petitioner2
        {
            public string ID { get; set; }
            public string VISA_TYPE { get; set; }
            public string ACR_ICARD_NO { get; set; }
            public string RELATION { get; set; }
            public string FULLNAME { get; set; }
            public string OTHER_NAME { get; set; }
            public string COUNTRY_CITIZENSHIP { get; set; }
            public string POSITION { get; set; }
            public DateTime CONTRACT_EXPIRY { get; set; }
            public string MONTHLY_GROSS { get; set; }
            public string AEP_NO { get; set; }
            public DateTime EXPIRY_DATE { get; set; }
            public string ADDRESS { get; set; }
        }
        public class OL_Dependents
        {
            public string ID { get; set; }
            public string RELATION { get; set; }
            public string VISA_TYPE { get; set; }
            public string LAST_NAME { get; set; }
            public string FIRST_NAME { get; set; }
            public string OTHER_NAME { get; set; }
            public DateTime DOB { get; set; }
            public string GENDER { get; set; }
            public string CIVIL_STATUS { get; set; }
            public string COUNTRY_CITIZENSHIP { get; set; }
            public string SPOUSE_NAME { get; set; }
            public string PASSPORT_NO { get; set; }
            public DateTime DATE_ISSUED { get; set; }
            public string ACR_ICARD_NO { get; set; }
            public string ICR_NO { get; set; }
            public string EMAIL_ADDRESS { get; set; }
        }

        public class OPSResponse
        {
            public string ID { get; set; }
            public string NAME { get; set; }
            public double PRICE { get; set; }
            public int QTY { get; set; }
            public double TOTAL => PRICE * QTY;

            public string DISP => string.Format("{0} @{1} x {2} ({3})", NAME, PRICE, QTY, TOTAL);
        }

        public class PaymentVerificationLists
        {
            public string APPLIC_ID { get; set; }
            public string FULLNAME { get; set; }
            public DateTime BDATE { get; set; }
            public string CTRY_CITZ { get; set; }
            public string APPLIC_DESC { get; set; }
            public string ORNO { get; set; }
            public DateTime ORDATE { get; set; }

        }

    }
}
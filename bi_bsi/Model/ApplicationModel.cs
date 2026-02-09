using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ApplicationModel : PrincipalModel
    {
        private string evaluated_by;
        private string reviewed_by;
        private string recommended_by;
        private string approved_by;

        public string ID { get; set; }
        public string REFERENCE_NO { get; set; }
        public string REMARKS { get; set; }
        public string SERVICE_ID { get; set; }
        public string APP_STATUS_ID { get; set; }
        public string STATUS_DESC { get; set; }
        public string OPS_NO { get; set; }
        public string OR_NO { get; set; }
        public string SERVICE_NAME { get; set; }
        public string DESCRIPTION { get; set; }
        public int IS_DELETED { get; set; }
        public DateTime DATE_CREATED { get; set; }
        public string APP_ID { get; set; }
        public string APP_NOTE { get; set; }
        public string REVIEWED_BY {
            get => reviewed_by = String.IsNullOrWhiteSpace(reviewed_by) ? "Waiting Approval Action....." : reviewed_by;
            set => reviewed_by = value ?? "Waiting Approval Action.....";
        }
        public string RECOMMENDED_BY {
            get => recommended_by = String.IsNullOrWhiteSpace(recommended_by) ? "Waiting Approval Action....." : recommended_by;
            set => recommended_by = value ?? "Waiting Approval Action.....";
        }
        public string APPROVED_BY {
            get => approved_by = String.IsNullOrWhiteSpace(approved_by) ? "Waiting Approval Action....." : approved_by;
            set => approved_by = value ?? "Waiting Approval Action.....";
        }
        public string EVALUATED_BY {
            get => evaluated_by = String.IsNullOrWhiteSpace(evaluated_by) ? "Waiting Approval Action....." : evaluated_by;
            set => evaluated_by = value ?? "Waiting Approval Action.....";
        }
        public string DOCKET_NO { get; set; }
        public string SIG_ACTION { get; set; }
        public string TRANSACTION_CODE { get; set; }
        public DateTime APPOINTMENT_DATE { get; set; }
        public DateTime OFFICE_APPOINTMENT_DATE { get; set; }
    }
}
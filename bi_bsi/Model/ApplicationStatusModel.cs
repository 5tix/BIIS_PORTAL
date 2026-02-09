using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.bi_bsi.Model
{
    public class ApplicationStatusModel
    {
        const string cancelation = "100";
        const string evaluation = "3";
        const string compliance = "4";
        const string payment = "5";
        const string reviewing = "6";
        const string recommending = "7";
        const string approval = "8";
        const string releasing = "9";
        const string released = "10";

        const string reviewCancelation = "11";
        const string recommendingCancelation = "12";
        const string approvalCancelation = "13";
        const string denied = "101";

        const string recommendingDenial = "14";
        const string ApprovalDenial = "15";

        const string complianceReview = "95";
        const string complianceRecommending = "96";
        const string complianceApproval = "97";

        const string active = "98";
        const string inactive = "99";
        const string canceled = "0";

        const string disapproved = "102";

        const string complied = "16";

        const int isDeleted = 1;

        const string cancelationcompliance = "103";


        //NORMAL 
        public string ForCancelation { get => cancelation; }
        public string ForEvaluation { get => evaluation; }
        public string ForCompliance { get => compliance; }
        public string ForPayment { get => payment; }
        public string ForReviewing { get => reviewing; }
        public string ForRecommending { get => recommending; }
        public string ForApproval { get => approval; }
        public string ForReleasing { get => releasing; }
        public string Released { get => released; }
        public string Canceled { get => canceled; }

        //COMPLIANCE
        public string ComplianceReview { get => complianceReview; }
        public string ComplianceRecommending { get => complianceRecommending; }
        public string ComplianceApproval { get => complianceApproval; }

        //DECLINE
        public string DismissalRecommending { get => recommendingDenial; }
        public string DismissalApproval { get => ApprovalDenial; }

        //CANCELATION
        public string ReviewCancelation { get => reviewCancelation; }
        public string RecommendingCancelation { get => recommendingCancelation; }
        public string ApprovalCancelation { get => approvalCancelation; }
        public string Denied { get => denied; }

        //APPLICATION
        public string ApplicationActive { get => active; }
        public string ApplicationInactive { get => inactive; }

        //DISAPPROVED
        public string Disapproved { get => disapproved; }
        public string Complied { get => complied; }

        //CANCELATION COMPLIANCE
        public string CancelationCompliance { get => cancelationcompliance; }

        //IS DELETED
        public int IS_DELETED { get => isDeleted; }
    }
}
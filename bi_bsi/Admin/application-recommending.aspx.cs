using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.bi_bsi.Report;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Services;

namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class application_recommending : System.Web.UI.Page
    {
        static string LogsID;
        static ConnectionString _ConnectionString = new ConnectionString();
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _ApplicationCode = new ApplicationCode();
        static ServiceModel Services = new ServiceModel();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        private static IEnumerable<ApplicationModel> ApplicationDetails;
        private static IEnumerable<DependentModel> DependentInformation;
        private readonly IEvaluationCommand _evaluationService;
        private static string ApplicationReferenceno;
        private static int DependentCount = 0;
        private static string ServiceID;
        static string DependentID;

        public application_recommending() { 
            _evaluationService = new EvaluationService();
        }


        protected async void Page_Load(object sender, EventArgs e)
        {
            var MainGridTask = _BaseModel.GetFormalTransactionInformation(Status.ForRecommending);
            var DeclineGridTask = _BaseModel.GetFormalTransactionInformation(Status.DismissalRecommending);
            var CancelationGridTask = _BaseModel.GetFormalTransactionInformation(Status.RecommendingCancelation);
            var result = await Task.WhenAll(MainGridTask, DeclineGridTask, CancelationGridTask);


            MainGrid.DataSource = result[0];
            DeclineGird.DataSource = result[1];
            CancelationGrid.DataSource = result[2];

            //DeclineGird.DataBind();
            //MainGrid.DataBind();
            //CancelationGrid.DataBind();

            var T = new List<Task>();
            T.Add(Task.Run(() => DeclineGird.DataBind()));
            T.Add(Task.Run(() => MainGrid.DataBind()));
            T.Add(Task.Run(() => CancelationGrid.DataBind()));

            await Task.WhenAll(T);

            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "JULIUS JOHN BOLA";
            if (Session["USER_ID"] == null) Session["USER_ID"] = "SYSTEM ERROR";
        }
        protected async void ApplicationInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            if (e.Parameter.ToString() == "UPDATE") await UpdateApplicationStatus(Session["ApplicationID"].ToString());
            else if (e.Parameter.ToString() == "CANCELATION") await CancelationApplication(Session["ApplicationID"].ToString());
            else if (e.Parameter.ToString() == "DENY") await DenyApplication(Session["ApplicationID"].ToString());
            else if (e.Parameter.ToString() == "COMPLIANCE") await ComplianceApplication(Session["ApplicationID"].ToString());
            else if (e.Parameter.ToString() == "DENYDISMISSAL") await DenyDismissalApplication(Session["ApplicationID"].ToString());
            else Session["ApplicationID"] = e.Parameter.ToString();


            var MultiQuery = await _BaseModel.GetMultipleAsyncInformation(Session["ApplicationID"].ToString());
            PersonalInformationGrid.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGridshit.DataSource = MultiQuery.PrincipalInformation;
            ApplicationTopDetails.DataSource = MultiQuery.ApplicationInformation;
            foreach (var x in MultiQuery.ApplicationInformation)
            {
                if (x.SERVICE_ID == Services.Dependent)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Dependent)";
                if (x.SERVICE_ID == Services.Principal)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Principal)";
            }
            PersonalLayout.DataSource = MultiQuery.ApplicationInformation;
            PersonalInformationGridshit.DataBind();
            PersonalInformationGrid.DataBind();
            ApplicationTopDetails.DataBind();
            PersonalLayout.DataBind();
            DependentProfile.DataBind();
            PrincipalDocuments.DataBind();
            CompliedGrid.DataBind();


            DependentCount = await Task.Run(() => _ApplicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting()));
            dependentCallback.Value = DependentCount <= 0 ? "noDependent" : "Dependent";
            var Lastupdate = await _BaseModel.GetLastUpdatedDate(Session["ApplicationID"].ToString());
            if (Lastupdate != DateTime.MinValue)
                ASPxLabel15.Text = Convert.ToDateTime(Lastupdate).ToString("MMMM dd, yyyy hh:mm:ss tt");


            ApplicationDetails = MultiQuery.ApplicationInformation;
            foreach (var x in ApplicationDetails)
            {
                Evalhidden.Value = x.EVALUATED_BY;
                Revhidden.Value = x.REVIEWED_BY;
                Rechidden.Value = x.RECOMMENDED_BY;
                Apphidden.Value = x.APPROVED_BY;
            }

        }

        protected async void PrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            Session["PrincipalID"] = principalTxt.Text;
            PrincipalDocuments.DataSource = await _BaseModel.GetDocumentInformation(principalTxt.Text);
        }

        protected async void DependentProfile_DataBinding(object sender, EventArgs e)
        {
            DependentInformation = await _BaseModel.GetDependentInformation(principalTxt.Text);
            DependentProfile.DataSource = DependentInformation;
        }

        protected void DependentDocument_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            DependentProfile.DataSource = Task.Run(async () => await _BaseModel.GetDependentDocumentInformation(applicantId)).GetAwaiter().GetResult();
        }
        private async Task ComplianceApplication(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateComplianceApplication(ApplicationID, Status.ForCompliance, txtComplianceContent.Text,"RECOMMENDING");
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("RECOMMENDING COMPLIANCE"));

            await Task.WhenAll(Update , action);

        }
        private async Task DenyDismissalApplication(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateApprovalAppication(ApplicationUpdate(ApplicationID, Status.ForReviewing));
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("DISMISS APPLICATION DISAPPROVAL"));

            await Task.WhenAll(Update , action);
        }
        private async Task DenyApplication(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateRecommendingAppication(ApplicationUpdate(ApplicationID, Status.DismissalApproval));
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("RECOMMENDING DISMISSAL"));

            await Task.WhenAll(Update , action);
        }

        private async Task CancelationApplication(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateRecommendingAppication(ApplicationUpdate(ApplicationID, Status.ApprovalCancelation));
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("RECOMMENDING CANCELATION"));

            await Task.WhenAll(Update , action);
        }
        async Task UpdateApplicationStatus(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateRecommendingAppication(ApplicationUpdate(ApplicationID, Status.ForApproval));
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("RECOMMENDING APPROVAL"));

            await Task.WhenAll(Update, action);
        }


        ApplicationActionModel ApplicationAction(string action)
        {
            var Action = new ApplicationActionModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                IP_ADDRESS = _BaseModel.GetIPAddress(),
                USER_ID = Session["USER_ID"].ToString(),
                ACT_TAKEN = action
            };
            return Action;
        }
        UpdateApplicationInformation ApplicationUpdate(string ApplicationID,string status)
        {
            var update = new UpdateApplicationInformation()
            {
                ID = ApplicationID,
                APP_ID = ApplicationID,
                APP_STATUS_ID = status,
                STATUS_ID = status,
                RECOMMENDED_BY = Session["FULLNAME"].ToString(),
            };
            return update;
        }
        protected void AliasGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            if (Session["ApplicationID"] != null)
                Session["APP_ID"] = Session["ApplicationID"].ToString();
        }

        protected async void CompliedGrid_DataBinding(object sender, EventArgs e)
        {
            CompliedGrid.DataSource = await _BaseModel.GetDocumentCompliedInformation(principalTxt.Text);
        }

        protected void CompliedGridDependent_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            DependentProfile.DataSource = Task.Run(async () => await _BaseModel.GetDependentDocumentInformationCompliance(applicantId)).GetAwaiter().GetResult();
        }
        protected void DocumentPrintCallbackPanel_Callback(object sender, CallbackEventArgsBase e)
        {
            PrintDependentDocuments.DataBind();
            PrintPrincipalDocuments.DataBind();
        }

        protected void PrintPrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            PrintPrincipalDocuments.DataSource = Task.Run(async () => await _BaseModel.GetPrincipalInformation(Session["ApplicationID"].ToString())).GetAwaiter().GetResult();
        }

        protected void PrintDependentDocuments_DataBinding(object sender, EventArgs e)
        {
            PrintDependentDocuments.DataSource = Task.Run(async () => await _BaseModel.GetDependentInformation(principalTxt.Text)).GetAwaiter().GetResult();
        }

        protected async void ViewGridCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            LogsID = e.Parameter.ToString();
            ASPxGridView1.DataBind();
        }

        protected async void ASPxGridView1_DataBinding(object sender, EventArgs e)
        {
            ASPxGridView1.DataSource = await _BaseModel.GetApplicationView(LogsID);
        }

        protected async void commentRefresh_Callback(object sender, CallbackEventArgsBase e)
        {
            ApplicationReferenceno = e.Parameter.ToString();
            CommentList.DataBind();
        }
        protected async void CommentList_DataBinding(object sender, EventArgs e)
        {
            try
            {
                var x = await _BaseModel.GetApplicationAction(ApplicationReferenceno);
                foreach (var a in x)
                    a.ACTION_DATE = a.ACT_DATE.ToString("MM/dd/yyyy hh:mm tt");

                CommentList.DataSource = x;
            }
            catch (Exception ex)
            {
                CommentList.DataSource = new List<ApplicationActionModel>();
            }
        }

        protected async void dependentInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            DependentID = e.Parameter.ToString();
            var res = await _evaluationService.GetDependentInformation(DependentID);
            DependentPersonalInformation.DataSource = res;
            DependentPersonalInformation.DataBind();
            DependentStatusInformation.DataSource = res;
            DependentStatusInformation.DataBind();
            UpdateDependentDocument.DataBind();
            CompliedGridDependent.DataBind();
        }

        protected async void UpdateDependentDocument_DataBinding(object sender, EventArgs e)
        {
            UpdateDependentDocument.DataSource = await _BaseModel.GetDependentDocumentInformation(DependentID);

        }

        protected async void CompliedGridDependent_DataBinding(object sender, EventArgs e)
        {
            CompliedGridDependent.DataSource = await _BaseModel.GetDependentDocumentInformationCompliance(DependentID);
        }
    }
}
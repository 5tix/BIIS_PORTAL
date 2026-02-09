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
    public partial class application_reviewing : System.Web.UI.Page
    {
        static string LogsID;
        static string DependentID;
        static ConnectionString _ConnectionString = new ConnectionString();
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _ApplicationCode = new ApplicationCode();
        static ServiceModel Services = new ServiceModel();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        private readonly IEvaluationCommand _evaluationService;
        private static IEnumerable<ApplicationModel> ApplicationDetails;
        private static IEnumerable<DependentModel> DependentInformation;
        private static string ApplicationReferenceno;
        private static int DependentCount = 0;
        private static string ServiceID;

        public application_reviewing() {
            _evaluationService = new EvaluationService();
        }
        protected async void Page_Load(object sender, EventArgs e)
        {

            var CancelationGridTask = _BaseModel.GetFormalTransactionInformation(Status.ReviewCancelation);
            var MainGridTask = _BaseModel.GetFormalTransactionInformation(Status.ForReviewing);
            var result = await Task.WhenAll(CancelationGridTask, MainGridTask);
            foreach (var apps in result[1])
            {
                var draftDate = await _ApplicationCode.GetFileOrderDraftDate(apps.ID);
                if (draftDate == 0)
                    result[1] = result[1].Where(u => u.ID != apps.ID);
            }
            MainGrid.DataSource = result[1];
            CancelationGrid.DataSource = result[0];

            var T = new List<Task>();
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
            else Session["ApplicationID"] = e.Parameter.ToString();

            var MultiQuery = await _BaseModel.GetMultipleAsyncInformation(Session["ApplicationID"].ToString());
            PersonalInformationGrid.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGrid.DataBind();
            PersonalInformationGridshit.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGridshit.DataBind();
            ApplicationTopDetails.DataSource = MultiQuery.ApplicationInformation;
            ApplicationTopDetails.DataBind();
          
            foreach (var x in MultiQuery.ApplicationInformation)
            {
                if (x.SERVICE_ID == Services.Dependent)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Dependent)";
                if (x.SERVICE_ID == Services.Principal)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Principal)";
            }
            PersonalLayout.DataSource = MultiQuery.ApplicationInformation;
            PersonalLayout.DataBind();
            DependentProfile.DataBind();
            PrincipalDocuments.DataBind();
            CompliedGrid.DataBind();

            DependentCount = await _ApplicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting());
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
        private async Task ComplianceApplication(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateComplianceApplication(ApplicationID, Status.ForCompliance, txtComplianceContent.Text, "REVIEWING");
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("REVIEWING COMPLIANCE"));

            await Task.WhenAll(Update , action);
        }
        private async Task DenyApplication(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateReviewApplication(ApplicationID, Status.DismissalRecommending, Session["FULLNAME"].ToString());
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("REVIEWING DISMISSAL"));

            await Task.WhenAll(Update , action);
        }
        private async Task CancelationApplication(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateReviewApplication(ApplicationID, Status.RecommendingCancelation, Session["FULLNAME"].ToString());
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("REVIEWING CANCELATION"));

            await Task.WhenAll(Update, action); 
        }
        async Task UpdateApplicationStatus(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForRecommending, Session["FULLNAME"].ToString());
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("REVIEWING APPROVAL"));

            await Task.WhenAll(Update, action);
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

        protected async void ViewGridCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            LogsID = e.Parameter.ToString();
            ASPxGridView1.DataBind();
        }

        protected async void ASPxGridView1_DataBinding(object sender, EventArgs e)
        {
            ASPxGridView1.DataSource = await _BaseModel.GetApplicationView(LogsID);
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

    }
}
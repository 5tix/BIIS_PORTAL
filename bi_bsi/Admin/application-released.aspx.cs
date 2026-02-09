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
    public partial class application_released : System.Web.UI.Page
    {
        static string LogsID;
        static string DependentID;
        static ConnectionString _ConnectionString = new ConnectionString();
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _ApplicationCode = new ApplicationCode();
        static ServiceModel Services = new ServiceModel();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        private static IEnumerable<ApplicationModel> ApplicationDetails;
        private readonly IEvaluationCommand _evaluationService;
        private static string ApplicationReferenceno;
        private static int DependentCount = 0;
        private static string ServiceID;

        public application_released()
        {
            _evaluationService = new EvaluationService();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            var MainGridTask = _BaseModel.GetTransactionForReleasing(Status.ForReleasing);
            var ReleasingGrid = _BaseModel.GetFormalTransactionInformation(Status.Released);
            var result = await Task.WhenAll(MainGridTask, ReleasingGrid);

            MainGrid.DataSource = result[0];
            ReleasedGrid.DataSource = result[1];
            //MainGrid.DataBind();
            //ReleasedGrid.DataBind();

            var T = new List<Task>();
            T.Add(Task.Run(() => MainGrid.DataBind()));
            T.Add(Task.Run(() => ReleasedGrid.DataBind()));

            await Task.WhenAll(T);


            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "SYSTEM ERROR";
            if (Session["USER_ID"] == null) Session["USER_ID"] = "SYSTEM ERROR";
        }
        protected async void ApplicationInformationCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (e.Parameter.ToString() == "UPDATE") await UpdateApplicationStatus(Session["ApplicationID"].ToString());
            else Session["ApplicationID"] = e.Parameter.ToString();

            var MultiQuery = await _BaseModel.GetMultipleAsyncInformation(Session["ApplicationID"].ToString());
            PersonalInformationGrid.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGrid.DataBind();
            PersonalInformationGridshit.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGridshit.DataBind();
            ApplicationTopDetails.DataSource = MultiQuery.ApplicationInformation;
            ApplicationTopDetails.DataBind();
            PersonalLayout.DataSource = MultiQuery.ApplicationInformation;
            PersonalLayout.DataBind();
            DependentProfile.DataBind();
            PrincipalDocuments.DataBind();


            ASPxLabel24.Text = ASPxLabel24.Text != DateTime.MinValue.ToString() ? Convert.ToDateTime(ASPxLabel24.Text).ToString("MMMM dd, yyyy hh:mm:ss tt") : "";
            DependentCount = await Task.Run(() => _ApplicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting()));
            dependentCallback.Value = DependentCount <= 0 ? "noDependent" : "Dependent";

            ApplicationDetails = MultiQuery.ApplicationInformation;
            foreach (var x in ApplicationDetails)
            {
                Evalhidden.Value = x.EVALUATED_BY;
                Revhidden.Value = x.REVIEWED_BY;
                Rechidden.Value = x.RECOMMENDED_BY;
                Apphidden.Value = x.APPROVED_BY;
            }
        }

        async Task UpdateApplicationStatus(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateReleasingAppication(ApplicationID, Status.Released, Session["FULLNAME"].ToString());
            var action =  _BaseModel.InsertApplicationAction(ApplicationAction("RELEASE"));

            await Task.WhenAll(Update, action);

        }

        protected async void PrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            Session["PrincipalID"] = principalTxt.Text;
            PrincipalDocuments.DataSource = await _BaseModel.GetDocumentInformation(principalTxt.Text);
        }

        protected async void DependentProfile_DataBinding(object sender, EventArgs e)
        {
            DependentProfile.DataSource = await _BaseModel.GetDependentInformation(principalTxt.Text);
        }

        protected void DependentDocument_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            DependentProfile.DataSource = Task.Run(async () => await _BaseModel.GetDependentDocumentInformation(applicantId)).GetAwaiter().GetResult();
        }

        protected void PrintPrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            PrintPrincipalDocuments.DataSource = Task.Run(async () => await _BaseModel.GetPrincipalInformation(Session["ApplicationID"].ToString())).GetAwaiter().GetResult();
        }

        protected void DocumentPrintCallbackPanel_Callback(object sender, CallbackEventArgsBase e)
        {
            PrintDependentDocuments.DataBind();
            PrintPrincipalDocuments.DataBind();
        }

        protected void PrintDependentDocuments_DataBinding(object sender, EventArgs e)
        {
            PrintDependentDocuments.DataSource = Task.Run(async () => await _BaseModel.GetDependentInformation(principalTxt.Text)).GetAwaiter().GetResult();
        }

        protected void AliasGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            if (Session["ApplicationID"] != null)
                Session["APP_ID"] = Session["ApplicationID"].ToString();
        }

        protected void CompliedGridDependent_BeforePerformDataSelect(object sender, EventArgs e)
        {

            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            DependentProfile.DataSource = Task.Run(async () => await _BaseModel.GetDependentDocumentInformationCompliance(applicantId)).GetAwaiter().GetResult();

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


    }
}
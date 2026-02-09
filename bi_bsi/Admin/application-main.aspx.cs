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
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Net.Http;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using System.Threading;
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Services;

namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class application_main : System.Web.UI.Page
    {
        static string LogsID;
        static string DependentID;
        static BaseModel _baseModel;
        static ApplicationCode _applicationCode;
        static ApplicationStatusModel _status;
        static ServiceModel Services = new ServiceModel();
        private static IEnumerable<ApplicationModel> ApplicationDetails;
        private readonly IEvaluationCommand _evaluationService;
        private static string ApplicationReferenceno;
        private static int DependentCount = 0;
        public application_main()
        {
            _baseModel = new BaseModel();
            _applicationCode = new ApplicationCode();
            _status = new ApplicationStatusModel();
            _evaluationService = new EvaluationService();
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected async void Page_Init(object sender, EventArgs e)
        {
            MainGrid.DataBind();

            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "SYSTEM ERROR";
            if (Session["USER_ID"] == null) Session["USER_ID"] = "SYSTEM ERROR";
        }
        protected async void ApplicationInformationCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            PrincipalModel infoModel = new PrincipalModel();
            Session["ApplicationID"] = e.Parameter.ToString();

            //PAGE BINDING
            var MultiQuery = await _baseModel.GetMultipleAsyncInformation(Session["ApplicationID"].ToString());

            //foreach (var info in MultiQuery.PrincipalInformation)
            //{
            //    infoModel.FIRST_NAME = info.FIRST_NAME;
            //    infoModel.LAST_NAME = info.LAST_NAME;
            //    infoModel.MIDDLE_NAME = info.MIDDLE_NAME;
            //    infoModel.DOB = info.DOB;
            //    infoModel.PASSPORT_NO = info.PASSPORT_NO;
            //    infoModel.GENDER = info.GENDER;
            //}

            //iCardInformation.DataSource = await _baseModel.GetApplicationAsync(infoModel);
            PersonalInformationGrid.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGridshit.DataSource = MultiQuery.PrincipalInformation;
            ApplicationTopDetails.DataSource = MultiQuery.ApplicationInformation;


            foreach (var x in MultiQuery.ApplicationInformation) {
                if (x.STATUS_DESC.Equals("FOR REVIEWING")) {
                    var receivedDate = _applicationCode.GetFileReceiveDate(Session["ApplicationID"].ToString());
                    var draftDate = _applicationCode.GetFileOrderDraftDate(Session["ApplicationID"].ToString());
                    var result = await Task.WhenAll(receivedDate, draftDate);
                    if (result[0] == 0)
                        foreach (var apps in MultiQuery.ApplicationInformation)
                            if (apps.STATUS_DESC == "FOR REVIEWING")
                                apps.STATUS_DESC = "FOR RECEIVING";

                    if (result[1] == 0)
                        foreach (var apps in MultiQuery.ApplicationInformation)
                            if (apps.STATUS_DESC == "FOR REVIEWING")
                                apps.STATUS_DESC = "FOR DRAFTING";
                }
            }
            ASPxFormLayout8.DataSource = MultiQuery.ApplicationInformation;
            foreach (var x in MultiQuery.ApplicationInformation)
            {
                if (x.SERVICE_ID == Services.Dependent)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Dependent)";
                if (x.SERVICE_ID == Services.Principal)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Principal)";
            }
            PersonalLayout.DataSource = MultiQuery.ApplicationInformation;

            var T = new List<Task>();
            T.Add(Task.Run(() => PersonalInformationGrid.DataBind()));
            T.Add(Task.Run(() => PersonalInformationGridshit.DataBind()));
            T.Add(Task.Run(() => ApplicationTopDetails.DataBind()));
            T.Add(Task.Run(() => PersonalLayout.DataBind()));
            T.Add(Task.Run(() => ASPxFormLayout8.DataBind()));
            T.Add(Task.Run(() => DependentProfile.DataBind()));
            T.Add(Task.Run(() => PrincipalDocuments.DataBind()));
            T.Add(Task.Run(() => iCardInformation.DataBind()));
            await Task.WhenAll(T);



            //PAGE CONDITION
            ASPxLabel24.Text = ASPxLabel24.Text != DateTime.MinValue.ToString() ? Convert.ToDateTime(ASPxLabel24.Text).ToString("MMMM dd, yyyy hh:mm:ss tt") : "";
            DependentCount = await Task.Run(() => _applicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting()));
            dependentCallback.Value = DependentCount <= 0 ? "noDependent" : "Dependent";
            var PreferedD = await _baseModel.GetClientPreferedDate(Session["ApplicationID"].ToString());
            PreferedDate.Value = PreferedD.ToString("MMMM dd, yyyy hh:mm:ss tt");


            ApplicationDetails = MultiQuery.ApplicationInformation;
            foreach (var x in ApplicationDetails)
            {
                Evalhidden.Value = x.EVALUATED_BY;
                Revhidden.Value = x.REVIEWED_BY;
                Rechidden.Value = x.RECOMMENDED_BY;
                Apphidden.Value = x.APPROVED_BY;
            }
        }
        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            var applicationReviewing = await _baseModel.GetAllTransactionInformation();
            foreach (var apps in applicationReviewing)
            {
                if (apps.STATUS_DESC != "FOR REVIEWING")
                    continue;

                var receivedDate = _applicationCode.GetFileReceiveDate(apps.ID);
                var draftDate = _applicationCode.GetFileOrderDraftDate(apps.ID);
                var result = await Task.WhenAll(receivedDate, draftDate);

                if (result[0] == 0 && result[1] == 0)
                    apps.STATUS_DESC = "FOR RECEIVING";
                else if (result[1] == 0)
                    apps.STATUS_DESC = "FOR DRAFTING";
                else
                    apps.STATUS_DESC = "FOR REVIEWING";
            }

            MainGrid.DataSource = applicationReviewing;
        }

        protected async void DependentProfile_DataBinding(object sender, EventArgs e)
        {
            DependentProfile.DataSource = await _baseModel.GetDependentInformation(principalTxt.Text);
        }

        protected void DependentDocument_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            DependentProfile.DataSource = Task.Run(async () => await _baseModel.GetDependentDocumentInformation(applicantId)).GetAwaiter().GetResult();
        }

        protected async void PrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            Session["PrincipalID"] = principalTxt.Text;
            PrincipalDocuments.DataSource = await _baseModel.GetDocumentInformation(principalTxt.Text);
        }

        protected async void CompliedGrid_DataBinding(object sender, EventArgs e)
        {
            CompliedGrid.DataSource = await _baseModel.GetDocumentCompliedInformation(principalTxt.Text);
        }

        protected async void iCardInformation_DataBinding(object sender, EventArgs e)
        {
            //iCardInformation.DataSource = await _baseModel.GetApplicationAsync(Session["IcardAPIList"] as PrincipalModel);
        }

        protected void iCardInformationDependent_BeforePerformDataSelect(object sender, EventArgs e)
        {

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
                var x = await _baseModel.GetApplicationAction(ApplicationReferenceno);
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
            ASPxGridView1.DataSource = await _baseModel.GetApplicationView(LogsID);
        }
        protected void AliasGrid_BeforePerformDataSelect(object sender, EventArgs e)
        {
            if (Session["ApplicationID"] != null)
                Session["APP_ID"] = Session["ApplicationID"].ToString();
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
            UpdateDependentDocument.DataSource = await _baseModel.GetDependentDocumentInformation(DependentID);

        }

        protected async void CompliedGridDependent_DataBinding(object sender, EventArgs e)
        {
            CompliedGridDependent.DataSource = await _baseModel.GetDependentDocumentInformationCompliance(DependentID);
        }
    }
}
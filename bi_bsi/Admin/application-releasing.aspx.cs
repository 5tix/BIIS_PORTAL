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
    public partial class application_releasing : System.Web.UI.Page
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
        private static string DependentID;

        public application_releasing() { 
            _evaluationService = new EvaluationService();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
        }
        protected async void Page_Init(object sender, EventArgs e)
        {
            MainGrid.DataSource = await _BaseModel.GetTransactionForOathTaking(Status.ForReleasing);
            MainGrid.DataBind();
            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "JULIUS JOHN BOLA";
            if (Session["USER_ID"] == null) Session["USER_ID"] = "SYSTEM ERROR";
        }
        protected async void ApplicationInformationCallback_Callback(object sender, CallbackEventArgsBase e)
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

            foreach (var x in MultiQuery.ApplicationInformation)
            {
                if (x.SERVICE_ID == Services.Dependent)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Dependent)";
                if (x.SERVICE_ID == Services.Principal)
                    x.SERVICE_NAME = "Petition for Reacquition/Retention of Philippine Citizenship (Principal)";
            }
            ApplicationDetails = MultiQuery.ApplicationInformation;
            PersonalLayout.DataSource = MultiQuery.ApplicationInformation;
            PersonalLayout.DataBind();
            DependentProfile.DataBind();
            PrincipalDocuments.DataBind();
            CompliedGrid.DataBind();

            ASPxLabel24.Text = ASPxLabel24.Text != DateTime.MinValue.ToString() ? Convert.ToDateTime(ASPxLabel24.Text).ToString("MMMM dd, yyyy hh:mm:ss tt") : "";
            DependentCount = await _ApplicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting());
            dependentCallback.Value = DependentCount <= 0 ? "noDependent" : "Dependent";
            var Lastupdate = await _BaseModel.GetLastUpdatedDate(Session["ApplicationID"].ToString());
            if (Lastupdate != DateTime.MinValue)
                ASPxLabel4.Text = Convert.ToDateTime(Lastupdate).ToString("MMMM dd, yyyy hh:mm:ss tt");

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
            DependentProfile.DataSource = await _BaseModel.GetDependentInformation(principalTxt.Text);
        }
        protected void DependentDocument_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            DependentProfile.DataSource = Task.Run(async () => await _BaseModel.GetDependentDocumentInformation(applicantId)).GetAwaiter().GetResult();
        }
        async Task UpdateApplicationStatus(string ApplicationID)
        {
            var T = new List<Task>();
            var AppointmentInformation = await UpdateAppointement();
            T.Add(_ApplicationCode.UpdateOathDateReleasingAsync(ApplicationID, Session["FULLNAME"].ToString(), AppointmentID.Value, AppointmentInformation));
            T.Add(_BaseModel.InsertApplicationAction(ApplicationAction("SET OATH DATE")));
            T.Add(_BaseModel.InsertApplicationTransaction(AppointmentInformation));
            var appsTask = Task.WhenAll(T);
            await appsTask;
            if (appsTask.Status == TaskStatus.RanToCompletion || appsTask.Status == TaskStatus.Running)
                await Task.Run(() =>
                {
                    _ApplicationCode.SendReleasedInformation(Session["ApplicationID"].ToString());
                });
            isAppointmentExisting.Value = "1";
        }
        protected void PrintPrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            PrintPrincipalDocuments.DataSource = Task.Run(async () => await _BaseModel.GetPrincipalInformation(Session["ApplicationID"].ToString())).GetAwaiter().GetResult();
        }
        protected void PrintDependentDocuments_DataBinding(object sender, EventArgs e)
        {
            PrintDependentDocuments.DataSource = Task.Run(async () => await _BaseModel.GetDependentInformation(principalTxt.Text)).GetAwaiter().GetResult();
        }
        protected void DocumentPrintCallbackPanel_Callback(object sender, CallbackEventArgsBase e)
        {
            PrintDependentDocuments.DataBind();
            PrintPrincipalDocuments.DataBind();
        }
        [WebMethod]
        public static string GetOfficeAppointments()
        {
            var js = new JavaScriptSerializer();
            return js.Serialize(_BaseModel.GetOfficeAppointmentAsync().GetAwaiter().GetResult());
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
        async Task<UpdateAppointmentModel> UpdateAppointement()
        {
            var appointment = new UpdateAppointmentModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                APPOINTMENT_DATE = await _BaseModel.GetClientOfficeAppointmentDate(AppointmentID.Value),
            };
            return appointment;
        }
        protected async void saveInformationCallback_Callback(object source, CallbackEventArgs e)
        {
            var ApplicationID = e.Parameter.ToString();
            await _ApplicationCode.UpdateReleasingInformation(FileInformation(ID: ApplicationID), ApplicationAction(action: "UPDATE APPLICATION INFORMATION"));
        }
        FileInformationModel FileInformation(string ID)
        {
            var file = new FileInformationModel
            {
                APP_ID = ID,
                CRR_NO = txtcrrno.Text,
                DOCKET_NO = txtPetitionNo.Text
            };
            return file;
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
            DependentID = Convert.ToString(e.Parameter);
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
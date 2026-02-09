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
using System.Xml.Serialization;
using System.Xml;
using System.Text;
using System.Management;
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Services;

namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class applications_receiving : System.Web.UI.Page
    {
        static ConnectionString _connectionString = new ConnectionString();
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _ApplicationCode = new ApplicationCode();
        static ServiceModel Services = new ServiceModel();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        private static IEnumerable<ApplicationModel> ApplicationDetails;
        private static IEnumerable<DependentModel> DependentInformation;
        private static IEvaluationCommand _evaluationService;
        private static int DependentCount = 0;
        private static string ServiceID;
        private static string DependentID;
        private static string ApplicationReferenceno;
        static string LogsID;
        static Boolean clear = false;

        public applications_receiving()
        {
            _evaluationService = new EvaluationService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected async void Page_Init(object sender, EventArgs e)
        {
            var applications = await _BaseModel.GetTransactionForFileReceivingAsync(Status.ForReviewing);

            foreach (var apps in applications)
            {
                var receivedDate = _ApplicationCode.GetFileReceiveDate(apps.ID);
                var draftDate = _ApplicationCode.GetFileOrderDraftDate(apps.ID);
                var result = await Task.WhenAll(receivedDate, draftDate);


                if (result[0] == 0 && result[1] == 0)
                    apps.STATUS_DESC = "FOR RECEIVING";
                else if (result[1] == 0)
                    apps.STATUS_DESC = "FOR DRAFTING";
            }
            MainGrid.DataSource = applications;
            MainGrid.DataBind();

            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "JULIUS JOHN BOLA";
            if (Session["USER_ID"] == null) Session["USER_ID"] = "SYSTEM ERROR";

        }

        protected async void ApplicationInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            if (e.Parameter.ToString() == "RECEIVE") await UpdateApplicationStatus(Session["ApplicationID"].ToString(), e.Parameter.ToString());
            else if (e.Parameter.ToString() == "DRAFT") await UpdateApplicationStatus(Session["ApplicationID"].ToString(), e.Parameter.ToString());
            else if (e.Parameter.ToString() == "COMPLIANCE") await ComplianceApplication(Session["ApplicationID"].ToString());
            else Session["ApplicationID"] = e.Parameter.ToString();

            var MultiQuery = await _BaseModel.GetMultipleAsyncInformation(Session["ApplicationID"].ToString());
            PersonalInformationGrid.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGrid.DataBind();
            PersonalInformationGridshit.DataSource = MultiQuery.PrincipalInformation;
            PersonalInformationGridshit.DataBind();
            ApplicationTopDetails.DataSource = MultiQuery.ApplicationInformation;
            ApplicationTopDetails.DataBind();
            ProfileImage.ContentBytes = await _BaseModel.GetImageProfileAsync(Session["ApplicationID"].ToString());
            //
            var receivedDate = _ApplicationCode.GetFileReceiveDate(Session["ApplicationID"].ToString());
            var draftDate = _ApplicationCode.GetFileOrderDraftDate(Session["ApplicationID"].ToString());
            var result = await Task.WhenAll(receivedDate, draftDate);
            if (result[0] == 0)
                foreach (var apps in MultiQuery.ApplicationInformation)
                    if (apps.STATUS_DESC == "FOR REVIEWING")
                        apps.STATUS_DESC = "FOR RECEIVING";

            if (result[1] == 0)
                foreach (var apps in MultiQuery.ApplicationInformation)
                    if (apps.STATUS_DESC == "FOR REVIEWING")
                        apps.STATUS_DESC = "FOR DRAFTING";
            //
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
            DependentCount = await Task.Run(() => _ApplicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting()));
            dependentCallback.Value = DependentCount <= 0 ? "noDependent" : "Dependent";
            var Lastupdate = await _BaseModel.GetLastUpdatedDate(Session["ApplicationID"].ToString());
            if (Lastupdate != DateTime.MinValue)
                ASPxLabel10.Text = Convert.ToDateTime(Lastupdate).ToString("MMMM dd, yyyy hh:mm:ss tt");


            foreach (var x in ApplicationDetails)
            {
                Evalhidden.Value = x.EVALUATED_BY;
                Revhidden.Value = x.REVIEWED_BY;
                Rechidden.Value = x.RECOMMENDED_BY;
                Apphidden.Value = x.APPROVED_BY;
            }
        }
        async Task UpdateApplicationStatus(string ApplicationID, string Command)
        {
            if (Command == "RECEIVE")
            {
                var Update = _ApplicationCode.UpdateFileReceiveDateAsync(ApplicationID, Session["FULLNAME"].ToString());
                var action = _BaseModel.InsertApplicationAction(ApplicationAction("DOCUMENT RECEIVED"));

                await Task.WhenAll(Update, action);
            }
            if (Command == "DRAFT")
            {
                var Update = _ApplicationCode.UpdateFileDraftDateAsync(ApplicationID, Session["FULLNAME"].ToString());
                var action = _BaseModel.InsertApplicationAction(ApplicationAction("DOCUMENT DRAFTED"));

                await Task.WhenAll(Update, action);
            }
        }
        async Task ComplianceApplication(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateComplianceApplication(ApplicationID: ApplicationID, Status.ForCompliance, txtComplianceContent.Text, Action: "RECEIVING") ;
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("RECEIVING COMPLIANCE"));

            await Task.WhenAll(Update, action);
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

        protected async void DocumentPrintCallbackPanel_Callback(object sender, CallbackEventArgsBase e)
        {
            clear = true;
            var T = new List<Task>();
            T.Add(Task.Run(() => exportName.DataBind()));
            T.Add(Task.Run(() => ExportPersonalInformation.DataBind()));
            T.Add(Task.Run(() => ExportInformation1.DataBind()));
            T.Add(Task.Run(() => ASPxFormLayout5.DataBind()));
            await Task.WhenAll(T);
            clear = false;
        }
        async Task LoadExportInformation(string ApplicationID)
        {
            var export1 = await _BaseModel.ExportModelMultiQueryAsync(ApplicationID, Session["ApplicationID"].ToString());
            var vimsnumberlist = await _BaseModel.GetFeeAsync(await _BaseModel.GetCashCode(ApplicationID));
            var parentsinfor = await _BaseModel.GetPrentsinfoModel(ApplicationID);

            var a = export1.PrincipalInformation.Concat(export1.ApplicationInformation);
            Session["PrincipalInfo"] = export1.ApplicationInformation;
            Session["PrincipalExport"] = export1.PrincipalInformation;

            Session["PrincipalOR"] = vimsnumberlist;
            Session["Parentinfo"] = parentsinfor;
            var TaskBinding = new List<Task>();
            TaskBinding.Add(Task.Run(() => ASPxFormLayout5.DataBind()));
            TaskBinding.Add(Task.Run(() => gridReceipt.DataBind()));
            TaskBinding.Add(Task.Run(() => ExportInformation1.DataBind()));
            TaskBinding.Add(Task.Run(() => ExportPersonalInformation.DataBind()));
            await Task.WhenAll(TaskBinding);
        }

        protected async void exportName_DataBinding(object sender, EventArgs e)
        {
            var rawInformation = await _BaseModel.GetClientsNameInformationAsync(Session["ApplicationID"].ToString());

            foreach (var a in rawInformation)
                a.PETITION = await _BaseModel.isPrincipalorDependentAsync(a.ID) > 0 ? "PRINCIPAL" : "DEPENDENT";

            exportName.DataSource = rawInformation;
        }

        protected async void ExportInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            var personID = e.Parameter.ToString();
            await LoadExportInformation(personID);
        }

        protected void ExportPersonalInformation_DataBinding(object sender, EventArgs e)
        {
            ExportPersonalInformation.DataSource = clear ? new List<ApplicationModel>() : Session["PrincipalInfo"] as List<ApplicationModel>;
        }

        protected void ExportInformation1_DataBinding(object sender, EventArgs e)
        {
            ExportInformation1.DataSource = clear ? new List<ApplicationModel>() : Session["PrincipalExport"] as List<ApplicationModel>;
        }

        protected async void gridReceipt_DataBinding(object sender, EventArgs e)
        {
            gridReceipt.DataSource = clear ? new List<Fee>() : Session["PrincipalOR"] as List<Fee>;
        }

        protected void gridReceipt_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "ITEM_DESC")
                e.Cell.Text = e.GetValue("ORNUMBERS").ToString().Contains("E") ? "EXPRESS" : "MISCELLANEOUS";
            if (e.DataColumn.FieldName == "Price")
                e.Cell.Text = e.GetValue("ORNUMBERS").ToString().Contains("E") ? "₱ 500.00" : "₱ 1260.00";
        }
        protected async void ASPxFormLayout5_DataBinding(object sender, EventArgs e)
        {
            ASPxFormLayout5.DataSource = clear ? new List<PrincipalModel>() : Session["Parentinfo"] as List<PrincipalModel>;
        }

        protected async void ExportCallback_Callback(object source, CallbackEventArgs e)
        {
            try{
                Session["ExportDocumentInformation"] = await documentExportInformation();
            }
            catch (Exception ex) { 
            
            }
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

        #region ClassModelData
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

        async Task<IEnumerable<DocumentExportModel>> documentExportInformation()
        {
            var ORList = Session["PrincipalOR"] as List<Fee>;
            var alias = await _ApplicationCode.GetPrincipalAliasInformation(Session["ApplicationID"].ToString());
            string AliasAKA = null;
            if (alias != null)
                foreach (var name in alias)
                    AliasAKA = AliasAKA + name.ALIAS + " a.k.a ";

            return new List<DocumentExportModel>{
                new DocumentExportModel{
                FULLNAME = alias == null ? ASPxTextBox3.Text : AliasAKA + ASPxTextBox3.Text,
                DOB = dobtxt.Text != null ? Convert.ToDateTime(dobtxt.Text).ToString("dd MMMM yyyy") : null,
                BIRTH_PLACE = ASPxTextBox5.Text,
                PASSPORT_NO = ASPxTextBox16.Text,
                GENDER = ASPxTextBox10.Text,
                COUNTRY_NAME = ASPxTextBox7.Text,
                DOCKET_NO = ASPxTextBox8.Text,
                CRR_NO = ASPxTextBox9.Text,
                DATE_CREATED = dateCreated.Text != null ?  Convert.ToDateTime(dateCreated.Text).ToString("dd MMMM yyyy") : null,
                OREXPR = ORList.Where( x => x.ORNUMBERS.Contains("E")).FirstOrDefault().ORNUMBERS,
                ORMISC = ORList.Where( x => x.ORNUMBERS.Contains("M")).FirstOrDefault().ORNUMBERS,
                ORDATE = ORList.Where( x => x.ORNUMBERS.Contains("M")).FirstOrDefault().EORDATE.ToString("dd MMMM yyyy"),
                PROOF_OF_NATURAL_BORN = ASPxTextBox6.Text,
                DOCUMENT_NUMBER = ASPxTextBox1.Text,
                FATHER_NAME = ASPxTextBox11.Text,
                MOTHER_NAME = ASPxTextBox12.Text,
                MOTHERS = ASPxTextBox13.Text,
                FATHERS = ASPxTextBox14.Text,
                CONSTITUTION = cbConstitution.Text,
                ACQUISITION = dateofAcquisition.Text != null ?  Convert.ToDateTime(dateofAcquisition.Text).ToString("dd MMMM yyyy") : null,
                NATURALIZATION = ASPxTextBox17.Text,
                NATURAL_DOCUMENT_NUMBER = ASPxTextBox15.Text,
                NATURAL_BORN_ISSUING_AUTHORITY = ASPxTextBox18.Text,
                ISSUING_AUTHORITY = ASPxTextBox18.Text,
                FOREIGN_PASSPORT_ISSUING_AUTHORITY = ASPxComboBox1.Text,
                FOREIGN_PASSPORT_NO = ASPxTextBox19.Text,
                FOREIGN_PASSPORT_VALIDITY = passportvalidity.Text != null ? Convert.ToDateTime(passportvalidity.Text).ToString("dd MMMM yyyy") : null,
                RETAINED = retained.Text,
                ACR = ASPxTextBox20.Text,
                ACQUIRED_CITIZENSHIP = ASPxComboBox2.Text
                }
            };
        }


        #endregion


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

        protected void iCardInformationDependent_DataBinding(object sender, EventArgs e)
        {

        }
    }
}
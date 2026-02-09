using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Report;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using Dapper;
using Dapper.Oracle;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Http;
using System.Net.Http.Headers;
using System.Net.Mail;
using System.Threading;
using System.Threading.Tasks;
using System.Web;
using System.Web.Script.Serialization;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class application_emailsending : System.Web.UI.Page
    {
        static ConnectionString _ConnectionString = new ConnectionString();
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _ApplicationCode = new ApplicationCode();
        static ServiceModel Services = new ServiceModel();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        private static int DependentCount = 0;
        private static string ServiceID;
        private List<ItemFeeModel> ItemTempDB;
        private int Total;

        protected async void Page_Load(object sender, EventArgs e)
        {

        }
        protected async void Page_Init(object sender, EventArgs e)
        {
            MainGrid.DataBind();
            CancelationGrid.DataBind();
            if (Session["FULLNAME"] == null) Session["FULLNAME"] = "JULIUS JOHN BOLA";
            if (Session["USER_ID"] == null) Session["USER_ID"] = "SYSTEM ERROR";
        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await _BaseModel.GetTransactionInformation(Status.Denied, Status.Denied);
        }

        protected async void ApplicationInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            Session["ApplicationID"] = e.Parameter.ToString();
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
            CompliedGrid.DataBind();


            ASPxLabel24.Text = ASPxLabel24.Text != DateTime.MinValue.ToString() ? Convert.ToDateTime(ASPxLabel24.Text).ToString("MMMM dd, yyyy hh:mm:ss tt") : string.Empty;
            DependentCount = await Task.Run(() => _ApplicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting()));
            dependentCallback.Value = DependentCount <= 0 ? "noDependent" : "Dependent";
        }

        protected async void PrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            Session["PrincipalID"] = principalTxt.Text;
            PrincipalDocuments.DataSource = await _BaseModel.GetDocumentInformation(principalTxt.Text);
        }

        protected async void CompliedGrid_DataBinding(object sender, EventArgs e)
        {
            CompliedGrid.DataSource = await _BaseModel.GetDocumentCompliedInformation(principalTxt.Text);
        }

        protected async void DependentProfile_DataBinding(object sender, EventArgs e)
        {
            DependentProfile.DataSource = await _BaseModel.GetDependentInformation(principalTxt.Text);
        }
        async Task UpdateApplicationStatus(string ApplicationID)
        {
            var Update = _ApplicationCode.UpdateReviewApplication(ApplicationID, Status.ForRecommending, Session["FULLNAME"].ToString());
            var action = _BaseModel.InsertApplicationAction(ApplicationAction("SENDING DISMISSAL EMAIL"));

            await Task.WhenAll(Update, action);
        }
        ApplicationActionModel ApplicationAction(string action)
        {
            var Action = new ApplicationActionModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                USER_ID = Session["USER_ID"].ToString(),
                ACT_TAKEN = action
            };
            return Action;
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

        protected void ASPxUploadControl2_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            Session["DismissalFile"] = e.UploadedFile.FileBytes;
            Session["DismissalFileEX"] = Path.GetExtension(e.UploadedFile.FileName);
            e.CallbackData = "File Uploaded";
        }

        protected async void ASPxCallbackPanel1_Callback(object sender, CallbackEventArgsBase e)
        {
            await Task.Run(() =>
            {
                _ApplicationCode.SendDenyEmail(EmailInformation());
            });
        }
        EmailLogsModel EmailInformation()
        {
            var Email = new EmailLogsModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                BY_UID = Session["USER_ID"].ToString(),
                BY_NAME = Session["FULLNAME"].ToString(),
                ClientEmail = ASPxTextBox3.Text,
                EmailContent = ASPxMemo1.Text,
                ClientName = txtlastname.Text + " " + txtfirstname.Text + " " + txtmiddlename.Text,
                File = Session["DismissalFile"] != null ? (byte[])Session["DismissalFile"] : null,
                File_Type = Session["DismissalFileEX"] != null ? (string)Session["DismissalFileEX"] : null
            };
            Session["DismissalFile"] = null;
            return Email;
        }
        EmailLogsModel EmailCancelationInformation()
        {
            var Email = new EmailLogsModel()
            {
                APP_ID = Session["ApplicationID"].ToString(),
                BY_UID = Session["USER_ID"].ToString(),
                BY_NAME = Session["FULLNAME"].ToString(),
                ClientEmail = ASPxTextBox4.Text,
                EmailContent = ASPxMemo2.Text,
                ClientName = txtlastname.Text + " " + txtfirstname.Text + " " + txtmiddlename.Text,
                File = Session["DismissalFile"] != null ? (byte[])Session["DismissalFile"] : null,
                File_Type = Session["DismissalFileEX"] != null ? (string)Session["DismissalFileEX"] : null
            };
            Session["DismissalFile"] = null;
            return Email;
        }

        protected void ASPxGridView1_BeforePerformDataSelect(object sender, EventArgs e)
        {
            if (Session["ApplicationID"] != null)
                Session["APP_ID"] = Session["ApplicationID"].ToString();
        }

        protected async void CancelationGrid_DataBinding(object sender, EventArgs e)
        {
            CancelationGrid.DataSource = await _BaseModel.GetTransactionInformation(Status.Canceled, Status.Canceled);
        }

        protected async void ASPxCallbackPanel2_Callback(object sender, CallbackEventArgsBase e)
        {
            await Task.Run(() => {
                _ApplicationCode.SendCancelEmail(EmailCancelationInformation());
            });
        }
    }
}
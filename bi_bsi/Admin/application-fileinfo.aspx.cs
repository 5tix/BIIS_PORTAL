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

namespace BIIS_PORTAL.bi_bsi.Admin
{
    public partial class application_fileinfo : System.Web.UI.Page
    {
        static ConnectionString _ConnectionString = new ConnectionString();
        static BaseModel _BaseModel = new BaseModel();
        static ApplicationCode _ApplicationCode = new ApplicationCode();
        static ServiceModel Services = new ServiceModel();
        static ApplicationStatusModel Status = new ApplicationStatusModel();
        private static int DependentCount = 0;
        private static string ServiceID;
        protected async void Page_Load(object sender, EventArgs e)
        {
            MainGrid.DataSource = await _BaseModel.GetFileDocketNumberInformation(Status.ForPayment);
            MainGrid.DataBind();
        }

        protected async void ApplicationInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            PrincipalModel infoModel = new PrincipalModel();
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


            foreach (var info in MultiQuery.PrincipalInformation)
            {
                infoModel.FIRST_NAME = info.FIRST_NAME;
                infoModel.LAST_NAME = info.LAST_NAME;
                infoModel.MIDDLE_NAME = info.MIDDLE_NAME;
                infoModel.DOB = info.DOB;
                infoModel.PASSPORT_NO = info.PASSPORT_NO;
                infoModel.GENDER = info.GENDER;
            }
            Session["IcardAPIList"] = infoModel;

            ASPxLabel24.Text = ASPxLabel24.Text != DateTime.MinValue.ToString() ? Convert.ToDateTime(ASPxLabel24.Text).ToString("MMMM dd, yyyy hh:mm:ss tt") : "";
            DependentCount = await _ApplicationCode.SiQuery(Session["PrincipalID"].ToString(), ConnectionString.isDependentExisting());
            dependentCallback.Value = DependentCount <= 0 ? "noDependent" : "Dependent";
            var Lastupdate = await _BaseModel.GetLastUpdatedDate(Session["ApplicationID"].ToString());
            if (Lastupdate != DateTime.MinValue)
                ASPxLabel15.Text = Convert.ToDateTime(Lastupdate).ToString("MMMM dd, yyyy hh:mm:ss tt");
        }

        protected void DependentDocument_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var DependentProfile = (ASPxGridView)sender;
            string applicantId = Convert.ToString(DependentProfile.GetMasterRowFieldValues("ID"));
            DependentProfile.DataSource = Task.Run(async () => await _BaseModel.GetDependentDocumentInformation(applicantId)).GetAwaiter().GetResult();
        }

        protected async void DependentProfile_DataBinding(object sender, EventArgs e)
        {
            DependentProfile.DataSource = await _BaseModel.GetDependentInformation(principalTxt.Text);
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

        protected async void iCardInformation_DataBinding(object sender, EventArgs e)
        {
            if (!await _BaseModel.PingAsync())
                return;

            iCardInformation.DataSource = await _BaseModel.GetApplicationAsync(Session["IcardAPIList"] as PrincipalModel);
        }
    }
}
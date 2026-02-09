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
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Services;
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
using Newtonsoft.Json.Linq;
using System.Net;
using System.Management;
using static BIIS_PORTAL.bi_bsi.Services.EvaluationService;

namespace BIIS_PORTAL.bi_bsi.Admin_Issuance
{
    public partial class application_evaluation : System.Web.UI.Page
    {
        private static bool RecordsPayment = false;
        private readonly BaseModel basequery;
        private static IIssuanceCommand issuance;
        private static ServiceModel service;
        private static ApplicationStatusModel status;
        private static string ApplicationID;
        private static string RecordsID;

        public application_evaluation()
        {
            issuance = new IssuanceService();
            service = new ServiceModel();
            status = new ApplicationStatusModel();
            basequery = new BaseModel();
        }


        protected async void Page_Load(object sender, EventArgs e)
        {
            MainGrid.DataBind();
        }
        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await issuance.GetIssuanceInformationAsync(status.ForEvaluation);
        }
        protected async void ApplicationInformationCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            ApplicationID = Convert.ToString(e.Parameter);
            Session["ApplicationID"] = ApplicationID;
            var MultiQuery = await basequery.GetMultipleIssuanceAsyncInformation(ApplicationID);
            PersonalInformationGrid.DataSource = MultiQuery.IssuanceClientInformation;
            PersonalInformationGrid.DataBind();
            PersonalInformationGridshit.DataSource = MultiQuery.IssuanceClientInformation;
            PersonalInformationGridshit.DataBind();
            ASPxFormLayout8.DataSource = MultiQuery.IssuanceApplicationInformation;
            ASPxFormLayout8.DataBind();
            foreach (var x in MultiQuery.IssuanceApplicationInformation)
            {
                if (x.SERVICE_ID == service.Issuance)
                    x.SERVICE_NAME = service.IssuanceServiceName;
            }
            PersonalLayout.DataSource = MultiQuery.IssuanceApplicationInformation;
            PersonalLayout.DataBind();
            DependentProfile.DataBind();
            PrincipalDocuments.DataBind();
            CompliedGrid.DataBind();

            //PAGE CONDITION
            ASPxLabel24.Text = ASPxLabel24.Text != DateTime.MinValue.ToString() ? Convert.ToDateTime(ASPxLabel24.Text).ToString("MMMM dd, yyyy hh:mm:ss tt") : "";
            var Lastupdate = await basequery.GetLastUpdatedDate(Session["ApplicationID"].ToString());
            var PreferedD = await basequery.GetClientPreferedDate(Session["ApplicationID"].ToString());
            PreferedDate.Value = PreferedD.ToString("MMMM dd, yyyy hh:mm:ss tt");
            if (Lastupdate != DateTime.MinValue)
                ASPxLabel15.Text = Convert.ToDateTime(Lastupdate).ToString("MMMM dd, yyyy hh:mm:ss tt");

        }

        protected async void ApproveApplicationCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

        }

        protected async void saveInformationCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

        }

        protected async void xmlConvertCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

        }

        protected void TimeLockCallbackInformation_Callback(object sender, CallbackEventArgsBase e)
        {

        }

        protected void TimeLockCallbackPanel_Callback(object sender, CallbackEventArgsBase e)
        {

        }

        protected async void DependentProfile_DataBinding(object sender, EventArgs e)
        {
            DependentProfile.DataSource = await issuance.GetIssuanceRecordsAsync(ApplicationID);
        }

        protected void CompliedGridDependent_DataBinding(object sender, EventArgs e)
        {

        }

        protected void UpdateDependentDocument_DataBinding(object sender, EventArgs e)
        {

        }

        protected void DependentStatusUpdateCallback_Callback(object sender, CallbackEventArgsBase e)
        {

        }

        protected async void dependentInformationCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            RecordsID = Convert.ToString(e.Parameter);
            var recordsoverview = await issuance.GetRecordsInformation(RecordsID);
            RecordsOverview.DataSource = recordsoverview;
            RecordsOverview.DataBind();
            IssuanceAttachment.DataBind();
        }

        protected async void IssuanceAttachment_DataBinding(object sender, EventArgs e)
        {
            var recordsfileattachment = await issuance.GetRecordsAttachment(RecordsID);
            IssuanceAttachment.DataSource = recordsfileattachment;
        }

        protected async void SchedOPSGridCallback_Callback(object sender, CallbackEventArgsBase e)
        {
            //RecordsPayment = Convert.ToBoolean(e.Parameter);
            RecordsPayment = false;
            SchedOPSGrid.DataBind();
        }

        protected async void SchedOPSGrid_DataBinding(object sender, EventArgs e)
        {
            if (!RecordsPayment)
            {
                var temp = await basequery.GetPrincipalFeeInformation();
                SchedOPSGrid.DataSource = temp;
            }
            else
            {
                var temp = await basequery.SelectTempBD();
                temp = temp.Where(x => x.ID != "DAFD" && x.ID != "DXLF" && x.ID != "DLRF").ToList();
                SchedOPSGrid.DataSource = temp;
                return;
            }
        }

        protected void SchedOPSGrid_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName == "Total")
            {
                int price = Convert.ToInt32(e.GetListSourceFieldValue("FEE"));
                int quantity = Convert.ToInt32(e.GetListSourceFieldValue("QTY"));
                e.Value = price * quantity;
            }
        }

        protected void SchedOPSGrid_DataBound(object sender, EventArgs e)
        {
            ASPxGridView gridView = sender as ASPxGridView;
            Session["Total"] = gridView.GetTotalSummaryValue(gridView.TotalSummary["Total"]);
        }
    }
}
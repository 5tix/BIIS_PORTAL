using BIIS_PORTAL.ecc_approval.Helper;
using BIIS_PORTAL.ecc_approval.IReposatory;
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

namespace BIIS_PORTAL.ecc_approval.Approval
{
    public partial class ecc_reviewing : System.Web.UI.Page
    {
        PrintingCode PrintCode = new PrintingCode();
        static ConnectionString constring = new ConnectionString();
        protected async void Page_Load(object sender, EventArgs e)
        {
            try
            {
                MainGrid.DataSource = await GetTransactionInformation();
                MainGrid.DataBind();
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("REVIEW", ex.ToString(), Session["USER_ID"].ToString());
            }
        }
        protected async void ProfileCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                if (e.Parameter.ToString() == "UPDATE")
                    UpdateApplication(Session["ApplicationID"].ToString());
                else
                    Session["ApplicationID"] = e.Parameter.ToString();

                ProfileImage.ContentBytes = await GetArpReturnValues(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()));
                lblstatus.Text = PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationStatus());
                ApplicationDetails.DataSource = await GetApplicationInformation(Session["ApplicationID"].ToString());
                ApplicationDetails.DataBind();
                REGNOTE.DataSource = await GetNoteInformation(Session["ApplicationID"].ToString());
                REGNOTE.DataBind();
                //APPLICATION GRID
                AppGrid.DataSource = await GetAppGRIDInformation(Session["ApplicationID"].ToString());
                AppGrid.DataBind();
                ARPSInformation(PrintCode.SiQuery(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()), constring.SSRN()));
                ARPTravel(PrintCode.SiQuery(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()), constring.PassportDetails()));
                Session["DataParam"] = PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID());
                var BirthDate = Convert.ToDateTime(ASPxLabel2.Text).ToString("MMMM dd, yyyy");
                ASPxLabel2.Text = BirthDate;
                ASPxLabel3.Text = PrintCode.SiQuery(ASPxLabel3.Text, constring.Citizenship());
                Session["DataFullname"] = lblLastName.Text + " " + lblFirstName.Text;
                tbplaceIssued.Text = PrintCode.SiQuery(tbplaceIssued.Text, constring.Country());
                if(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.Downgradechk()) == "1")
                    chkdowngrade.Checked = true;
                else
                    chkdowngrade.Checked = false;
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("REVIEW", ex.ToString(), Session["USER_ID"].ToString());
            }
        }
        void ARPSInformation(string ReferenceID)
        {
            var client = new RestClient("http://172.15.0.120:7771/api/cqss/arps/search");
            var request = new RestRequest(Method.POST);
            request.AddJsonBody(new { Search = ReferenceID });
            var res = client.Execute<List<ArpsSearchResponse>>(request);

            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                PersonalLayout.DataSource = res.Data;
                PersonalLayout.DataBind();
            }
        }
        void ARPTravel(string ReferenceID)
        {
            var searchParam = ReferenceID;
            var client = new RestClient("http://172.15.0.120:7771/api/cqss/travel/search");
            var request = new RestRequest(Method.POST);
            request.AddJsonBody(new { search = searchParam });
            var res = client.Execute<List<TravelSearchResponse>>(request);
            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                TravelGrid.DataSource = res.Data;
                TravelGrid.DataBind();
                Session["DS_TRAVEL"] = res.Data;
            }
        }
        public static async Task<IEnumerable<VaisReturnValue>> GetTransactionInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.ARPInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("APP_STATUS", "6", OracleMappingType.NVarchar2);
                return await connection.QueryAsync<VaisReturnValue>(query, parameters);
            }
        }
        public static async Task<IEnumerable<ViasReportValue>> GetApplicationInformation(string ApplicationID)
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = constring.ApplicationInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("APP_ID", ApplicationID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<ViasReportValue>(query, parameters);
            }
        }

        public static async Task<IEnumerable<ViasReportValue>> GetNoteInformation(string ApplicationID)
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = constring.RejectionNote();
                var parameters = new OracleDynamicParameters();
                parameters.Add("APP_ID", ApplicationID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<ViasReportValue>(query, parameters);
            }
        }
        public static async Task<IEnumerable<ViasReportValue>> GetAppGRIDInformation(string ApplicationID)
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = constring.ApplicationGRID();
                var parameters = new OracleDynamicParameters();
                parameters.Add("APP_ID", ApplicationID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<ViasReportValue>(query, parameters);
            }
        }

        public static async Task<byte[]> GetArpReturnValues(string ProfileID)
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.ProfileImage();
                var parameters = new OracleDynamicParameters();
                parameters.Add("ProfileID", ProfileID, OracleMappingType.NVarchar2);
                return await connection.ExecuteScalarAsync<byte[]>(query, parameters);
            }
        }

        protected void TravelGrid_PageIndexChanged(object sender, EventArgs e)
        {
            if (Session["DataParam"] != null)
                ARPTravel(PrintCode.SiQuery(Session["DataParam"].ToString(), constring.PassportDetails()));
        }

        async void UpdateApplication(string ApplicationID)
        {
            try
            {
                PopulateData();
                PrintCode.ApplicationUpdate(ApplicationID, Session["USER_ID"].ToString(),
                    Session["Validity"].ToString(), Session["Travel"].ToString(), Session["Expiry"].ToString(),
                    Session["Icard"].ToString(), Session["Icr"].ToString(), Session["Remarks"].ToString(), Session["FULLNAME"].ToString(), "REVIEWED", ReferenceID.Value, Convert.ToInt32(Session["downgrade"].ToString()));
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("REVIEW", ex.ToString(), Session["USER_ID"].ToString());
            }
        }

        async void PopulateData()
        {
            try
            {
                Session["Validity"] = dateEccValidity.Text;
                if (chkdowngrade.Checked == true)
                {
                    Session["downgrade"] = 1;
                    Session["Travel"] = "";
                }
                else { 
                    Session["Travel"] = dateLatestTravel.Text;
                    Session["downgrade"] = 0;
                }

                Session["Expiry"] = dateStay.Text;
                Session["Icard"] = tbicardnumber.Text;
                Session["Icr"] = tbicrnumber.Text;
                Session["Remarks"] = txtremarks.Text;
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("REVIEW", ex.ToString(), Session["USER_ID"].ToString());
            }
        }

        protected async void SendMailCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            AsynSendEmail(e.Parameter.ToString());
        }

        async Task AsynSendEmail(string ApplicationID)
        {
            SendEmail EmailCode = new SendEmail();
            //await Task.Run(() => EmailCode.SendReviewerEmail(SendtoClient.Text, PrintCode.SiQuery(PrintCode.SiQuery(ApplicationID, constring.ReferenceID()), constring.UserEmail())));
            await Task.Run(() => EmailCode.SendEmailtoClient(Session["DataFullname"].ToString(), SendtoClient.Text, PrintCode.SiQuery(PrintCode.SiQuery(ApplicationID, constring.ReferenceID()), constring.UserEmail())));
        }
    }
}
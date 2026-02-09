using BIIS_PORTAL.ecc_approval.Helper;
using BIIS_PORTAL.ecc_approval.IReposatory;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using Dapper;
using Dapper.Oracle;
using RestSharp;
using System.Web.UI.WebControls;
using System.Threading.Tasks;
using System.Data;


namespace BIIS_PORTAL.ecc_approval.Approval
{
    public partial class ecc_application_status : System.Web.UI.Page
    {
        PrintingCode PrintCode = new PrintingCode();
        static ConnectionString constring = new ConnectionString();
        protected async void Page_Load(object sender, EventArgs e)
        {
            ApplicationStatusGrid.DataSource = await GetApplicationStatus();
            ApplicationStatusGrid.DataBind();

        }
        public static async Task<IEnumerable<VaisReturnValue>> GetApplicationStatus()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @"SELECT APPS.ID , APPS.REF_NO , APP_TYPES.NAME , APP_STATUS.STATUS_DESC ,APPS.PROFILE_ID , APPS.PARENT_ID FROM APPS INNER JOIN APP_TYPES ON APPS.APPTYPE_ID = APP_TYPES.ID INNER JOIN APP_STATUS ON APPS.STATUS = APP_STATUS.ID"; ;
                var parameters = new OracleDynamicParameters();
                return await connection.QueryAsync<VaisReturnValue>(query, parameters);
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

        protected async void ProfileCallback_Callback1(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["ApplicationID"] = e.Parameter.ToString();
            ProfileImage.ContentBytes = await GetArpReturnValues(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()));
            lblstatus.Text = PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationStatus());
            ApplicationDetails.DataSource = await GetApplicationInformation(Session["ApplicationID"].ToString());
            ApplicationDetails.DataBind();
            //APPLICATION GRID
            AppplicationGRID.DataSource = await GetAppGRIDInformation(Session["ApplicationID"].ToString());
            AppplicationGRID.DataBind();
            ApplicationDetails.DataSource = await GetApplicationInformation(Session["ApplicationID"].ToString());
            ApplicationDetails.DataBind();
            ARPSInformation(PrintCode.SiQuery(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()), constring.SSRN()));
            var BirthDate = Convert.ToDateTime(ASPxLabel2.Text).ToString("MMMM dd, yyyy");
            ASPxLabel2.Text = BirthDate;
            ASPxLabel3.Text = PrintCode.SiQuery(ASPxLabel3.Text, constring.Citizenship());
            tbplaceIssued.Text = PrintCode.SiQuery(tbplaceIssued.Text, constring.Country());
        }
    }
}
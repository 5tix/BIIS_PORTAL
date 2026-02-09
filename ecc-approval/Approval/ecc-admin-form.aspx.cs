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
    public partial class ecc_admin_form : System.Web.UI.Page
    {
        static ConnectionString constring = new ConnectionString();
        PrintingCode PrintCode = new PrintingCode();
        protected async void Page_Load(object sender, EventArgs e)
        {
            try
            {
                MainGridARP.DataSource = await GetClearAPRInformation();
                MainGridARP.DataBind();
                MainGridReview.DataSource = await GetVoidReviewInformation();
                MainGridReview.DataBind();
                ApplicationGrid.DataSource = await GetApplicationStatus();
                ApplicationGrid.DataBind();
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("ADMIN-FORM", ex.ToString(), Session["USER_ID"].ToString());
            }
        }
        public static async Task<IEnumerable<VaisReturnValue>> GetClearAPRInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @"SELECT APPS.ID , APPS.REF_NO , APP_TYPES.NAME , APP_STATUS.STATUS_DESC ,APPS.PROFILE_ID , APPS.PARENT_ID FROM APPS INNER JOIN APP_TYPES ON APPS.APPTYPE_ID = APP_TYPES.ID INNER JOIN APP_STATUS ON APPS.STATUS = APP_STATUS.ID WHERE (APPS.STATUS = :APP_STATUS) OR (APPS.STATUS = :APP_STATUS2)"; ;
                var parameters = new OracleDynamicParameters();
                parameters.Add("APP_STATUS", "3", OracleMappingType.NVarchar2);
                parameters.Add("APP_STATUS2", "2", OracleMappingType.NVarchar2);
                return await connection.QueryAsync<VaisReturnValue>(query, parameters);
            }
        }

        protected void ClearCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            PrintCode.UpdateProfileAPR(ReferenceID.Value,e.Parameter.ToString(),Session["USER_ID"].ToString(),Session["FULLNAME"].ToString());
        }

        protected void VoidCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            PrintCode.VoidTransaction(ReferenceNo.Value, e.Parameter.ToString(), Session["USER_ID"].ToString(), Session["FULLNAME"].ToString());
        }
        public static async Task<IEnumerable<VaisReturnValue>> GetVoidReviewInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @"SELECT APPS.ID , APPS.REF_NO , APP_TYPES.NAME , APP_STATUS.STATUS_DESC ,APPS.PROFILE_ID , APPS.PARENT_ID FROM APPS INNER JOIN APP_TYPES ON APPS.APPTYPE_ID = APP_TYPES.ID INNER JOIN APP_STATUS ON APPS.STATUS = APP_STATUS.ID WHERE (APPS.STATUS = :APP_STATUS) OR (APPS.STATUS = :APP_STATUS2)"; ;
                var parameters = new OracleDynamicParameters();
                parameters.Add("APP_STATUS", "7", OracleMappingType.NVarchar2);
                parameters.Add("APP_STATUS2", "8", OracleMappingType.NVarchar2);
                return await connection.QueryAsync<VaisReturnValue>(query, parameters);
            }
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

        protected async void ProfileCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["ApplicationID"] = e.Parameter.ToString();
            ProfileImage.ContentBytes = await GetArpReturnValues(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()));
            lblstatus.Text = PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationStatus());
            ApplicationDetails.DataSource = await GetApplicationInformation(Session["ApplicationID"].ToString());
            ApplicationDetails.DataBind();
            //APPLICATION GRID
            AppGrid.DataSource = await GetAppGRIDInformation(Session["ApplicationID"].ToString());
            AppGrid.DataBind();
            ARPSInformation(PrintCode.SiQuery(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()), constring.SSRN()));
            var BirthDate = Convert.ToDateTime(ASPxLabel2.Text).ToString("MMMM dd, yyyy");
            ASPxLabel2.Text = BirthDate;
            ASPxLabel3.Text = PrintCode.SiQuery(ASPxLabel3.Text, constring.Citizenship());
            tbplaceIssued.Text = PrintCode.SiQuery(tbplaceIssued.Text, constring.Country());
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
    }
}
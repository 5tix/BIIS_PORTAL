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
    public partial class ecc_approval1 : System.Web.UI.Page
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
                var logs_404 = await PrintCode.Error_logs("APPROVAL", ex.ToString(), Session["USER_ID"].ToString());
            }

        }

        protected async void ProfileCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                if (e.Parameter.ToString() == "UPDATE")
                    //PrintCode.ApplicationApproval(Session["ApplicationID"].ToString(), Session["USER_ID"].ToString(), "8", null, Session["FULLNAME"].ToString(), "APPROVED", ReferenceID.Value);
                    await Task.Run(() => PrintCode.PerformTransaction(Session["ApplicationID"].ToString(), Session["USER_ID"].ToString(), "8", null, Session["FULLNAME"].ToString(), "APPROVED", ReferenceID.Value, null, "YES"));
                else if (e.Parameter.ToString() == "DECLINE")
                    await Task.Run(() => PrintCode.PerformTransaction(Session["ApplicationID"].ToString(), Session["USER_ID"].ToString(), "6", null, Session["FULLNAME"].ToString(), "DECLINE", ReferenceID.Value, DeclineNote.Text, "YES"));
                else
                    Session["ApplicationID"] = e.Parameter.ToString();

                ProfileImage.ContentBytes = await GetArpReturnValues(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()));
                lblstatus.Text = PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationStatus());
                AppplicationGRID.DataSource = await GetAppGRIDInformation(Session["ApplicationID"].ToString());
                AppplicationGRID.DataBind();
                ApplicationDetails.DataSource = await GetApplicationInformation(Session["ApplicationID"].ToString());
                ApplicationDetails.DataBind();
                //APPLICATION GRID
                ARPSInformation(PrintCode.SiQuery(PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.ApplicationID()), constring.SSRN()));
                var BirthDate = Convert.ToDateTime(ASPxLabel2.Text).ToString("MMMM dd, yyyy");
                ASPxLabel2.Text = BirthDate;
                ASPxLabel3.Text = PrintCode.SiQuery(ASPxLabel3.Text, constring.Citizenship());
                tbplaceIssued.Text = PrintCode.SiQuery(tbplaceIssued.Text, constring.Country());
                if (PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.Downgradechk()) == "1")
                    chkdowngrade.Checked = true;
                else
                    chkdowngrade.Checked = false;
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("APPROVAL", ex.ToString(), Session["USER_ID"].ToString());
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
        public static async Task<IEnumerable<VaisReturnValue>> GetTransactionInformation()
        {

            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.ARPInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("APP_STATUS", "7", OracleMappingType.NVarchar2);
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

        protected void DeclinePopulate_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }
    }
}
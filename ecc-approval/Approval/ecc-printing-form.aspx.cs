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
    public partial class ecc_printing_form : System.Web.UI.Page
    {
        PrintingCode PrintCode = new PrintingCode();
        SendEmail EmailCode = new SendEmail();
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
                var logs_404 = await PrintCode.Error_logs("PRINTING-FORM", ex.ToString(), Session["USER_ID"].ToString());
            }

        }

        public static async Task<IEnumerable<VaisReturnValue>> GetTransactionInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.ARPInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("APP_STATUS", "9", OracleMappingType.NVarchar2);
                return await connection.QueryAsync<VaisReturnValue>(query, parameters);
            }
        }

        protected async void ProfileCallback_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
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
                if (PrintCode.SiQuery(Session["ApplicationID"].ToString(), constring.Downgradechk()) == "1")
                    chkdowngrade.Checked = true;
                else
                    chkdowngrade.Checked = false;
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("PRINTING-FORM", ex.ToString(), Session["USER_ID"].ToString());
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

        protected async void DataPopulateCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            PopulateData();
            //REPRINT LOGS
            await Task.Run(() => PrintCode.Resend_logs(e.Parameter.ToString(), Session["USER_ID"].ToString(), Session["FULLNAME"].ToString(), "RE-PRINT"));

        }
        async void PopulateData()
        {
            try
            {
                Session["Validity"] = dateEccValidity.Text;
                Session["Travel"] = dateLatestTravel.Text;
                Session["Expiry"] = dateStay.Text;
                Session["Icard"] = tbicardnumber.Text;
                Session["Icr"] = tbicrnumber.Text;
                Session["Remarks"] = txtremarks.Text;
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("PRINTING-FORM", ex.ToString(), Session["USER_ID"].ToString());
            }
        }

        async void SendEmail()
        {
            try
            {
                PopulateData();
                var ProfileInformation = PrintCode.DapperProfileInformation(Session["ApplicationID"].ToString());
                var age = DateTime.Now.Year - ProfileInformation.BirthDate.Year;
                AsynSendEmail(Session["ApplicationID"].ToString(), ProfileInformation.FullName, ProfileInformation.BirthDate.ToString(), age.ToString(), ProfileInformation.Country, txtEmail.Text, ProfileInformation.Sex);
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("PRINTING-FORM", ex.ToString(), Session["USER_ID"].ToString());
            }
        }
        async Task AsynSendEmail(string referenceID, string fullname, string BOD, string Age, string Race, string Email, string Sex)
        {
            try
            {
                //RESEND LOGS
                await PrintCode.Resend_logs(referenceID, Session["USER_ID"].ToString(), Session["FULLNAME"].ToString(), "EMAIL-RESEND");

                var Existing = PrintCode.SiQuery(referenceID, constring.ParentExist());
                if ((Existing == null) || (Existing == ""))
                    await Task.Run(() => EmailCode.SendEmailTo(referenceID, Session["FULLNAME"].ToString(), fullname, BOD, Age, Race, Session["Validity"].ToString(), Session["Expiry"].ToString(), Session["Icard"].ToString(), Session["Icr"].ToString(), Session["Travel"].ToString(), Sex, Email, Session["Remarks"].ToString()));
                else
                    await Task.Run(() => EmailCode.SendExempMail(referenceID, Session["FULLNAME"].ToString(), fullname, BOD, Age, Race, Session["Validity"].ToString(), Session["Expiry"].ToString(), Session["Icard"].ToString(), Session["Icr"].ToString(), Session["Travel"].ToString(), Sex, Email, Session["Remarks"].ToString(), ParentID.Value));
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("PRINTING-FORM", ex.ToString(), Session["USER_ID"].ToString());
            }
        }

        protected async void emailPopulate_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                txtEmail.Text = PrintCode.SiQuery(PrintCode.SiQuery(e.Parameter.ToString(), constring.ReferenceID()), constring.UserEmail());
            }
            catch (Exception ex)
            {
                var logs_404 = await PrintCode.Error_logs("PRINTING-FORM", ex.ToString(), Session["USER_ID"].ToString());
            }
        }

        protected void SendEmailCallback_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            PopulateData();
            SendEmail();
        }
    }
}
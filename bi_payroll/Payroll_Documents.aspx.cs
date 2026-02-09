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
using BIIS_PORTAL.personal_record.model;
using BIIS_PORTAL.personal_record.Helper;
using BIIS_PORTAL.user.Helper;
using BIIS_PORTAL.user.model;

namespace BIIS_PORTAL.bi_payroll
{
    public partial class Payroll_Documents : System.Web.UI.Page
    {
        connectionstring constring = new connectionstring();
        personalcode personcode = new personalcode();
        string USER_ID;
        string FULLNAME;
      

        protected async void Page_Load(object sender, EventArgs e)
        {
            USER_ID = Session["USER_ID"].ToString();
            //USER_ID = "39E45C8BA0BC49ED81D3EE3364FAF427";
            FULLNAME = Session["FULLNAME"].ToString();
            //FULLNAME = "JULS CHUPS";
            grdvwProcessingAdmin.DataBind();
            grdvwReleased.DataSource = await GetForReleasingInformation();
            grdvwReleased.DataBind();
            try
            {
                if (!IsPostBack)
                {
                    
                }
            }
            catch (Exception ex) { }
        }


       
        public async Task<IEnumerable<PayrollInformation>> GetForProcessingInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.GetForProcessingInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("USER_ID", USER_ID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<PayrollInformation>(query, parameters);
            }
        }

        public async Task<IEnumerable<PayrollInformation>> GetForReleasingInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.GetForReleasingInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("USER_ID", USER_ID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<PayrollInformation>(query, parameters);
            }
        }

        public async Task<PayrollInformation> GetProcessingUploadInformation(string id)
        {
            
            using (IDbConnection connection = constring.GetConnection())
            {
                return await connection.QuerySingleOrDefaultAsync<PayrollInformation>("SELECT * FROM PAYROLL_DOCSREQ WHERE (ID = :ID2)", new { ID2 = id});
            }
        }


        public async Task updatePayrollUpload(string value)
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                await connection.ExecuteAsync("UPDATE PAYROLL_DOCSREQ SET STATUS = '1', UP_BY_USER_ID = :USER_ID, UP_BY_FULLNAME = :FULLNAME WHERE ID = :ID", new {USER_ID = USER_ID, FULLNAME = FULLNAME, ID = value });
                

            }
        }

        public async Task insertPayrollUpload(PayrollInformation kuhangDetails)
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                await connection.ExecuteAsync("INSERT INTO PAYROLL_DOCSREQFILES(ID, USER_ID, STATUS, DOCUMENT_NAME, DOCUMENT_ID, DOCUMENT_TYPE, DOCUMENT_PERIOD, DOCUMENT_BLOB, CREATED_BY, UP_BY_USER_ID) VALUES (:ID, :USER_ID, :STATUS, :DOCUMENT_NAME, :DOCUMENT_ID, :DOCUMENT_TYPE, :DOCUMENT_PERIOD, :DOCUMENT_BLOB, :CREATED_BY, :UP_BY_USER_ID)", kuhangDetails);

            }
        }

      
        protected async void grdvwProcessingAdmin_DataBinding(object sender, EventArgs e)
        {
            grdvwProcessingAdmin.DataSource = await GetForProcessingInformation();
        }

        protected async void cbpanelProcessingAdmin_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var uploadDetailsMo = await GetProcessingUploadInformation(e.Parameter.ToString());
            uploadDetailsMo.DOCUMENT_BLOB = Session["DOCUMENT_BLOB"] != null ? (byte[])Session["DOCUMENT_BLOB"] : null;
            uploadDetailsMo.DOCUMENT_NAME = Session["FILENAME"] != null ? Convert.ToString(Session["FILENAME"]) : null;
            uploadDetailsMo.STATUS = "1";
            uploadDetailsMo.UP_BY_USER_ID = USER_ID;
            await insertPayrollUpload(uploadDetailsMo);
            await updatePayrollUpload(e.Parameter.ToString());
            
        }

        protected void documentUpload_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;
            Session["DOCUMENT_BLOB"] = e.UploadedFile.FileBytes;
            Session["FILENAME"] = e.UploadedFile.FileName;
            e.CallbackData = "File Uploaded";
        }
    }
}
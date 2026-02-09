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


namespace BIIS_PORTAL.personal_record.personal_main
{
    public partial class personal_main : System.Web.UI.Page
    {
        connectionstring constring = new connectionstring();
        personalcode personcode = new personalcode();
        string USER_ID;
        protected async void Page_Load(object sender, EventArgs e)
        {
            //USER_ID = "39E45C8BA0BC49ED81D3EE3364FAF427";
            USER_ID = Session["USER_ID"].ToString();
            try
            {
                if (!IsPostBack)
                {
                    mycourselist.DataSource = await GetMedicalInformation();
                    mycourselist.DataBind();
                }
            } catch (Exception ex) { }

           
        }

        public async Task<IEnumerable<MedicalInformation>> GetMedicalInformation()
        {
            using (IDbConnection connection = constring.GetConnection())
            {
                string query = @constring.GetMedicalInformation();
                var parameters = new OracleDynamicParameters();
                parameters.Add("USER_ID", USER_ID, OracleMappingType.NVarchar2);
                return await connection.QueryAsync<MedicalInformation>(query, parameters);
            }
        }




    }
}
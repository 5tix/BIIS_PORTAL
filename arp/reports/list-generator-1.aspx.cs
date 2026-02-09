using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.arp.reports
{
    public partial class list_generator_1 : System.Web.UI.Page
    {


        OracleConnection conn;
        List<Profile> Result;

        protected override void OnUnload(EventArgs e)
        {
            try
            {
                if(conn != null)
                {
                    conn.Close();
                    conn.Dispose();
                }
            }
            catch (Exception)
            {
                
            }
            
            base.OnUnload(e);
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                return;

            var to = dateTo.Date.AddHours(23).AddMinutes(59).AddSeconds(59);

            conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ARP_CONN"].ConnectionString);

            Result = conn.Query<Profile>("SELECT \"Id\", SSRN, \"V_LocationCode\".\"LocationName\" as Location, \"LastName\", \"FirstName\", \"MiddleName\", \"BirthDate\", \"Sex\", \"Citizenship\", \"CivilStatus\", \"MobileNumber\", \"EMail\" FROM \"Profile\" INNER JOIN \"V_LocationCode\" ON \"Profile\".\"LocationCode\" = \"V_LocationCode\".\"LocationCode\" where \"Created\" BETWEEN :DateFrom  and :DateTo ORDER BY \"LastName\"", new { DateFrom = dateFrom.Date, DateTo = to }).ToList();



            gridviewResult.DataSource = Result;


            gridviewResult.DataBind();



        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            try
            {
                if (Result == null || Result.Count == 0)
                    return;


                var to = dateTo.Date.AddHours(23).AddMinutes(59).AddSeconds(59);
                var printId = Guid.NewGuid().ToString();
                var userName = Session["FULLNAME"] == null ? "" : Session["FULLNAME"].ToString();
                var userId = Session["USER_ID"] == null ? "" : Session["USER_ID"].ToString();
                var details = new
                {
                    DateFrom = dateFrom.Date.ToString(),
                    DateTo = to.ToString(),
                };


                conn.Execute("Insert Into \"Z_PrintingLogs\" (\"Id\", \"PrintByUserId\", \"PrintByUserFullName\", \"ReportType\", \"PrintId\", \"PrintDetails\") Values (:Id, :PrintByUserId, :PrintByUserFullName, :ReportType, :PrintId, :PrintDetails)", new Z_PrintingLogs() { PrintId = printId, PrintByUserFullName = userName, PrintByUserId = userId, ReportType = "ListReport1", PrintDetails = Newtonsoft.Json.JsonConvert.SerializeObject(details) });
            }
            catch (Exception)
            {

            }
        }
    }
}
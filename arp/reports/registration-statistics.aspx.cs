using Oracle.ManagedDataAccess.Client;
using Dapper;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;

namespace BIIS_PORTAL.arp.reports
{
    public partial class registration_statistics : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                dateFrom.Date = new DateTime(DateTime.Now.Year, DateTime.Now.Month, DateTime.Now.Day);
                dateTo.Date = new DateTime(DateTime.Now.Year, DateTime.Now.Month, DateTime.Now.Day);
                return;
            }
           
            var to = dateTo.Date.AddHours(23).AddMinutes(59).AddSeconds(59);

            
            var isAll = listBox.Items.Count == listBox.SelectedItems.Count;

            var listOffices = new List<string>();
            foreach (ListEditItem i in listBox.SelectedItems)
            {
                listOffices.Add(i.Text);
            }


            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ARP_CONN"].ConnectionString))
            {
                var r = new RegistrationStats();
                var result = conn.Query<RegistrationStatsModel>("select \"V_LocationCode\".\"LocationName\" as \"OfficeName\", count(\"Profile\".\"LocationCode\") as \"Count\" from (\"Profile\" \"Profile\" inner join \"V_LocationCode\" \"V_LocationCode\" on (\"V_LocationCode\".\"LocationCode\" = \"Profile\".\"LocationCode\")) where \"Profile\".\"Created\" BETWEEN :DateFrom  and :DateTo group by \"V_LocationCode\".\"LocationName\" order by \"V_LocationCode\".\"LocationName\" asc nulls first", new { DateFrom = dateFrom.Date, DateTo = to });


                if (isAll)
                {
                    r.DataSource = result;
                }
                else
                {
                   


                    r.DataSource = result.Where(w => listOffices.Contains(w.OfficeName));
                }

                var printId = Guid.NewGuid().ToString();
                var userName = Session["FULLNAME"] == null ? "" : Session["FULLNAME"].ToString();
                var userId = Session["USER_ID"] == null ? "" : Session["USER_ID"].ToString();
                var details = new
                {
                    DateFrom = dateFrom.Date.ToString(),
                    DateTo = to.ToString(),
                    Offices = listOffices
                };

                var s = Newtonsoft.Json.JsonConvert.SerializeObject(details);

                r.Parameters["PrintedBy"].Value = Session["FULLNAME"] == null ? "" : Session["FULLNAME"];
                r.Parameters["PID"].Value = printId;
                r.Parameters["DateRange"].Value = dateFrom.Date.ToString("yyyy-MM-dd hh:mm:ss tt") + " -- " + to.ToString("yyyy-MM-dd hh:mm:ss tt");

                try
                {
                    conn.Execute("Insert Into \"Z_PrintingLogs\" (\"Id\", \"PrintByUserId\", \"PrintByUserFullName\", \"ReportType\", \"PrintId\", \"PrintDetails\") Values (:Id, :PrintByUserId, :PrintByUserFullName, :ReportType, :PrintId, :PrintDetails)", new Z_PrintingLogs() { PrintId = printId, PrintByUserFullName = userName, PrintByUserId = userId, ReportType = "RegistrationStats1", PrintDetails = s });
                }
                catch (Exception)
                {
                    
                }

               

                ASPxWebDocumentViewer1.OpenReport(r);
            }


           

        }
    }
}
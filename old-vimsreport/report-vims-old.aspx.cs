using DevExpress.Web;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Diagnostics;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Dapper;
using BIIS_PORTAL.Helper;
using System.Data;

namespace BIIS_PORTAL.old_vimsreport
{
    public partial class report_vims_old : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void grid_travel_history_Init(object sender, EventArgs e)
        {
            // if (Request.QueryString["lname"].ToString() != null) {
            //var param = Request.QueryString["lname"].ToString() + " " + Request.QueryString["fname"].ToString();
            //  var BDATE = Request.QueryString["bdate"];
              var param = "KIM" + " " + "DONGYEOB";

            var client = new RestClient("http://172.15.0.120:7771/api/cqss/travel/search");
            // client.AddDefaultQueryParameter("search", txtSearchBox.Text);
            var request = new RestRequest(Method.POST);
            request.AddJsonBody(new { search = param });

            var res = client.Execute<List<TravelSearchResponseVims>>(request);
            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                grid_travel_history.JSProperties["cpRecordCount"] = res.Data.Count;
                grid_travel_history.DataSource = res.Data;
                grid_travel_history.DataBind();
                grid_travel_history.PageIndex = 0;

                Session["DS_TRAVEL"] = res.Data;

            }

          // var last = Request.QueryString["lname"].ToString();
           // var first = Request.QueryString["fname"].ToString();
          //  var date = Request.QueryString["bdate"];
           var last = "KIM";
           var first = "DONGYEOB";
           var date = "10 NOV 1979";

            SQL_transactionAPP.SelectCommand = string.Format("SELECT APPLIC_MSTR.APPLIC_ID, PROFILE_MSTR.LASTNAME || ','|| PROFILE_MSTR.FIRSTNAME || '' || PROFILE_MSTR.MIDDLENAME AS FULLNAME, PROFILE_MSTR.BDATE, PROFILE_MSTR.CTRY_CITZ,  APPLIC_MSTR.DATERCVD, VISAEXTNAPPL.DAYSEXTEND, VISAEXTNAPPL.VALIDUNTIL, APPLIC_TYPE.APPLIC_DESC FROM BIVIMSDBA.APPLIC_MSTR INNER JOIN BIVIMSDBA.PROFILE_MSTR ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID  INNER JOIN BIVIMSDBA.VISAEXTNAPPL ON APPLIC_MSTR.APPLIC_ID = VISAEXTNAPPL.APPLIC_ID INNER JOIN BIVIMSDBA.APPLIC_TYPE ON APPLIC_MSTR.APPLIC_CODE = APPLIC_TYPE.APPLIC_CODE where (LASTNAME = '{0}' AND FIRSTNAME = '{1}' AND BDATE = '{2}') and APPLIC_CODE in ('110') and status_code = '100'",last, first, date);
            gird_extension_history.DataSourceID = "SQL_transactionAPP";
            gird_extension_history.DataBind();
            }
      //  }
    }
    public class TravelSearchResponseVims
    {
        public string TRAVEL_ID { get; set; }
        public string LASTNAME { get; set; }
        public string GIVENNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public string PLUSTNAMEvisa { get { return LASTNAME + ", " + GIVENNAME + " " + MIDDLENAME; } }
        public DateTime? BDATE { get; set; }
        public string GENDER { get; set; }
        public string CTRY_CITZ { get; set; }
        public string TRAVEL_TYPE { get; set; }
        public DateTime? TRAVEL_DATE { get; set; }
        public string TRAVEL_PORT { get; set; }
        public string FLIGHT_NO { get; set; }
        public string ORIGIN { get; set; }
        public string DESTINATION { get; set; }
        public string TRAVEL_DOC_NUM { get; set; }
        public string FULLNAME { get; set; }

    }
}
using BIIS_PORTAL.cqss;
using Dapper;
using Newtonsoft.Json;
using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ccis
{
    public partial class ccs_print_cert : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                if (Session["ID_COUNT"] == null)
                   return;
                var a = Session["ID_COUNT"].ToString();
                var TRAVEL_ID = Session["TRAVEL_ID"];

                if (a == "2" || a == "1")
                {
                    var reportImage = new ccs_cert_two();
                    using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CQSS_IMAGE_OracleDataAccessClient"].ConnectionString))
                    {
                        var query = $"SELECT * FROM BCIS_IMAGE_MSTR WHERE TRAVEL_ID IN ('{TRAVEL_ID}')";

                        var resultid = conn.Query<BiopageResponse>(query);

                        reportImage.objectDataSource2.DataSource = resultid;
                    }
                    using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString))
                    {

                        var query = $"SELECT DISTINCT LASTNAME, GIVENNAME, MIDDLENAME, CTRY_CITZ, BDATE, GENDER, TRAVEL_DOC_NUM, TRAVEL_DATE,TRAVEL_TYPE, FLIGHT_NO, ADMIT_STATUS, PERIOD_OF_STAY, PRIMARY_ACTION_TYPE, PRIMARY_NOTES, PRIMARY_OFFICER, TRAVEL_PORT FROM ( SELECT LASTNAME, GIVENNAME, MIDDLENAME, CTRY_CITZ, BDATE, GENDER, TRAVEL_DOC_NUM, TRAVEL_DATE,TRAVEL_TYPE, FLIGHT_NO, ADMIT_STATUS, PERIOD_OF_STAY, PRIMARY_ACTION_TYPE, PRIMARY_NOTES, PRIMARY_OFFICER, TRAVEL_PORT FROM TRAVEL_MSTR WHERE TRAVEL_ID IN ('{TRAVEL_ID}')  UNION ALL SELECT LASTNAME, GIVENNAME, MIDDLENAME, CTRY_CITZ, BDATE, GENDER, TRAVEL_DOC_NUM, TRAVEL_DATE,TRAVEL_TYPE, FLIGHT_NO, ADMIT_STATUS, PERIOD_OF_STAY, PRIMARY_ACTION_TYPE, PRIMARY_NOTES, PRIMARY_OFFICER, TRAVEL_PORT FROM ETRAVEL_MSTR WHERE  TRAVEL_ID IN ('{TRAVEL_ID}'))";

                        var resultid = conn.Query<class_travel>(query);

                        reportImage.objectDataSource1.DataSource = resultid;

                    }
                    reportImage.verifiedby.Text = Session["FULLNAME"].ToString();
                    reportImage.dateverified.Text = DateTime.Now.ToString("d MMMM yyyy h:mm tt");
                    reportImage.CreateDocument();

                    ASPxDocumentViewer1.Report = reportImage;

                }
                else {
                    return;
                
                }
                
            }
        }
    }
}
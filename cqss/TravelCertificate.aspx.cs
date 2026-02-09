using DevExpress.XtraReports.UI;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Dapper;
using BIIS_PORTAL.cqss;

namespace BIIS_PORTAL.CQSS_Reports
{
    public partial class TravelCertificate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                var report = new Travel_Report();
                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString))
                {
                    ///121321
                    //var query = $"SELECT * FROM TRAVEL_MSTR WHERE TRAVEL_ID IN  ('{Session["travel_value"]}') ORDER BY TRAVEL_DATE DESC";
                    var query = $"SELECT TRAVEL_ID, LASTNAME, GIVENNAME, MIDDLENAME, BDATE, GENDER, CTRY_CITZ, TRAVEL_DOC_NUM, TRAVEL_TYPE, TRAVEL_DATE, FLIGHT_NO, TRAVEL_PORT, PRIMARY_OFFICER, ADMIT_STATUS, PERIOD_OF_STAY, PRIMARY_ACTION_TYPE, PRIMARY_NOTES FROM ( SELECT  TRAVEL_ID, LASTNAME, GIVENNAME, MIDDLENAME, TO_CHAR(BDATE, 'DD MON YYYY') AS BDATE, GENDER, CTRY_CITZ, TRAVEL_DOC_NUM, TRAVEL_TYPE, TRAVEL_DATE, FLIGHT_NO, TRAVEL_PORT, PRIMARY_OFFICER, ADMIT_STATUS, TO_CHAR(PERIOD_OF_STAY) AS PERIOD_OF_STAY, PRIMARY_ACTION_TYPE, PRIMARY_NOTES  FROM TRAVEL_MSTR  WHERE TRAVEL_ID IN ('{Session["travel_value"]}') UNION  SELECT TRAVEL_ID, SURNAME AS LASTNAME, FIRSTNAME AS GIVENNAME, MIDDLENAME, BIRTHDATE AS BDATE, SEX AS GENDER , CITZ AS CTRY_CITZ, PASSPORT AS TRAVEL_DOC_NUM, TRAVEL_TYPE, TRAVEL_DATE, FLIGHT_NO, PORT AS TRAVEL_PORT, OFFICER AS PRIMARY_OFFICER, IMMIG_STAT AS ADMIT_STATUS, TO_CHAR(AUTHO_STAY) AS PERIOD_OF_STAY, '' AS PRIMARY_ACTION_TYPE, '' AS PRIMARY_NOTES FROM TRAVEL_NO_TRAVEL_ID   WHERE TRAVEL_ID IN ('{Session["travel_value"]}') UNION SELECT TRAVEL_ID, SURNAME AS LASTNAME, FIRSTNAME AS GIVENNAME, MIDDLENAME, BIRTHDATE AS BDATE, SEX AS GENDER, CITZ AS CTRY_CITZ, PASSPORT AS TRAVEL_DOC_NUM,  TRAVEL_TYPE, TRAVEL_DATE, FLIGHT_NO, PORT AS TRAVEL_PORT,  OFFICER AS PRIMARY_OFFICER, IMMIG_STAT AS ADMIT_STATUS, TO_CHAR(AUTHO_STAY) AS PERIOD_OF_STAY, '' AS PRIMARY_ACTION_TYPE, '' AS PRIMARY_NOTES FROM TRAVEL_DOT WHERE TRAVEL_ID IN  ('{Session["travel_value"]}')) ";
                    var resultid = conn.Query<class_travel>(query);

                    report.objectDataSource1.DataSource = resultid;
                    
                    report.travel_count.Text = $"******RECORD COUNT: { resultid.Count() } ******";
                    report.verified_by.Text = Session["FULLNAME"].ToString(); 
                    report.date_verify.Text = DateTime.Now.ToString("dd MMMM yyyy hh:mm tt");

                    report.lbl_travel_purpose.Text = Session["travel_purpose_value"].ToString();
                    report.lbl_travel_remarks.Text = Session["travel_remarks"].ToString();
                    
                }


                

                report.CreateDocument();
                ASPxDocumentViewer1.Report = report;
            }
        }
      
    }
}

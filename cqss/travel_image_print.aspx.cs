using Oracle.ManagedDataAccess.Client;
using System;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Dapper;
using BIIS_PORTAL.cqss;
using RestSharp;
using System.Configuration;
using Newtonsoft.Json;
using System.Collections.Generic;
using BIIS_PORTAL.cqss.data;

namespace BIIS_PORTAL.cqss
{
    public partial class travel_image_print : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                var reportImage = new Travel_image();
                if (Request.QueryString["TRAVEL_ID"] == null)
                  return;
                var imagesearch =  Request.QueryString["TRAVEL_ID"].ToString();
                
                var client = new RestClient("http://172.15.0.120:7771/api/cqss/travel/images");
                var request = new RestRequest(Method.POST);
                request.AddHeader("Content-Type", "application/json");
                request.AddJsonBody(new { TravelId = imagesearch, LoadFacial1 = true, LoadFacial2 = true, LoadFingerprint = true });
                var response = client.Execute<BiopageResponse>(request);
                if (response.StatusCode == System.Net.HttpStatusCode.OK)
                {
                    reportImage.objectDataSource2.DataSource = JsonConvert.DeserializeObject<BiopageResponse>(response.Content);
                }
                else
                {
                   
                }

                //using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString))
                //{
                //    var query = $"SELECT * FROM TRAVEL_MSTR WHERE TRAVEL_ID = ('{imagesearch}') ORDER BY TRAVEL_DATE DESC";
                //    var resultid = conn.Query<class_travel>(query);
                //    reportImage.objectDataSource1.DataSource = resultid;
                //}

                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString))
                {
                    var query = $"SELECT DISTINCT LASTNAME, GIVENNAME, MIDDLENAME, CTRY_CITZ, BDATE, GENDER, TRAVEL_DOC_NUM, TRAVEL_DATE,TRAVEL_TYPE, FLIGHT_NO, ADMIT_STATUS, PERIOD_OF_STAY, PRIMARY_ACTION_TYPE, PRIMARY_NOTES, PRIMARY_OFFICER, TRAVEL_PORT FROM ( SELECT LASTNAME, GIVENNAME, MIDDLENAME, CTRY_CITZ, BDATE, GENDER, TRAVEL_DOC_NUM, TRAVEL_DATE,TRAVEL_TYPE, FLIGHT_NO, ADMIT_STATUS, PERIOD_OF_STAY, PRIMARY_ACTION_TYPE, PRIMARY_NOTES, PRIMARY_OFFICER, TRAVEL_PORT FROM TRAVEL_MSTR WHERE TRAVEL_ID = ('{imagesearch}')  UNION ALL SELECT LASTNAME, GIVENNAME, MIDDLENAME, CTRY_CITZ, BDATE, GENDER, TRAVEL_DOC_NUM, TRAVEL_DATE,TRAVEL_TYPE, FLIGHT_NO, ADMIT_STATUS, PERIOD_OF_STAY, PRIMARY_ACTION_TYPE, PRIMARY_NOTES, PRIMARY_OFFICER, TRAVEL_PORT FROM ETRAVEL_MSTR WHERE  TRAVEL_ID = ('{imagesearch}'))";
                      
                    var resultid = conn.Query<class_travel>(query);
                    reportImage.objectDataSource1.DataSource = resultid; 
                }

                reportImage.t_verifier.Text = Session["FULLNAME"].ToString();
                reportImage.t_print_date.Text = DateTime.Now.ToString("dd MMMM yyyy hh:mm tt");


                //string newLine = Environment.NewLine;
                //string a = newLine + Session["FULLNAME"].ToString() + newLine;
                //string b = newLine + DateTime.Now.ToString("dd MMMM yyyy hh:mm tt");
                //reportImage.Watermark.Text = a + newLine + b;
                //reportImage.Watermark.ShowBehind = false;
                //reportImage.Watermark.TextTransparency = 150;



                //reportImage.lbl_image_purpose.Text = Session["travel_purpose_value"].ToString();
                //reportImage.lbl_image_remarks.Text = Session["travel_remarks"].ToString();


                reportImage.CreateDocument();
                ASPxDocumentViewer1.Report = reportImage;
            }
        }
    }
    
}
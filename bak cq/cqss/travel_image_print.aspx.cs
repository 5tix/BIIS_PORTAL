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
              
                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["TRAVEL_CONN_CQ"].ConnectionString))
                {
                    var query = $"SELECT * FROM TRAVEL_MSTR WHERE TRAVEL_ID = ('{imagesearch}') ORDER BY TRAVEL_DATE DESC";
                    var resultid = conn.Query<class_travel>(query);
                    reportImage.objectDataSource1.DataSource = resultid; 
                }

                //if (reportImage.xrPictureBox4.ImageSource == null)
                //{
                    
                //    reportImage.xrPictureBox4.ImageSource = "D:\BIIS PORTAL - C#\BIIS PORTAL - C#\BIIS_PORTAL\BIIS_PORTAL\assets\images\NO FINGERPRINT AVAILABLE-01.jpg";
                //}

                //if (Convert.ToString(reportImage.xrPictureBox2.Value) == "")
                //{
                   
               //   var a = @"D:\BIIS PORTAL - C#\BIIS PORTAL - C#\BIIS_PORTAL\BIIS_PORTAL\assets\images\NO FACIAL IMAGE AVAILABLE-01.jpg";
                //    reportImage.xrPictureBox2.ImageUrl =string.Format(@"C:\Users\Administrator\Downloads\IMG_20181205_120817");
                //}
                
                    reportImage.t_verifier.Text = Session["FULLNAME"].ToString();
                reportImage.t_print_date.Text = DateTime.Now.ToString("dd MMMM yyyy hh:mm tt");
                reportImage.CreateDocument();
                ASPxDocumentViewer1.Report = reportImage;
            }


        }
    }
    
}
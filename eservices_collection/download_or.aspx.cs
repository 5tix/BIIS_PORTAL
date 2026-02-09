using System;
using System.Configuration;
using System.Net;
using MimeKit;
using RestSharp;

namespace BIIS_PORTAL.eservices_collection
{
    public partial class download_or : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            string refNumber = Request.QueryString["reference_no"];
            string appName = Request.QueryString["app_name"];
            string downloadOrUrl = string.Empty;

            if (appName == "visa_waiver_online")
            {
                downloadOrUrl = $"api/onlineapplication/v1/visawaiver/getor?referenceNumber={refNumber}";
            }
            else if (appName == "ecc_b_online")
            {
                downloadOrUrl = $"api/onlineapplication/v1/eccb/getor?referenceNumber={refNumber}";
            }

            var client = new RestClient($"{ConfigurationManager.AppSettings["SYSTEM_CENTRAL_URL"]}{downloadOrUrl}");
            var request = new RestRequest
            {
                Method = Method.GET
            };

            var response = client.Execute(request);

            if (response.StatusCode != HttpStatusCode.OK)
                return;

            // set the response headers
            Response.Clear();
            Response.ContentType = "application/pdf";
            Response.AddHeader("Content-Disposition", $"attachment; filename={refNumber}.pdf");
            Response.AddHeader("Content-Length", response.RawBytes.Length.ToString());

            // write the file data to the response stream
            Response.BinaryWrite(response.RawBytes);
            await Response.FlushAsync();
            Response.End();
            Response.Close();
        }
    }
}
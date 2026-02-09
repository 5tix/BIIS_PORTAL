using RestSharp;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.onlinepayment
{
    public partial class icard_search : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                if (string.IsNullOrEmpty(txtSearchBox.Text))
                {
                    return;
                }


                var client = new RestClient("http://172.15.0.127/icard-api/annual/get_info?ACRNO=" + txtSearchBox.Text);


                var request = new RestRequest(Method.GET);
                var response = client.Execute(request);

                if (response.StatusCode == System.Net.HttpStatusCode.OK)
                {
                    var data = Newtonsoft.Json.JsonConvert.DeserializeObject<Icard>(response.Content);
                    var ds = new List<Icard>();
                    ds.Add(data);

                    gridResult.DataSource = ds;
                    gridResult.DataBind();
                }
                else
                {

                }

            }
        }
    }


    public class Icard
    {
        
        public string ACRNUMBER { get; set; }
        public string LASTNAME { get; set; }
        public string GIVENNAME { get; set; }
        public string MIDDLENAME { get; set; }
        public string ALIASNAME { get; set; }
        public string CIVILSTATUS { get; set; }
        public string FULLNAME { get; set; }
        public string NATIONALITY { get; set; }
        public string BIRTHDATE { get; set; }
        public string GENDER { get; set; }
        public string PASSPORT_NUM { get; set; }
        public string VISA_TYPE { get; set; }
        public string VISA_CATEGORY { get; set; }
        public string COUNTRYNAME { get; set; }
        public string COUNTRYCODE { get; set; }
        public string ACTIVE_STATUS_DESC { get; set; }
    
    }

}
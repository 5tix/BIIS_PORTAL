using RestSharp;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.eJurat
{
    public partial class _default : System.Web.UI.Page
    {
        string eJuratURI = "https://dev-techoath.resolveitthrough.us/api/";

        protected void Page_Load(object sender, EventArgs e)
        {
            string qsLastname = checkQSValue("ln");
            string qsFistname = checkQSValue("fn");
            string qsPassportNo = checkQSValue("pn");
            string qsDob = checkQSValue("dob");
            string qsTransType = checkQSValue("ttype");

            if (string.IsNullOrEmpty(qsLastname) == false && string.IsNullOrEmpty(qsTransType) == false) load_eJuratDetails(qsLastname, qsFistname, qsPassportNo, qsDob, qsTransType); else lbldjc_refno.Text = "PARAMETER NOT FOUND";
        }

        private string checkQSValue(string qs)
        {
            string tmp1 = Request.QueryString[qs];
            if (string.IsNullOrEmpty(tmp1) == true) return null; else return tmp1;
        }

        private void load_eJuratDetails(string ln, string fn, string pp, string dob, string ttype)
        {
            string token = GetToken();
            if (string.IsNullOrEmpty(token) == false) get_eJuratDetails(token, ln, fn, pp, dob, ttype);
        }

        private void get_eJuratDetails(string token, string ln, string fn, string pp, string qsdob, string ttype)
        {

            var clientDetails = new RestClient(eJuratURI + "affiant/certificates");
            var requestDetails = new RestRequest(Method.POST);
            requestDetails.AddHeader("Authorization", "Bearer " + token);
            requestDetails.AddHeader("Content-Type", "application/json");
            requestDetails.AddJsonBody(new
            {
                fname = fn,
                lname = ln,
                passport_number = pp,
                dob = qsdob,
                transaction_type = ttype
            });

            var responseDetails = clientDetails.Execute(requestDetails);
            string tmp1 = null;
            if (responseDetails.StatusCode == System.Net.HttpStatusCode.OK)
            {
                var resultDetails = Newtonsoft.Json.JsonConvert.DeserializeObject<DetailsClass>(responseDetails.Content);
                var certListDetails = resultDetails.data.certificates_list;

                lblFullName.Text = certListDetails.FirstOrDefault().affiant_name;
                lbldjc_refno.Text = certListDetails.FirstOrDefault().djc_refno;
                lblTranType.Text = certListDetails.FirstOrDefault().transaction_type;
                lblPassportNo.Text = certListDetails.FirstOrDefault().affiant_data.passport_number;
                lblDOB.Text = certListDetails.FirstOrDefault().affiant_data.dob;
                lblCitz.Text = certListDetails.FirstOrDefault().affiant_data.country_of_citizenship;
                lblGender.Text = certListDetails.FirstOrDefault().affiant_data.gender;
                lblCivil.Text = certListDetails.FirstOrDefault().affiant_data.civil_status;

                lblAddress.Text = certListDetails.FirstOrDefault().affiant_data.address;
                lblBrgy.Text = certListDetails.FirstOrDefault().affiant_data.brgy;
                lblCity.Text = certListDetails.FirstOrDefault().affiant_data.city;
                lblProv.Text = certListDetails.FirstOrDefault().affiant_data.province;
                lblRegion.Text = certListDetails.FirstOrDefault().affiant_data.region;
                lblPostal.Text = certListDetails.FirstOrDefault().affiant_data.postal;
                lblEmail.Text = certListDetails.FirstOrDefault().affiant_data.email_address;
                lblPhone.Text = certListDetails.FirstOrDefault().affiant_data.phone_number;

                lblAdminName.Text = "Admin Name : " + certListDetails.FirstOrDefault().admin_name;
                lblJuratCreated.Text = certListDetails.FirstOrDefault().date_created;
                var fp_ejuratcert = certListDetails.FirstOrDefault().certificate;


                lblIDType.Text = "ID Type : " + certListDetails.FirstOrDefault().affiant_data.id_type;
                lblIDNumber.Text = "ID Number : " + certListDetails.FirstOrDefault().affiant_data.id_number;
                var fp_idFront = certListDetails.FirstOrDefault().affiant_data.id_front_image;
                var fp_idBack = certListDetails.FirstOrDefault().affiant_data.id_back_image;

                //show certificates
                get_eJuratCertificate(fp_ejuratcert, fp_idFront, fp_idBack);
            }
        }

        private void get_eJuratCertificate(string eJurat, string idFront, string idBack)
        {
            skipSSLValidation();
            WebClient User = new WebClient();
            Byte[] FileBuffer_ejurat = User.DownloadData(eJurat);
            Byte[] FileBuffer_idFront = User.DownloadData(idFront);
            Byte[] FileBuffer_idBack = User.DownloadData(idBack);

            if (FileBuffer_ejurat != null) pdfViewer_eJuratCert.PdfData = FileBuffer_ejurat;
            if (FileBuffer_idFront != null) img_IDFront.Value = FileBuffer_idFront;
            if (FileBuffer_idBack != null) img_IDBack.Value = FileBuffer_idBack;
        }

        private void skipSSLValidation()
        {
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Ssl3;
            // Skip validation of SSL/TLS certificate
            ServicePointManager.ServerCertificateValidationCallback = delegate { return true; };
            ServicePointManager.SecurityProtocol = (SecurityProtocolType)3072;
        }

        private string GetToken()
        {
            var clienttoken = new RestClient(eJuratURI + "token");
            var requestToken = new RestRequest(Method.POST);
            requestToken.AddHeader("Authorization", "Bearer 97c2430fdf59f34b990cf6a2b77616f38c1c54cf");
            requestToken.AddHeader("Content-Type", "application/json");
            requestToken.AddJsonBody(new
            {
                userid = "techOATH_ADMIN_nX928QOw",
                password = "qCNfuV171I5MpFFMw*8@2Lq&"
            });

            skipSSLValidation();
            var responseToken = clienttoken.Execute(requestToken);

            if (responseToken.StatusCode == System.Net.HttpStatusCode.OK)
            {
                var result = Newtonsoft.Json.JsonConvert.DeserializeObject<TokenClass>(responseToken.Content);
                var tmpToken = result.data.token.ToString();
                return tmpToken;
            }
            return null;
        }



        public class DetailsClass
        {
            public bool error { get; set; }
            public string message { get; set; }
            public DataCert data { get; set; }
            public string timestamp { get; set; }
        }

        public class DataCert
        {
            public Certificates_List[] certificates_list { get; set; }
        }

        public class Certificates_List
        {
            public string transaction_type { get; set; }
            public string djc_refno { get; set; }
            public string affiant_id { get; set; }
            public string affiant_name { get; set; }
            public string admin_name { get; set; }
            public string date_created { get; set; }
            public string certificate { get; set; }
            public string status { get; set; }
            public Affiant_Data affiant_data { get; set; }
        }

        public class Affiant_Data
        {
            public string fname { get; set; }
            public string mname { get; set; }
            public string lname { get; set; }
            public string dob { get; set; }
            public string gender { get; set; }
            public string country_of_birth { get; set; }
            public string country_of_citizenship { get; set; }
            public string civil_status { get; set; }
            public string passport_number { get; set; }
            public string region { get; set; }
            public string province { get; set; }
            public string city { get; set; }
            public string brgy { get; set; }
            public string address { get; set; }
            public string postal { get; set; }
            public string id_type { get; set; }
            public string id_number { get; set; }
            public string id_front_image { get; set; }
            public string id_back_image { get; set; }
            public string email_address { get; set; }
            public string phone_number { get; set; }
            public string signature { get; set; }
        }





        public class TokenClass
        {
            public bool error { get; set; }
            public string message { get; set; }
            public DataToken data { get; set; }
            public string timestamp { get; set; }
        }

        public class DataToken
        {
            public string token { get; set; }
            public string expire_date { get; set; }
        }

    }
}
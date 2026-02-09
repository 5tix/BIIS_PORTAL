using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.bi_bsi.Report;
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Services;
using DevExpress.Web;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Net.Http;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using System.Threading;
using System.Text;
using Newtonsoft.Json.Linq;
using System.Net;
using System.Management;
using System.Web.Http;

namespace BIIS_PORTAL.bi_bsi.Services
{
    public class BSICenterService : Transaction , IBSICenterService
    {
        //Change url in Deployment
        private readonly string _url = "http://localhost:11366/api/";
        public BSICenterService()
        {
            ServicePointManager.SecurityProtocol = SecurityProtocolType.Ssl3
                                                 | SecurityProtocolType.Tls12
                                                 | SecurityProtocolType.Tls11
                                                 | SecurityProtocolType.Tls;
        }
        public async Task<IEnumerable<APIRecordsModel>> GetRecordsInformationAsync(string status)
        {
            using (var client = new HttpClient())
            {
                client.BaseAddress = new Uri(_url);
                var responseTask = await client.GetAsync($"records/GetRecordsAsync?status={ status }");
                return responseTask.IsSuccessStatusCode ? await responseTask.Content.ReadAsAsync<IEnumerable<APIRecordsModel>>() : Enumerable.Empty<APIRecordsModel>();
            }
        }
        public void Dispose()
        {
            throw new NotImplementedException();
        }
    }
}
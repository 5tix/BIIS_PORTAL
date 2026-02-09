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
using RestSharp;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Helper;
using BIIS_PORTAL.bi_bsi.RequestCommand;
using BIIS_PORTAL.bi_bsi.Report;
using BIIS_PORTAL.bi_bsi.Contract;
using BIIS_PORTAL.bi_bsi.Services;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using System.Web.Services;
using System.Web.Script.Serialization;
using System.Net.Http;
using System.Net.Http.Headers;
using Newtonsoft.Json;
using System.Threading;
using System.Xml.Serialization;
using System.Xml;
using System.Text;
using Newtonsoft.Json.Linq;
using System.Net;
using System.Management;
using static BIIS_PORTAL.bi_bsi.Services.EvaluationService;

namespace BIIS_PORTAL.bi_bsi.Admin_Issuance
{
    public partial class application_records : System.Web.UI.Page
    {
        private static bool RecordsPayment = false;
        private static BaseModel basequery;
        private static IIssuanceCommand issuance;
        private static IRecordsCommand records;
        private static IBSICenterService bsiservices;
        private static ServiceModel service;
        private static ApplicationStatusModel status;
        private static string ApplicationID;
        private static string RecordsID;


        public application_records() : base()
        {
            issuance = new IssuanceService();
            service = new ServiceModel();
            status = new ApplicationStatusModel();
            basequery = new BaseModel();
            records = new RecordsService();
            bsiservices = new BSICenterService();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            MainGrid.DataBind();
        }
        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            //API CALLL
            //var res = await bsiservices.GetRecordsInformationAsync(status.ForEvaluation);
            var res = await records.GetRecordsInformationAsync(status.ForEvaluation);
            MainGrid.DataSource = res;
        }

    }
}
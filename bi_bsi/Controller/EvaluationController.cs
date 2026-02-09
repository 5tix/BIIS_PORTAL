using System.Web.Http;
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
using BIIS_PORTAL.bi_bsi.Model;
using BIIS_PORTAL.bi_bsi.Services;
using BIIS_PORTAL.bi_bsi.Contract;

namespace BIIS_PORTAL.bi_bsi.Controller
{
    public class EvaluationController : ApiController
    {
        [Route("evaluation/getevaluationinformationasync")]
        [HttpGet]
        public async Task<IHttpActionResult> GetEvaluationInformationAsync(string status) {

            return Ok(new { NAME = "Julius John", MIDDLENAME = "Collantes", LASTNAME = "BOLA", STATUS = status });
        }
    }
}
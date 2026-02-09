using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using static BIIS_PORTAL.ecompliance.clscruisevisa;

namespace BIIS_PORTAL.ecompliance
{
    public partial class cruise_visa : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsCallback)
            {
                try
                {
                    if (hfvalues["callback"].ToString() == "sub")
                    {
                        sqlsublist.SelectParameters["REF_NO"].DefaultValue = hfvalues["refno"].ToString();
                        lblrefno.Text = "REFERENCE NO: " + hfvalues["refno"].ToString();
                        lblcruisename.Text = "SHIP NAME: " + hfvalues["vesselname"].ToString();
                        lblrepname.Text = "REPRESENTATIVE: " + hfvalues["repname"].ToString();
                        gvsublist.DataBind();
                    }
                    else if (hfvalues["callback"].ToString() == "details")
                    {
                        string[] bdate = hfvalues["bday"].ToString().Split(' ');
                        //+" " + hfvalues["mname"].ToString()
                        lblfullname.Text = "NAME: " + hfvalues["lname"].ToString() + " " + hfvalues["fname"].ToString();
                        lblcitz.Text = "CITIZENSHIP: " + hfvalues["citz"].ToString();
                        lblbday.Text = "BIRTHDATE: " + bdate[0];
                        lblgender.Text = "GENDER: " + hfvalues["gender"].ToString();
                        lblppnum.Text = "PASSPORT NO: " + hfvalues["ppnum"].ToString();
                        callApi("http://172.31.1.100/BISYSTEMCENTRAL/api/dero/v2/search_dero", hfvalues["lname"].ToString(), hfvalues["fname"].ToString(), hfvalues["ppnum"].ToString());

                    }
                }
                catch (Exception ex)
                {

                }
            }
        }

        private void callApi(string apiUrl, string lname, string fname, string ppnum)
        {
            var client = new RestClient(apiUrl);
            var request = new RestRequest();
            request.Method = Method.POST;
            request.AddHeader("Content-Type", "application/json");
            var body = new deroLoad()
            {
                PassportNo = ppnum,
                FirstName = fname,
                LastName = lname,
                ScoreLimit = "80"
            };

            request.AddJsonBody(body);
            var response = client.Execute(request);
            if (response.StatusCode == System.Net.HttpStatusCode.OK)
            {
                var result = Newtonsoft.Json.JsonConvert.DeserializeObject<List<DeroList>>(response.Content);
                gvdero.DataSource = result;
                gvdero.DataBind();
            }
        }

        private void getFileSet(string refNo)
        {
            String dbCommandString = "";
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["VAIS2TEST"].ConnectionString))
            {

                dbConnect.Open();
                dbCommandString = String.Format("SELECT FILE_BLOB FROM BI_ESERVICES.EFORMS_VC_DOCUMENTS WHERE ID = '{0}'", hfvalues["filename"].ToString());
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            viewer.PdfData = (byte[])dbReader[0];
                        }
                    }
                }
                dbConnect.Close();
            }
        }

        protected void cbpfiles_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            
            getFileSet("BI23020F57123");
        }

        protected void gvsublist_CustomColumnDisplayText(object sender, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.FieldName == "STATUS" && Convert.ToInt32(e.Value) == 0)
            {
                e.DisplayText = "FOR VERIFICATION";
            }
            else if(e.Column.FieldName == "STATUS" && Convert.ToInt32(e.Value) == 1)
            {
                e.DisplayText = "APPROVED";
            }
            else if (e.Column.FieldName == "STATUS" && Convert.ToInt32(e.Value) == 2)
            {
                e.DisplayText = "FOR COMPLIANCE";
            }
            else if (e.Column.FieldName == "STATUS" && Convert.ToInt32(e.Value) == 3)
            {
                e.DisplayText = "DISAPPROVED";
            }
        }
    }
}
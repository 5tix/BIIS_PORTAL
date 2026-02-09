using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cqss
{
    public partial class DeroCirtificate : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                var deroReport = new Dero_Report();

                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["DERO_CONN_CQ"].ConnectionString))
                {
                    var query = $"SELECT * FROM DERO_FILE_ELASTIC WHERE CTRL_NO IN  ('{Session["dero_value"]}')";
                    var deroresultid = conn.Query<class_dero>(query);
                    deroReport.objectDataSource1.DataSource = deroresultid;

                    deroReport.derocount.Text = $"******RECORD COUNT: { deroresultid.Count() } ******";
                    deroReport.verified_by.Text = Session["FULLNAME"].ToString();
                    deroReport.dateverified.Text = DateTime.Now.ToString("dd MMMM yyyy hh:mm tt");
                }

                deroReport.lbl_dero_purpose.Text = Session["dero_purpose_value"].ToString();
                deroReport.lbl_dero_remarks.Text = Session["dero_remarks"].ToString();
                


                deroReport.CreateDocument();
                deroDocViewer.Report = deroReport;
               

            }




        }
    }
}
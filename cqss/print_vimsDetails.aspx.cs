using DevExpress.XtraReports.UI;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Dapper;
using BIIS_PORTAL.cqss;

namespace BIIS_PORTAL.cqss
{
    public partial class print_vimsDetails : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var collvims = new Vims_Report();

             var applicid = Request.QueryString["APPLIC_ID"].ToString();
            //Request.QueryString["APPLIC_ID"].ToString();
            ////Session["applic_id"]

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["Vims_CONN_CQ"].ConnectionString))
            {
                var query = $"Select * from CONSO_OR_MSTR WHERE APPLIC_ID = ('{applicid}') AND OR_TYPE = 'M'";
                var resultid = conn.Query<VimsResponse>(query);
                collvims.objectDataSource1.DataSource = resultid;


                var queryEXPR = $"SELECT CONSO_OR_MSTR.APPLIC_ID, CONSO_OR_MSTR.ORNO, CONSO_OR_MSTR.ORDATE, CONSO_OR_MSTR.ORAMT, CONSO_OR_MSTR.TELLER, VISA_VALIDITY.VALIDUNTIL, CONSO_OR_MSTR.REMARKS FROM CONSO_OR_MSTR FULL OUTER JOIN VISA_VALIDITY  ON CONSO_OR_MSTR.APPLIC_ID = VISA_VALIDITY.APPLIC_ID WHERE CONSO_OR_MSTR.APPLIC_ID = ('{applicid}') AND CONSO_OR_MSTR.OR_TYPE = 'E'";
                var resultidEXPR = conn.Query<VimsResponseExpr>(queryEXPR);
                collvims.objectDataSource2.DataSource = resultidEXPR;

                var queryDETAILS = $"SELECT ITEM_DESC, AMOUNT FROM CONSO_OR_DETAILS WHERE APPLIC_ID = ('{applicid}')";
                var resultidDETAILS = conn.Query<VimsPaymentDetails>(queryDETAILS);
                collvims.objectDataSource3.DataSource = resultidDETAILS;

            }

            collvims.verifiedby.Text = Session["FULLNAME"].ToString();
            collvims.dateverified.Text = DateTime.Now.ToString("dd MMMM yyyy hh:mm tt");

            collvims.CreateDocument();
            ASPxDocumentViewer1.Report = collvims;
        }
    }
}
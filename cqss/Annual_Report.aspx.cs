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
    public partial class Annual_Report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var collAnnual = new Annual_cert();

            var applicidAnnual = Request.QueryString["ID"].ToString();
            
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString))
            {
                var query = $"SELECT A.ID, A.ICARD_NO, B.VISA_TYPE, B.LAST_NAME, B.FIRST_NAME, B.MIDDLE_NAME, B.DOB, B.GENDER, B.COUNTRY_CITIZENSHIP, A.MODIFIED FROM APPS A INNER JOIN ARIS_PROFILE B ON A.PROFILE_ID = B.REG_ID WHERE A.ID = ('{applicidAnnual}')";
                
                var resultid = conn.Query<AnnualResponse>(query);
                collAnnual.objectDataSource1.DataSource = resultid;

                var querydetails = $"SELECT A.APP_ID, B.NAME, A.QTY, A.ITEM_FEE, (A.QTY * A.ITEM_FEE) AS TOTAL_FEE FROM APP_FEES A INNER JOIN ITM_FEES B ON A.ITMFEE_ID = B.ID WHERE APP_ID = ('{applicidAnnual}') AND STATUS = 'PAID'";
                var resultidEXPR = conn.Query<AnnualDetailResponse>(querydetails);
                collAnnual.objectDataSource2.DataSource = resultidEXPR;
            }

            collAnnual.verifiedby.Text = Session["FULLNAME"].ToString();
            collAnnual.dateverified.Text = DateTime.Now.ToString("dd MMMM yyyy hh:mm tt");

            collAnnual.CreateDocument();
            ASPxDocumentViewer1.Report = collAnnual;
        }
    }
}
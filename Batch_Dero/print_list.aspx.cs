using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.batchdero
{
    public partial class print_list : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            var _rec = new batch_dero_report();
           // Session["DATE_FROM"] 
           // Session["DATE_TO"] 

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_APPLIC_OracleDataAccessClient"].ConnectionString))
            {
                var query = $"SELECT * FROM TEMP_BATCH_DERO WHERE USER_ID = '{Session["USER_ID"]}' AND ( DATE_CREATED BETWEEN TO_DATE('{Session["DATE_FROM"]}', 'MM/DD/YYYY') AND TO_DATE('{Session["DATE_TO"]}', 'MM/DD/YYYY'))";
                var resultid = conn.Query<ReportResponse>(query);
                _rec.objectDataSource1.DataSource = resultid;
            }


            _rec.CreateDocument();
            ASPxDocumentViewer1.Report = _rec;
        }
    }
}
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.obs_override
{
    public partial class print_transmittal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            //// KAILANGAN KO DITO UNG NAPILI LANG ANG PRINT

            if (IsPostBack)
            {
                var _rec = new obs_transmittal();

                if (Session["FLAG"] == "1")
                {
                    using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_DBA_OracleDataAccessClient"].ConnectionString))
                    {
                        var query = $"SELECT * FROM AGENDA_LIST_VIEW WHERE STATUS = '1' AND APPLIC_ID IN ('{Session["APPLIC_IMP"]}')";
                        var resultid = conn.Query<agenda_result>(query);
                        _rec.objectDataSource1.DataSource = resultid;
                    }
                }
                else 
                {
                    //// MAY MGA APPLIC_ID NA HINDI NALABAS SA REPORT
                    using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BIVAIS_DBA_OracleDataAccessClient"].ConnectionString))
                    {
                        var query = $"SELECT * FROM AGENDA_LIST_VIEW WHERE APPLIC_ID IN ('{Session["applic_value"]}')";
                        var resultid = conn.Query<agenda_result>(query);
                        _rec.objectDataSource1.DataSource = resultid;
                    }
                }
                _rec.CreateDocument();
                ASPxDocumentViewer1.Report = _rec;
            }
        }
    }
}
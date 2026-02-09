using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cash
{
    public partial class print_airport_misc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var collair = new collection_report_airport();
            
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CASH_NEW_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT FULLNAME FROM AIRPORT_USERS WHERE USERNAME = '{0}'", Session["tellerAIR"]);

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                           // collair.teller_signature.Text = dr["FULLNAME"].ToString();
                            collair.TELLER_TXT.Text = dr["FULLNAME"].ToString();

                        }
                    }
                }
            }

            var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X2 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X3 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X4 = new DevExpress.DataAccess.Sql.QueryParameter();

            X1.Name = "date_fromAIR";
            X2.Name = "date_toAIR";
            X3.Name = "portAIR";
            X4.Name = "tellerAIR";

            X1.Value = Session["star_dateAIR"];
            X2.Value = Session["end_dateAIR"];
            X3.Value = Session["code_locationAIR"];
            X4.Value = Session["tellerAIR"];

            collair.sqlDataSource1.Queries[0].Parameters.Clear();
            collair.sqlDataSource1.Queries[0].Parameters.Add(X1);
            collair.sqlDataSource1.Queries[0].Parameters.Add(X2);
            collair.sqlDataSource1.Queries[0].Parameters.Add(X3);
            collair.sqlDataSource1.Queries[0].Parameters.Add(X4);


            if (Session["star_dateAIR"].ToString() == Session["end_dateAIR"].ToString())
            {
                collair.col_date_start.Text = Session["star_dateAIR"].ToString();
            }
            else
            {
                collair.col_date_start.Text =Session["star_dateAIR"].ToString() + " - " + Session["end_dateAIR"].ToString();
            }

            collair.office_loc_name.Text = Session["code_locationAIR"].ToString();
            collair.prepared_by.Text = Session["FULLNAME"].ToString();
            collair.sqlDataSource1.Fill();
            
            collair.CreateDocument();
            ASPxDocumentViewer1.Report = collair;
            
        }
    }
}
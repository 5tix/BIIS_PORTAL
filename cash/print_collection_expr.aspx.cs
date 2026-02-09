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
    public partial class print_collection_expr : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var col = new collection_report_expr();

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CASH_NEW_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT FULLNAME FROM SUBPORT_USER_MSTR_VIEW WHERE USERNAME = '{0}'", Session["tellerval"]);

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                           // col.teller_signature.Text = dr["FULLNAME"].ToString();
                            col.TELLERTXT.Text = dr["FULLNAME"].ToString();

                        }
                    }
                }
            }




            var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X2 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X3 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X4 = new DevExpress.DataAccess.Sql.QueryParameter();

            X1.Name = "datefrom";
            X2.Name = "dateto";
            X3.Name = "txtlocationcode";
            X4.Name = "txtteller";

            X1.Value = Session["stardate"];
            X2.Value = Session["enddate"];
            X3.Value = Session["codelocation"];
            X4.Value = Session["tellerval"];

            col.sqlDataSource1.Queries[0].Parameters.Clear();

            col.sqlDataSource1.Queries[0].Parameters.Add(X1);
            col.sqlDataSource1.Queries[0].Parameters.Add(X2);
            col.sqlDataSource1.Queries[0].Parameters.Add(X3);
            col.sqlDataSource1.Queries[0].Parameters.Add(X4);
            col.sqlDataSource1.Fill();
            col.preparedby.Text = Session["FULLNAME"].ToString();
            col.CreateDocument();
            ASPxDocumentViewer1.Report = col;



        }
    }
}
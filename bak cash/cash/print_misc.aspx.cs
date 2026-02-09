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
    public partial class print_misc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var coll = new collection_report();


            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CASH_NEW_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT FULLNAME FROM SUBPORT_USER_MSTR_VIEW WHERE USERNAME = '{0}'", Session["teller_val"]);

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            coll.teller_signature.Text =  dr["FULLNAME"].ToString();
                            coll.TELLER_TXT.Text = dr["FULLNAME"].ToString();
                            
                        }
                    }
                }
            }
            
            var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X2 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X3 = new DevExpress.DataAccess.Sql.QueryParameter();
            var X4 = new DevExpress.DataAccess.Sql.QueryParameter();

            X1.Name = "date_from";
            X2.Name = "date_to";
            X3.Name = "txt_location_code";
            X4.Name = "txt_teller";

            X1.Value = Session["star_date"];
            X2.Value = Session["end_date"];
            X3.Value = Session["code_location"];
            X4.Value = Session["teller_val"];
            
            coll.sqlDataSource1.Queries[0].Parameters.Clear();
            
            coll.sqlDataSource1.Queries[0].Parameters.Add(X1);
            coll.sqlDataSource1.Queries[0].Parameters.Add(X2);
            coll.sqlDataSource1.Queries[0].Parameters.Add(X3);
            coll.sqlDataSource1.Queries[0].Parameters.Add(X4);


            if (Session["star_date"].ToString() == Session["end_date"].ToString())
            {
        
                coll.col_date_start.Value = Session["star_date"].ToString();
            }
            else
            {
                coll.col_date_start.Text = Session["star_date"].ToString() + " - " + Session["end_date"].ToString();
            }
           // coll.TELLER_TXT.Text = Session["teller_val"].ToString();
         //  coll.office_loc.Text = 
            coll.prepared_by.Text = Session["FULLNAME"].ToString();
            coll.sqlDataSource1.Fill();
            
            coll.CreateDocument();
            ASPxDocumentViewer1.Report = coll;



        }
    }
}
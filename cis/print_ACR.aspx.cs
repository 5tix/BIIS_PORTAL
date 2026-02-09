using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cis
{
    public partial class print_ACR : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var _ACR = new ACR_cert();
            

            var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            X1.Name = "icard";
            X1.Value = Session["icard"].ToString();
            _ACR.sqlDataSource1.Queries[0].Parameters.Clear();
            _ACR.sqlDataSource1.Queries[1].Parameters.Clear();
            _ACR.sqlDataSource1.Queries[2].Parameters.Clear();
            _ACR.sqlDataSource1.Queries[3].Parameters.Clear();
            _ACR.sqlDataSource1.Queries[0].Parameters.Add(X1);
            _ACR.sqlDataSource1.Queries[1].Parameters.Add(X1);
            _ACR.sqlDataSource1.Queries[2].Parameters.Add(X1);
            _ACR.sqlDataSource1.Queries[3].Parameters.Add(X1);
            _ACR.sqlDataSource1.Fill();

            
            
            _ACR.label_name.Text = string.Format("Records sufficiently establish {0} residence under RA 7919; hence, we grant {0} RA7919 restamping application", Session["name_acr_label"]);
            
            _ACR.CreateDocument();
            ASPxDocumentViewer1.Report = _ACR;

           



        }
    }
}
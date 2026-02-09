using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ccs_gratis
{
    public partial class print_RA7919 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            // ----------------------------------------------- start RA7919-----------------------------------------------------//
            var _cert = new RA7919_card();
            _cert.issue_date.Text = DateTime.Now.ToString("dd MMM yyyy");
            var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            X1.Name = "acr_no";
            X1.Value = Session["acr_no"].ToString();
            _cert.sqlDataSource1.Queries[0].Parameters.Clear();
            _cert.sqlDataSource1.Queries[1].Parameters.Clear();
            _cert.sqlDataSource1.Queries[0].Parameters.Add(X1);
            _cert.sqlDataSource1.Queries[1].Parameters.Add(X1);
            _cert.sqlDataSource1.Fill();
            
            _cert.CreateDocument();
            ASPxDocumentViewer1.Report = _cert;
            // ----------------------------------------------- end RA7919-----------------------------------------------------//
            

        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cis
{
    public partial class print_ICARD : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var _icard = new ICARD_cert();


            var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            X1.Name = "acrIcard";
            X1.Value = Session["acrIcard"].ToString();
            _icard.sqlDataSource1.Queries[0].Parameters.Clear();
           // _icard.sqlDataSource1.Queries[1].Parameters.Clear();
            _icard.sqlDataSource1.Queries[0].Parameters.Add(X1);
           // _icard.sqlDataSource1.Queries[1].Parameters.Add(X1);
            _icard.sqlDataSource1.Fill();

            
            _icard.CreateDocument();
            ASPxDocumentViewer1.Report = _icard;


        }
    }
}
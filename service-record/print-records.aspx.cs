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

namespace BIIS_PORTAL.service_record
{
    public partial class print_records : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {

            var _cert = new service_record_cert();

            //DATA TABLE PARAMETER//
           var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            X1.Name = "data1";
            X1.Value = Session["service_data"].ToString();
            _cert.sqlDataSource1.Queries[0].Parameters.Clear();
            _cert.sqlDataSource1.Queries[1].Parameters.Clear();
            _cert.sqlDataSource1.Queries[0].Parameters.Add(X1);
            _cert.sqlDataSource1.Queries[1].Parameters.Add(X1);
            _cert.sqlDataSource1.Fill();
            _cert.DATA_TIME.Text = DateTime.Now.ToString("MMMM dd, yyyy");
                
                List<object> dc_similar_details = (List<object>)Session["value_remarks"];
                
                _cert.remarks.Text = String.Join(Environment.NewLine, dc_similar_details);

                var user_sign = Session["service_data"].ToString();




                if (user_sign == "F288E4B1C02F4DEB916B555477DD3122")
                {
                    _cert.txt_signature.Text = "THELMA DG. GUIRITAN";
                    _cert.xrLabel35.Text = "Acting Chief, Personnel Section";

                }
              
               
            _cert.CreateDocument();
            ASPxDocumentViewer1.Report = _cert;

            }

            catch (Exception)
            {

            }
        }
    }
}
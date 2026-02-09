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

namespace BIIS_PORTAL.RIMS
{
    public partial class rims_transmital : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {


            var _rec = new transmittal();

            ////APPLIC_TRANSMIT
            //Session["GFDGDG"] = "2019276162,2019275357";

            //var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
            //X1.Name = "APPLIC_TRANSMIT";
            //X1.Value = Session["GFDGDG"];
            //    //Session["transmit_data"].ToString();
            //_rec.sqlDataSource1.Queries[0].Parameters.Clear();
            //_rec.sqlDataSource1.Queries[0].Parameters.Add(X1);
            //_rec.sqlDataSource1.Fill();

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT CLUSTER_NAME FROM DIVISION_CLUSTER WHERE ID = (SELECT PRESENT_DIV_CLUSTER FROM EMP_INFO WHERE USER_ID = '{0}')", Session["USER_ID"]);
                    
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            _rec.office_location.Text = dr["CLUSTER_NAME"].ToString();
                           

                        }
                    }
                }
            }

            //Convert.ToDateTime(Session["DATE_FROMD"]).ToString("dd-MMM-yy").ToUpper()
            // Session["DATE_FROMD"] = a;...................
            // Session["DATE_TOD"] = b;
            _rec.date_from_to.Text =Session["DATE_FROMD"] + " TO " + Session["DATE_TOD"];
           // _rec.office_location.Text = Session["EMP_PRESENT_DIV_CLUSTER"].ToString();
            _rec.record_type.Text = Session["application_desc"].ToString();

            List<object> record_list = (List<object>)Session["transmit_data"];
           _rec.record_count.Text = record_list.Count().ToString();
            foreach (object itemlist in record_list)
            {
                IList item = itemlist as IList;

                XRTableRow xrrow = new XRTableRow();

                XRTableCell xrcell = new XRTableCell();
               xrcell.WidthF = 78.0F;
                xrcell.Text = item[0].ToString();
                xrrow.Cells.Add(xrcell);


                xrcell = new XRTableCell();
               xrcell.WidthF = 115.0F;
                xrcell.Text = item[1].ToString();
                xrrow.Cells.Add(xrcell);


                xrcell = new XRTableCell();
                xrcell.WidthF = 66.0F;
                xrcell.Text = Convert.ToDateTime(item[2]).ToString("dd-MMM-yy").ToUpper();
                //  Convert.ToDateTime(Session["star_date"]).ToString("dd-MMM-yy").ToUpper();
                xrrow.Cells.Add(xrcell);

                xrcell = new XRTableCell();
                xrcell.WidthF = 64.0F;
                xrcell.Text = item[3].ToString();
                xrrow.Cells.Add(xrcell);


                xrcell = new XRTableCell();
                xrcell.WidthF = 59.5F;
                xrcell.Text = item[4].ToString();
                xrrow.Cells.Add(xrcell);


                _rec.xrTable2.Rows.Add(xrrow);
            }
        
            _rec.prepared_by.Text = Session["FULLNAME"].ToString();
           // _rec.emp_item.Text = Session["EMP_PLANTILLA"].ToString() + "";
            _rec.item_desc.Text = Session["text_desc"].ToString();
            _rec.fullname_note.Text = Session["note_fullname"].ToString();
            
            _rec.CreateDocument();
            ASPxDocumentViewer1.Report = _rec;
            
        }
    }
}
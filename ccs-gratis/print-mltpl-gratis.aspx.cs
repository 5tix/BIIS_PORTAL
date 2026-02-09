using System;
using System.Configuration;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using BIIS_PORTAL._1Public;

namespace BIIS_PORTAL.ccs_gratis
{
    public partial class print_mltpl_gratis : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            string count = "";

            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CCS_GRATIS_OracleDataAccessClient"].ConnectionString))
            {
                conn.Open();
                using (OracleCommand cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = string.Format("SELECT COUNT(GROUP_ID) FROM GRATIS_PROFILE_DATA WHERE GROUP_ID = '{0}'", Session["group_id"]);

                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        while (dr.Read())
                        {
                            count = dr.GetValue(0).ToString();
                        }
                    }
                    if (count != "1")
                    {
                        var _cert = new mltpl_gratis();

                        _cert.head_date.Text = DateTime.Now.ToString("dd MMMM yyyy");

                        cmd.Parameters.Clear();
                        cmd.CommandText = string.Format("SELECT  TDATE_FROM, TDATE_TO FROM GRATIS_PROFILE_DATA WHERE GROUP_ID = '{0}'", Session["group_id"]);

                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                _cert.arrival_s.Text = string.Format("from {0} to {1}", Convert.ToDateTime(dr.GetValue(0)).ToString("dd MMMM yyyy"), Convert.ToDateTime(dr.GetValue(1)).ToString("dd MMMM yyyy"));
                                _cert.departure_s.Text = string.Format("from {0} to {1}", Convert.ToDateTime(dr.GetValue(0)).ToString("dd MMMM yyyy"), Convert.ToDateTime(dr.GetValue(1)).ToString("dd MMMM yyyy"));
                                ;
                            }
                        }
                        var X1 = new DevExpress.DataAccess.Sql.QueryParameter();
                        X1.Name = "data_group";
                        X1.Value = Session["group_id"].ToString();
                        _cert.sqlDataSource1.Queries[0].Parameters.Clear();
                        _cert.sqlDataSource1.Queries[0].Parameters.Add(X1);

                        _cert.sqlDataSource1.Fill();
                        _cert.CreateDocument();
                        ASPxDocumentViewer1.Report = _cert;

                    }
                    else
                    {

                        var _cert1 = new single_gratis();
                        _cert1.g_head_date.Text = DateTime.Now.ToString("dd MMMM yyyy");
                        cmd.Parameters.Clear();
                        cmd.CommandText = string.Format("SELECT GROUP_ID, FULLNAME, BDATE, TDATE_FROM, TDATE_TO, REQ_PURPOSE, VERIFIED_BY, DATE_VERIFIED FROM GRATIS_PROFILE_DATA WHERE GROUP_ID = '{0}'", Session["group_id"]);

                        using (OracleDataReader dr = cmd.ExecuteReader())
                        {
                            while (dr.Read())
                            {
                                _cert1.g_control_no.Text = dr.GetValue(0).ToString();
                                _cert1.g_body1.Text = string.Format("            THIS IS TO CERTIFY the name {0} born on {1} DOES NOT APPEAR in our available Computer Database File of  ", dr.GetValue(1).ToString(), Convert.ToDateTime(dr.GetValue(2)).ToString("dd MMMM yyyy"));
                                _cert1.arrival.Text = string.Format("from {0} to {1}", Convert.ToDateTime(dr.GetValue(3)).ToString("dd MMMM yyyy"), Convert.ToDateTime(dr.GetValue(4)).ToString("dd MMMM yyyy"));
                                _cert1.departure.Text = string.Format("from {0} to {1}", Convert.ToDateTime(dr.GetValue(3)).ToString("dd MMMM yyyy"), Convert.ToDateTime(dr.GetValue(4)).ToString("dd MMMM yyyy"));
                                _cert1.g_body2.Text = string.Format("{0}", dr.GetValue(5).ToString());
                                _cert1.verified_by.Text = dr.GetValue(6).ToString();
                                _cert1.date_verified.Text = Convert.ToDateTime(dr.GetValue(7)).ToString("dd MMMM yyyy");

                            }
                        }
                        _cert1.CreateDocument();
                        ASPxDocumentViewer1.Report = _cert1;
                    }

                }

            }

        }
    }
}
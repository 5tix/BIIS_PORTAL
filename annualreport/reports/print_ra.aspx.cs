using BIIS_PORTAL.XtraReport.CASH;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport.reports
{
    public partial class print_ra : System.Web.UI.Page
    {
        cash_ra annual_ra = new cash_ra();
        //header
        string ra_no = "2021-097";
        string date_collection = DateTime.Now.ToString();
        string date_remittance = "asdasdsa";
        //left side
        int amount_628 = 1000;
        int amount_629 = 5000;
        int amount_total = 0;
        int amount_131 = 750;
        int amount_total_2 = 0;
        //right side
        int deno_1000 = 10;
        int deno_500 = 9;
        int deno_200 = 8;
        int deno_100 = 7;
        int deno_50 = 6;
        int deno_20 = 5;
        int deno_10 = 4;
        int deno_coins = 0;

        int total_deno_1000 = 0;
        int total_deno_500 = 0;
        int total_deno_200 = 0;
        int total_deno_100 = 0;
        int total_deno_50 = 0;
        int total_deno_20 = 0;
        int total_deno_10 = 0;

        int total_deno = 0;
        int total_deposit = 0;
        //footer
        string or_no = null;
        string eor_no = null;
        string user_fullname = "Kapitan T. Utan";
        int exp = 0;
        double expperc = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            //header
            ra_no = Request.QueryString["i"];
            date_collection = Request.QueryString["r"];
            date_remittance = Request.QueryString["j"];
            //left side
            amount_628 = Convert.ToInt32(Request.QueryString["d"]);
            amount_629 = Convert.ToInt32(Request.QueryString["e"]);
            amount_total = amount_628 + amount_629;
            amount_131 = Convert.ToInt32(Request.QueryString["f"]);
            amount_total_2 = amount_total+ amount_131;
            //right side
            deno_1000 = Convert.ToInt32(Request.QueryString["k"]);
            deno_500 = Convert.ToInt32(Request.QueryString["l"]);
            deno_200 = Convert.ToInt32(Request.QueryString["m"]);
            deno_100 = Convert.ToInt32(Request.QueryString["n"]);
            deno_50 = Convert.ToInt32(Request.QueryString["o"]);
            deno_20 = Convert.ToInt32(Request.QueryString["p"]);
            deno_10 = Convert.ToInt32(Request.QueryString["q"]);
            deno_coins = Convert.ToInt32(Request.QueryString["v"]);

            total_deno_1000 = 1000 * deno_1000;
            total_deno_500 = 500 * deno_500;
            total_deno_200 = 200 * deno_200;
            total_deno_100 = 100 * deno_100;
            total_deno_50 = 50 * deno_50;
            total_deno_20 = 20 * deno_20;
            total_deno_10 = 10 * deno_10;

            total_deno = total_deno_1000 + total_deno_500 + total_deno_200 + total_deno_100 + total_deno_50 + total_deno_20 + total_deno_10 + deno_coins;
            total_deposit = total_deno;
            //footer
            exp = Convert.ToInt32(Request.QueryString["s"]);
            expperc = exp * 0.11;
            user_fullname = Request.QueryString["a"];
            or_no = string.Format("{0} - {1}", Request.QueryString["b"], Request.QueryString["c"].Substring(12, 5));
            if (exp > 0)
            {
                eor_no = string.Format("{0} - {1}", Request.QueryString["t"], Request.QueryString["u"].Substring(12, 5));
            }


            //header
            annual_ra.Parameters["ra_no"].Value = ra_no;
            annual_ra.Parameters["date_collection"].Value = date_collection;
            annual_ra.Parameters["date_remittance"].Value = date_remittance;
            //left side
            annual_ra.Parameters["amount_628"].Value = amount_628;
            annual_ra.Parameters["amount_629"].Value = amount_629;
            annual_ra.Parameters["amount_total"].Value = amount_total;
            annual_ra.Parameters["amount_131"].Value = amount_131;
            annual_ra.Parameters["amount_total_2"].Value = amount_total_2;
            //right side
            annual_ra.Parameters["deno_1000"].Value = deno_1000;
            annual_ra.Parameters["deno_500"].Value = deno_500;
            annual_ra.Parameters["deno_200"].Value = deno_200;
            annual_ra.Parameters["deno_100"].Value = deno_100;
            annual_ra.Parameters["deno_50"].Value = deno_50;
            annual_ra.Parameters["deno_20"].Value = deno_20;
            annual_ra.Parameters["deno_10"].Value = deno_10;
            annual_ra.Parameters["deno_coins"].Value = deno_coins;

            annual_ra.Parameters["total_deno_1000"].Value = total_deno_1000;
            annual_ra.Parameters["total_deno_500"].Value = total_deno_500;
            annual_ra.Parameters["total_deno_200"].Value = total_deno_200;
            annual_ra.Parameters["total_deno_100"].Value = total_deno_100;
            annual_ra.Parameters["total_deno_50"].Value = total_deno_50;
            annual_ra.Parameters["total_deno_20"].Value = total_deno_20;
            annual_ra.Parameters["total_deno_10"].Value = total_deno_10;

            annual_ra.Parameters["total_deno"].Value = total_deno;
            annual_ra.Parameters["total_deposit"].Value = total_deposit;
            //footer
            annual_ra.Parameters["or_no"].Value = or_no;
            annual_ra.Parameters["eor_no"].Value = eor_no;
            annual_ra.Parameters["user_fullname"].Value = user_fullname;


            annual_ra.CreateDocument();
            if (exp > 0)
            {
                GenerateExpress();
            }

            ReportViewer1.Report = annual_ra;
        }

        void GenerateExpress()
        {
            cash_ra_exp annual_exp = new cash_ra_exp();
            //header
            annual_exp.Parameters["ra_no"].Value = ra_no;
            annual_exp.Parameters["date_collection"].Value = date_collection;
            annual_exp.Parameters["date_remittance"].Value = date_remittance;
            //left side
            annual_exp.Parameters["express_perc"].Value = expperc;
            annual_exp.Parameters["amount_total_2"].Value = expperc;
            //right side
            deno_1000 = Convert.ToInt32(Request.QueryString["xa"]);
            deno_500 = Convert.ToInt32(Request.QueryString["xb"]);
            deno_200 = Convert.ToInt32(Request.QueryString["xc"]);
            deno_100 = Convert.ToInt32(Request.QueryString["xd"]);
            deno_50 = Convert.ToInt32(Request.QueryString["xe"]);
            deno_20 = Convert.ToInt32(Request.QueryString["xf"]);
            deno_10 = Convert.ToInt32(Request.QueryString["xg"]);
            deno_coins = Convert.ToInt32(Request.QueryString["xh"]);

            total_deno_1000 = 1000 * deno_1000;
            total_deno_500 = 500 * deno_500;
            total_deno_200 = 200 * deno_200;
            total_deno_100 = 100 * deno_100;
            total_deno_50 = 50 * deno_50;
            total_deno_20 = 20 * deno_20;
            total_deno_10 = 10 * deno_10;

            total_deno = total_deno_1000 + total_deno_500 + total_deno_200 + total_deno_100 + total_deno_50 + total_deno_20 + total_deno_10 + deno_coins;
            total_deposit = total_deno;

            annual_exp.Parameters["deno_1000"].Value = deno_1000;
            annual_exp.Parameters["deno_500"].Value = deno_500;
            annual_exp.Parameters["deno_200"].Value = deno_200;
            annual_exp.Parameters["deno_100"].Value = deno_100;
            annual_exp.Parameters["deno_50"].Value = deno_50;
            annual_exp.Parameters["deno_20"].Value = deno_20;
            annual_exp.Parameters["deno_10"].Value = deno_10;
            annual_exp.Parameters["deno_coins"].Value = deno_coins;

            annual_exp.Parameters["total_deno_1000"].Value = total_deno_1000;
            annual_exp.Parameters["total_deno_500"].Value = total_deno_500;
            annual_exp.Parameters["total_deno_200"].Value = total_deno_200;
            annual_exp.Parameters["total_deno_100"].Value = total_deno_100;
            annual_exp.Parameters["total_deno_50"].Value = total_deno_50;
            annual_exp.Parameters["total_deno_20"].Value = total_deno_20;
            annual_exp.Parameters["total_deno_10"].Value = total_deno_10;

            annual_exp.Parameters["total_deno"].Value = total_deno;
            annual_exp.Parameters["total_deposit"].Value = total_deposit;
            //footer
            annual_exp.Parameters["or_no"].Value = or_no;
            annual_exp.Parameters["eor_no"].Value = eor_no;
            annual_exp.Parameters["express_full"].Value = exp;
            annual_exp.Parameters["user_fullname"].Value = user_fullname;

            annual_exp.CreateDocument();
            annual_ra.ModifyDocument(x => { x.AddPages(annual_exp.Pages); });
        }


        protected void ReportViewer1_CacheReportDocument(object sender, DevExpress.XtraReports.Web.CacheReportDocumentEventArgs e)
        {
            e.Key = Guid.NewGuid().ToString();
            Page.Session[e.Key] = e.SaveDocumentToMemoryStream();
        }
        protected void ReportViewer1_RestoreReportDocumentFromCache(object sender, DevExpress.XtraReports.Web.RestoreReportDocumentFromCacheEventArgs e)
        {
            Stream stream = Page.Session[e.Key] as Stream;
            if (stream != null)
                e.RestoreDocumentFromStream(stream);
        }
    }
}
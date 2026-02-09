using Dapper;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_stats
{
    public partial class transaction_stats : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            // ito ung new transaction stats
            //

            if (dateFrom.Text == "")
            {
                //dateFrom.Value = DateTime.Now;
                dateFrom.Value = new DateTime(2023, 05, 1);
                dateTo.Value = DateTime.Now;
            }

            var from = dateFrom.Date.ToString("yyyyMMdd");
            var to = dateTo.Date.ToString("yyyyMMdd");

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CASH_NEW_OracleDataAccessClient"].ConnectionString))
            {
                 transaction(conn);

                Session["DATEFROM"] = from;
                Session["DATETO"] = to;

            }

            void transaction(OracleConnection conn)
            {

                var dsmisc = conn.Query<transactions>("SELECT APPLIC_DESC,LOCATION_NAME ,ORDATE ,OR_TYPE, SUM(ORAMT) AS AMOUNT, Count(1) AS ITEM_COUNT FROM OR_MSTR WHERE ORDATE BETWEEN TO_DATE(:DATEFROM, 'YYYYMMDD') AND TO_DATE(:DATETO, 'YYYYMMDD')  AND ORSTAT = 'RELEASED'  GROUP BY APPLIC_DESC,ORDATE, OR_TYPE, LOCATION_NAME ORDER BY APPLIC_DESC, ORDATE", new { DATEFROM = from, DATETO = to });

                /// first pie
                var dstop10office = dsmisc.GroupBy(g => new { g.LOCATION_NAME }).Select(s => new
                {
                    s.Key.LOCATION_NAME,
                    ITEM_COUNT = s.Sum(x => x.ITEM_COUNT)
                });
                /// first pie
                charttopoffice.DataSource = dstop10office.OrderByDescending(o => o.ITEM_COUNT).Take(10);
                charttopoffice.DataBind();

                var dstop10transaction = dsmisc.GroupBy(g => new { g.APPLIC_DESC }).Select(s => new
                {
                    s.Key.APPLIC_DESC,
                    ITEM_COUNT = s.Sum(x => x.ITEM_COUNT)
                });

                // second pie
                charttotransaction.DataSource = dstop10transaction.OrderByDescending(o => o.ITEM_COUNT).Take(10);
                charttotransaction.DataBind();

                //// third pie
                var dstotaltransaction = dsmisc.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                    TOTAL = s.Sum(x => x.ITEM_COUNT)

                }).ToList<dynamic>();
                //// third pie
                totaltransaction.DataSource = dstotaltransaction.OrderBy(o => o.ORDATE);
                totaltransaction.DataBind();

                var dsortotaltransaction = dsmisc.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                    ALLOR = s.Sum(sum => sum.AMOUNT),
                   
                }).ToList<dynamic>();

                miscandexprcollectioncombine.DataSource = dsortotaltransaction.OrderBy(o => o.ORDATE);
                miscandexprcollectioncombine.DataBind();

                ///// fourt total transaction misc and expr
                ///
                var dsmisctotaltransaction = dsmisc.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                    ORMISC = s.Where(w => w.OR_TYPE == "M").Sum(sum => sum.AMOUNT),
                    OREXPR = s.Where(w => w.OR_TYPE == "E").Sum(sum => sum.AMOUNT),
                    //TOTAL = s.Sum(x => x.AMOUNT)

                }).ToList<dynamic>();

                miscandexprtotaltransaction.DataSource = dsmisctotaltransaction.OrderBy(o => o.ORDATE);
                miscandexprtotaltransaction.DataBind();
            }
        }

        public class transactions
        {
            public string LOCATION_NAME { get; set; }
            public string APPLIC_DESC { get; set; }
            public DateTime ORDATE { get; set; }
            public float AMOUNT { get; set; }
            public int ITEM_COUNT { get; set; }
            public string OR_TYPE { get; set; }
        }

        protected void cb_loadperoffice_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var A = Session["DATEFROM"];
            var B = Session["DATETO"];


            var location_code =  office_location.SelectedItem.GetFieldValue("LOCATION_CODE").ToString();

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CASH_NEW_OracleDataAccessClient"].ConnectionString))
            {
                var dsmisc = conn.Query<transactions>("SELECT APPLIC_DESC,LOCATION_NAME ,ORDATE ,OR_TYPE, SUM(ORAMT) AS AMOUNT, Count(1) AS ITEM_COUNT FROM OR_MSTR WHERE ORDATE BETWEEN TO_DATE(:DATEFROM, 'YYYYMMDD') AND TO_DATE(:DATETO, 'YYYYMMDD') AND LOCATION_CODE = :LOC_CODE AND ORSTAT = 'RELEASED'  GROUP BY APPLIC_DESC,ORDATE, OR_TYPE, LOCATION_NAME ORDER BY APPLIC_DESC, ORDATE", new { DATEFROM = A, DATETO = B , LOC_CODE = location_code});

                var dstop10transaction = dsmisc.GroupBy(g => new { g.APPLIC_DESC }).Select(s => new
                {
                    s.Key.APPLIC_DESC,
                    ITEM_COUNT = s.Sum(x => x.ITEM_COUNT)
                });

                // second pie
                office_transaction.DataSource = dstop10transaction.OrderByDescending(o => o.ITEM_COUNT).Take(10);
                office_transaction.DataBind();

                //// third pie
                var dstotaltransaction = dsmisc.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                    TOTAL = s.Sum(x => x.ITEM_COUNT)

                }).ToList<dynamic>();
                //// third pie
                office_totaltransactionperday.DataSource = dstotaltransaction.OrderBy(o => o.ORDATE);
                office_totaltransactionperday.DataBind();

                var dsortotaltransaction = dsmisc.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                    ALLOR = s.Sum(sum => sum.AMOUNT),

                }).ToList<dynamic>();

                office_totalcollectionexp_misc.DataSource = dsortotaltransaction.OrderBy(o => o.ORDATE);
                office_totalcollectionexp_misc.DataBind();

                ///// fourt total transaction misc and expr
                ///
                var dsmisctotaltransaction = dsmisc.GroupBy(g => new { g.ORDATE }).Select(s => new
                {
                    ORDATE = s.Key.ORDATE,
                    MONTH_DAY = s.Key.ORDATE.ToString("MM.dd"),
                    ORMISC = s.Where(w => w.OR_TYPE == "M").Sum(sum => sum.AMOUNT),
                    OREXPR = s.Where(w => w.OR_TYPE == "E").Sum(sum => sum.AMOUNT),
                    //TOTAL = s.Sum(x => x.AMOUNT)

                }).ToList<dynamic>();

                office_misc_expr_collection.DataSource = dsmisctotaltransaction.OrderBy(o => o.ORDATE);
                office_misc_expr_collection.DataBind();


            }


        }
    }
}
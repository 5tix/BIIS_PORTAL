using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.icard
{
    public partial class icard_list : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void cbGvListPage_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            var refNo = hiddenReferenceNo.Value;
            if (refNo != null)
            {
                var fullName = Convert.ToString(HttpContext.Current.Session["FULLNAME"]);
                var userId = Convert.ToString(HttpContext.Current.Session["USER_ID"]);
                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2"].ConnectionString))
                {
                    conn.Open();
                    using (OracleTransaction tran = conn.BeginTransaction())
                    {
                        try
                        {
                            var insertICard = new
                            {
                                REF_NO = refNo,
                                PRINTED_BY_ID = userId,
                                PRINTED_BY_NAME = fullName,
                            };

                            conn.Execute("INSERT INTO APP_ICARD (REF_NO, PRINTED_BY_ID, PRINTED_BY_NAME) VALUES (:REF_NO, :PRINTED_BY_ID, :PRINTED_BY_NAME)",
                            insertICard,
                            transaction: tran
                            );

                            tran.Commit();

                            cbGvListPage.JSProperties["cpType"] = "DB";
                            cbGvListPage.JSProperties["cpResponseStatus"] = "SUCCESS";
                            cbGvListPage.JSProperties["cpResponseMessage"] = String.Format("You have successfully updated Reference No: {0}", refNo);
                        }
                        catch (Exception ex)
                        {
                            tran.Rollback();

                            cbGvListPage.JSProperties["cpResponseStatus"] = "FAILED";
                            cbGvListPage.JSProperties["cpResponseMessage"] = "Something went wrong. Please try again later";
                        }
                    }
                }
            }
        }
    }
}
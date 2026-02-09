using BIIS_PORTAL.Helper;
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
    public partial class icard_releasing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void gvListPage_CustomButtonCallback(object sender, DevExpress.Web.ASPxGridViewCustomButtonCallbackEventArgs e)
        {
            if (e.ButtonID == "RELEASE")
            {
                var refNo = gvListPage.GetRowValues(e.VisibleIndex, "REF_NO");
                var fullName = Convert.ToString(HttpContext.Current.Session["FULLNAME"]);
                var userId = Convert.ToString(HttpContext.Current.Session["USER_ID"]);
                using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2"].ConnectionString))
                {
                    conn.Open();
                    using (OracleTransaction tran = conn.BeginTransaction())
                    {
                        try
                        {
                            var obj = new
                            {
                                REF_NO = refNo,
                                RELEASED_BY_ID = userId,
                                RELEASED_BY_NAME = fullName,
                            };

                            conn.Execute("UPDATE APP_ICARD SET RELEASED_BY_ID = :RELEASED_BY_ID, RELEASED_BY_NAME = :RELEASED_BY_NAME, DATE_RELEASED = SYSDATE WHERE REF_NO = :REF_NO",
                            obj,
                            transaction: tran
                            );

                            tran.Commit();
                            gvListPage.DataBind();
                        }
                        catch (Exception ex)
                        {
                            tran.Rollback();
                            throw ex;
                        }
                    }
                }
            }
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
                            var obj = new
                            {
                                REF_NO = refNo,
                                RELEASED_BY_ID = userId,
                                RELEASED_BY_NAME = fullName,
                            };

                            conn.Execute("UPDATE APP_ICARD SET RELEASED_BY_ID = :RELEASED_BY_ID, RELEASED_BY_NAME = :RELEASED_BY_NAME, DATE_RELEASED = SYSDATE WHERE REF_NO = :REF_NO",
                            obj,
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
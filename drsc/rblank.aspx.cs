using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;

namespace BIIS_PORTAL.drsc
{
    public partial class rmainplaceholder : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            using (OracleConnection dbconnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_DRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbcommandstring = "SELECT MAX(ROWNUM) FROM USER_TABLE WHERE USER_ID = :USER_ID";
                using (OracleCommand dbcommand = new OracleCommand(dbcommandstring, dbconnect))
                {
                    dbcommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                    dbconnect.Open();
                    using (OracleDataReader dbReader = dbcommand.ExecuteReader())
                    {
                        while (dbReader.Read())
                        {
                            if (isDbNull(dbReader[0].ToString()) > 1)
                            {
                                lbl_settings.Visible = true;
                            }
                            else
                            {
                                lbl_settings.Visible = false;
                            }

                            //storage = String.Format(@"{0}{1}", storage, dbReader.GetString(0));
                            //access = dbReader.GetString(1);
                        }
                    }
                    dbconnect.Close();
                }
            }
        }

        private int isDbNull(string value)
        {
            if (value == "")
            {
                return 0;
            }
            else
            {
                return Convert.ToInt32(value);
            }
        }

        protected void cbpanel_main_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["rmain_storage"] = cmb_rmainsource.Value;
            Session["rmain_refresh"] = cbRefresh.Value;
        }
    }
}
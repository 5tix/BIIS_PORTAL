using DevExpress.DashboardWeb;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;

namespace BIIS_PORTAL.bidb
{
    public partial class bidbmain : System.Web.UI.Page
    {

        WorkingMode WorkingMode
        {
            get
            {
                string workingModeString = this.Request.QueryString["mode"];
                if (!string.IsNullOrEmpty(workingModeString) && workingModeString == "designer")
                {
                    return WorkingMode.Designer;
                }
                return WorkingMode.Viewer;
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            string storage = Server.MapPath("~/drsc/dashboards/");
            string access = "1";

            if (Session["rmain_refresh"] == null || Session["rmain_refresh"].ToString() == "False")
            {
                tToday.Enabled = false;
            }
            else if (Session["rmain_refresh"].ToString() == "True")
            {
                tToday.Enabled = true;
            }


              if (Session["rmain_storage"] == null)
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_DRS_OracleDataAccessClient"].ConnectionString))
                {
                    string dbCommandString = "select t2.GROUP_DIRECTORY, t1.ACCESS_TYPE from USER_TABLE t1 inner join group_table t2 on t1.GROUP_ID = t2.GROUP_ID WHERE USER_ID = :USER_ID AND ROWNUM = 1";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                        dbConnect.Open();
                        using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                        {
                            while (dbReader.Read())
                            {
                                storage = String.Format(@"{0}{1}", storage, dbReader.GetString(0));
                                access = dbReader.GetString(1);
                            }
                        }
                        dbConnect.Close();
                    }
                }
            }
            else
            {
                storage = String.Format(@"{0}{1}", storage, Session["rmain_storage"].ToString());
            }

            DashboardFileStorage dashboardStorage = new DashboardFileStorage(@storage);
            dshbrdmain.SetDashboardStorage(dashboardStorage);

            if (!IsCallback && !IsPostBack)
            {
                if (access == "1")
                {
                    dshbrdmain.WorkingMode = WorkingMode.ViewerOnly;
                }
                else
                {
                    dshbrdmain.WorkingMode = WorkingMode;
                }
            }


            //DataSourceInMemoryStorage dataSourceStorage = new DataSourceInMemoryStorage();
            //dataSourceStorage.RegisterDataSource(DataSourceGenerator.CreateNWindDataSource().SaveToXml());
            //ASPxWebDashboard1.SetDataSourceStorage(dataSourceStorage);
            //ASPxWebDashboard1.SetConnectionStringsProvider(new ConnectionStringsProvider());
            //DashboardInMemoryStorage dshbrdstorage = Session["DashboardStorage"] as DashboardInMemoryStorage;
            //dshbrdmain.SetDashboardStorage(dashboardStorage);
        }

        protected void dshbrdmain_DashboardLoading(object sender, DevExpress.DashboardWeb.DashboardLoadingWebEventArgs e)
        {

        }

        protected void dshbrdmain_DataLoading(object sender, DevExpress.DashboardWeb.DataLoadingWebEventArgs e)
        {

        }
    }
}
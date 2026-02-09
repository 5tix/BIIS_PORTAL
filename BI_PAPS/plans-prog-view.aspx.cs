using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.BI_PAPS
{
  
    public partial class plans_prog_view : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST {string.Format("{0:N}
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "DE854B2009844B8099E8F457E852F0CD";
            //Session["USERNAME"] = "cd";
            //Session["FULLNAME"] = "Datinguinoo, Ken";


            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {

                List<ACTION_PLAN> actionPlans = dbConnect.Query<ACTION_PLAN>("SELECT * FROM PAPS_ACTIONPLAN WHERE IS_DELETED = 0").ToList();

                double totalPercentage = 0;
                foreach (ACTION_PLAN actionPlan in actionPlans)
                {
                    totalPercentage = totalPercentage + actionPlan.PERCENTAGE;
                }
                lblCompRate.Text = $"Completion Rate: ";
                lblPercRate.Text = $"{string.Format("{0:N}%", totalPercentage / actionPlans.Count())}";
            }

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {
                string dbCommandString = "UPDATE PAPS_PLANS_PROG SET STATUS_PAPS = 'DELAYED' WHERE STATUS_PAPS = 'ONGOING' AND TO_CHAR(TIME_END,'mm-dd-yyyy') < TO_CHAR(SYSDATE,'mm-dd-yyyy')";


                dbConnect.Open();
                dbConnect.Execute(dbCommandString);
                dbConnect.Close();

            }

            
        }

        protected void ColoredStatusPAPs_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS_PAPS")
            {
                try
                {
                    if (Convert.ToString(e.GetValue("STATUS_PAPS").ToString()) == "CANCELLED")
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#D3D3D3");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#000000");
                    }
                }

                catch (Exception ee)
                {

                }
            }
        }
    }
}
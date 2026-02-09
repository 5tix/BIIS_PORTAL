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

namespace BIIS_PORTAL.BI_PAPS
{
    public partial class plans_prog : System.Web.UI.Page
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
                foreach(ACTION_PLAN actionPlan in actionPlans)
                {
                    totalPercentage = totalPercentage + actionPlan.PERCENTAGE;
                }
                lblCompRate.Text = $"Completion Rate: ";
                lblPercRate.Text = $"{string.Format("{0:N}%", totalPercentage/actionPlans.Count())}";
            }

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {
                string dbCommandString = "UPDATE PAPS_PLANS_PROG SET STATUS_PAPS = 'DELAYED' WHERE STATUS_PAPS = 'ONGOING' AND TO_CHAR(TIME_END,'mm-dd-yyyy') < TO_CHAR(SYSDATE,'mm-dd-yyyy')";


                dbConnect.Open();
                dbConnect.Execute(dbCommandString);
                dbConnect.Close();

            }

        }

        protected void cbgetvalues_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

        }

        protected void MainGrid_DataBinding(object sender, EventArgs e)
        {

        }

        protected void MainGrid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }


            e.NewValues["DATE_CREATED"] = DateTime.Now;
            e.NewValues["CREATED_BY_ID"] = Session["USER_ID"];
            e.NewValues["CREATED_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["ID"] = Guid.NewGuid().ToString("N").ToUpper();

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO PAPS_PLANS_PROG_LOGS  (USER_ID, FULLNAME, ACTION, DATE_CREATED) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_CREATED)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("ACTION", "INSERT - " + e.NewValues["ID"] + " - " + e.NewValues["STATUS_PAPS"]);
                    dbCommand.Parameters.Add("DATE_CREATED", DateTime.Now);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }

        }

        protected void MainGrid_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {


            e.NewValues["UP_BY_USERID"] = Session["USER_ID"];
            e.NewValues["UP_BY_DATE"] = DateTime.Now;
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO PAPS_PLANS_PROG_LOGS  (USER_ID, FULLNAME, ACTION, DATE_CREATED) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_CREATED)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("ACTION", "UPDATE- " + e.OldValues["ID"] + " - " + e.NewValues["STATUS_PAPS"]);
                    dbCommand.Parameters.Add("DATE_CREATED", DateTime.Now);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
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

        protected void MainGrid_BeforeGetCallbackResult(object sender, EventArgs e)
        {
            ASPxGridView grid = sender as ASPxGridView;
            if (grid.IsNewRowEditing)
                grid.SettingsText.PopupEditFormCaption = "New PAPs";
            else
                grid.SettingsText.PopupEditFormCaption = "Edit PAPs";
        }
    }
}


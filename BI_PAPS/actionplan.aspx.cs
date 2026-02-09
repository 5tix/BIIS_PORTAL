using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using System.Configuration;
using Oracle.ManagedDataAccess.Client;
using Dapper;
using DevExpress.Data;
using System.Windows.Forms;

namespace BIIS_PORTAL.BI_PAPS
{
    public partial class actionplan : System.Web.UI.Page
    {
        string papsId;
      
        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "DE854B2009844B8099E8F457E852F0CD";
            //Session["USERNAME"] = "cd";
            //Session["FULLNAME"] = "Datinguinoo, Ken";

            papsId = Request.QueryString["papsId"];

            if (Request.QueryString["papsId"] == null)
            {
                Response.Redirect("plans-prog.aspx");
                return;
            }


            //if (Request.QueryString["papsId"] != null)
            //{
            //    string oid = Request.QueryString["papsId"];
            //    string status = Request.QueryString["s"];
            //    string cname = Request.QueryString["c"];
            //    string oname = Request.QueryString["o"];


            //    if (status == "1")
            //    {
            //        tcstatus.ActiveTabIndex = 1;
            //    }
            //    else if (status == "2")
            //    {
            //        tcstatus.ActiveTabIndex = 2;
            //    }
            //    else if (status == "3")
            //    {
            //        tcstatus.ActiveTabIndex = 3;
            //    }
            //    else if (status == "4")
            //    {
            //        tcstatus.ActiveTabIndex = 4;
            //    }
            //    else if (status == "5")
            //    {
            //        tcstatus.ActiveTabIndex = 5;
            //    }

            //    clusterlabel.Text = cname;
            //    sectionlabel.Text = oname;
            //    SqlDataSource1.SelectParameters["ID"].DefaultValue = oid;
            //}
          
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {
                string dbCommandString = "UPDATE PAPS_ACTIONPLAN SET STATUS = 'DELAYED' WHERE STATUS = 'ONGOING' AND TO_CHAR(DEADLINE,'mm-dd-yyyy') < TO_CHAR(SYSDATE,'mm-dd-yyyy')";


                dbConnect.Open();
                dbConnect.Execute(dbCommandString);
                dbConnect.Close();

            }
        }

        protected void ActionGrid1_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            GridViewDataComboBoxColumn u = (GridViewDataComboBoxColumn)(ActionGrid1.Columns["STATUS"]);
            var tmpStat = e.NewValues["STATUS"].ToString();
            var tmpPerc = "0";
            if (tmpStat == "ACCOMPLISHED")
            {
                tmpPerc = "100";

            }
            else
            {
                tmpPerc = "0";
            }
            e.NewValues["PERCENTAGE"] = tmpPerc;
            e.NewValues["STATUS"] = tmpStat;
            e.NewValues["DATE_CREATED"] = DateTime.Now;
            e.NewValues["CREATED_BY_ID"] = Session["USER_ID"];
            e.NewValues["CREATED_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["PAPSYEAR_ID"] = papsId;
            e.NewValues["ID"] = Guid.NewGuid().ToString("N").ToUpper();

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO PAPS_ACTION_PLAN_LOGS  (USER_ID, FULLNAME, ACTION, DATE_CREATED) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_CREATED)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("ACTION", "INSERT - " + e.NewValues["ID"] + " - " + e.NewValues["STATUS"]);
                    dbCommand.Parameters.Add("DATE_CREATED", DateTime.Now);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void ActionGrid1_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            GridViewDataComboBoxColumn u = (GridViewDataComboBoxColumn)(ActionGrid1.Columns["STATUS"]);
            var tmpStat = e.NewValues["STATUS"].ToString();
            var tmpPerc = "0";
            if (tmpStat == "ACCOMPLISHED")
            {
                tmpPerc = "100";

            }
            else {
                tmpPerc = "0";
            }
            e.NewValues["PERCENTAGE"] = tmpPerc;
            e.NewValues["STATUS"] = tmpStat;
            e.NewValues["UP_BY_USERID"] = Session["USER_ID"];
            e.NewValues["UP_BY_DATE"] = DateTime.Now;
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PAPS"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO PAPS_ACTION_PLAN_LOGS  (USER_ID, FULLNAME, ACTION, DATE_CREATED) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_CREATED)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("ACTION", "UPDATE- " + e.OldValues["ID"] + " - " + e.NewValues["STATUS"]);
                    dbCommand.Parameters.Add("DATE_CREATED", DateTime.Now);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void ColoredStatus_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                try
                {
                    if (Convert.ToString(e.GetValue("STATUS").ToString()) == "CANCELLED")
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

        protected void ActionGrid1_CustomSummaryCalculate(object sender, DevExpress.Data.CustomSummaryEventArgs e)
        {
            //using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["ConnectionString1"].ConnectionString))
            //{ 
               
         
            //    List<action_plan> actionPlan = dbConnect.Query<action_plan>("SELECT * FROM ACTIONPLAN WHERE PAPSYEAR_ID = :PAPSYEAR_ID AND IS_DELETED = 0", new { PAPSYEAR_ID = papsId }).ToList();

            //    double totalPercentage = 0;
            //    double totalSum = 0;
            //    foreach (action_plan actionplan in actionPlan)

            //    {
            //        totalSum = totalSum + actionplan.PERCENTAGE;


            //    }
            //    totalPercentage = totalSum / actionPlan.Count();
            //    e.TotalValue = totalPercentage;
                

            //}
        }

        protected void ActionGrid1_BeforeGetCallbackResult(object sender, EventArgs e)
        {
            ASPxGridView grid = sender as ASPxGridView;
            if (grid.IsNewRowEditing)
                grid.SettingsText.PopupEditFormCaption = "New Action Plan";
            else
                grid.SettingsText.PopupEditFormCaption = "Edit Action Plan";
        }
    }
}
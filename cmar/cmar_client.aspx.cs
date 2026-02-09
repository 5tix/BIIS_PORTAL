using System;
using System.Collections.Generic;
using System.Configuration;

using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;

namespace BIIS_PORTAL.cmar
{
    public partial class cmar_client : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {

            //Session["USER_ID"] = "62FDA7C6BF1A4311970E39273CDCFD26";
            //Session["FULLNAME"] = "Hero Singun";
            //Session["EMP_NATURE_OF_APPOINTMENT"] = "Permanent";
            //Session["EMP_DESIGNATION"] = "Computer Programmer";
            //Session["EMP_PRESENT_DIV_CODE"] = "C99B0A6AC8744B849B2D62AE2643A718";
            //Session["EMP_PRESENT_DIV_CLUSTER"] = "Information System Development Section";

            EMP_PRESENT_DIV_CLUSTER.Text = Session["EMP_PRESENT_DIV_CLUSTER_NAME"].ToString();

            if (!IsPostBack)
            {
                deStart.Value = DateTime.Now;
            }
            var DATE_INPUT = Convert.ToDateTime(deStart.Value);
            Session["DATE_INPUT"] = DATE_INPUT.ToString("MM/yyyy");

            //Session["USER_ID"] = "20129382837827";
            //Session["FULLNAME"] = "Jennah";
            //Session["EMP_NATURE_OF_APPOINTMENT"] = "Permanent";
            //Session["EMP_DESIGNATION"] = "Computer Programmer";

            //GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);
            Grid.DataBind();
            var toolbar = Grid.Toolbars.FindByName("toolbar");
            var toolbarSearchItem = toolbar.Items.FindByName("toolbarItemSearch");
            var searchButtonEdit = (ASPxButtonEdit)toolbarSearchItem.FindControl("tbToolbarSearch");
            searchButtonEdit.Buttons[0].Image.IconID = ASPxWebControl.GlobalTheme != "Office365Dark" ? "dashboards_zoom_svg_gray_16x16" : "dashboards_zoom_svg_white_16x16";
        }

        protected void Grid_ToolbarItemClick(object source, ASPxGridToolbarItemClickEventArgs e)
        {
            ASPxGridView grid = (ASPxGridView)source;
            switch (e.Item.Name)
            {
                case "Print":
                    break;
            }
        }

        protected void Grid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["USER_ID"] = Session["USER_ID"];
            e.NewValues["FULLNAME"] = Session["FULLNAME"];
            e.NewValues["EMP_NATURE_OF_APPOINTMENT"] = Session["EMP_NATURE_OF_APPOINTMENT_NAME"];
            e.NewValues["PLANTILLA"] = Session["EMP_PLANTILLA_NAME"];
            e.NewValues["EMP_PRESENT_DIV_CLUSTER"] = Session["EMP_PRESENT_DIV_CLUSTER"];

            //logs
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO BI_CMAR_LOGS  (USER_ID, FULLNAME, ACTION, DATE_ACTION, CHANGES) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_ACTION, :CHANGES)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("ACTION", "ADDED");
                    dbCommand.Parameters.Add("DATE_ACTION", DateTime.Now);
                    dbCommand.Parameters.Add("CHANGES", "New Value[ TASK: " + e.NewValues["TASK"] + " QUANTITY: " + e.NewValues["QUANTITY"] + " ]");

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void cmarDataSource_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {
            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
                {
                    string dbCommandString = "INSERT INTO BI_CMAR_LOGS  (USER_ID, FULLNAME, ACTION, DATE_ACTION, CHANGES) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_ACTION, :CHANGES)";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                        dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                        dbCommand.Parameters.Add("ACTION", "VIEWED");
                        dbCommand.Parameters.Add("DATE_ACTION", DateTime.Now);
                        dbCommand.Parameters.Add("CHANGES", "NONE");

                        dbConnect.Open();
                        dbCommand.ExecuteNonQuery();
                        dbConnect.Close();
                    }
                }
            }
            catch (Exception error)
            {

            }

            e.Command.Parameters["DATE_INPUT"].Value = Convert.ToString(Session["DATE_INPUT"]);
            e.Command.Parameters["USER_ID"].Value = Convert.ToString(Session["USER_ID"]);

        }

        protected void Grid_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            try
            {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO BI_CMAR_LOGS  (USER_ID, FULLNAME, ACTION, DATE_ACTION, CHANGES) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_ACTION, :CHANGES)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("ACTION", "DELETED");
                    dbCommand.Parameters.Add("DATE_ACTION", DateTime.Now);
                    dbCommand.Parameters.Add("CHANGES", "STATUS CHANGED TO ARCHIVE");

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
            }
            catch(Exception error)
            {

            }
        }

        protected void Grid_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
                {
                    string dbCommandString = "INSERT INTO BI_CMAR_LOGS  (USER_ID, FULLNAME, ACTION, DATE_ACTION, CHANGES) VALUES(:USER_ID, :FULLNAME, :ACTION, :DATE_ACTION, :CHANGES)";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("USER_ID", Session["USER_ID"]);
                        dbCommand.Parameters.Add("FULLNAME", Session["FULLNAME"]);
                        dbCommand.Parameters.Add("ACTION", "UPDATED");
                        dbCommand.Parameters.Add("DATE_ACTION", DateTime.Now);
                        dbCommand.Parameters.Add("CHANGES", "CMAR ID: [" + e.OldValues["ID"] + "] Old Value[TASK: " + e.OldValues["TASK"] + " QUANTITY: " + e.OldValues["QUANTITY"] + "] " + "New Value[TASK: " + e.OldValues["TASK"] + " QUANTITY: " + e.OldValues["QUANTITY"] + "]");

                        dbConnect.Open();
                        dbCommand.ExecuteNonQuery();
                        dbConnect.Close();
                    }
                }
            }
            catch(Exception error)
            {

            }
        }
    }
}
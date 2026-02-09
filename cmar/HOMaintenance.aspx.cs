using Dapper;
using DevExpress.Web;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using Oracle.ManagedDataAccess;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;

namespace BIIS_PORTAL.cmar
{
    public partial class HOMaintenance : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Grid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            string officeId = e.NewValues["CLUSTER_NAME"].ToString().Split('-')[0];
            try
            {
                using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
                {
                    //string officeId = e.NewValues["OFFICE_ID"].ToString();
                    bool doesOfficeExist = connection.ExecuteScalar<bool>("SELECT COUNT(1) FROM OFFICE_HEAD WHERE OFFICE_ID = :OFFICE_ID", new { OFFICE_ID = officeId });
                    if (doesOfficeExist)
                    {
                        Grid.JSProperties["cpMessage"] = "This office name already exist.";
                        e.Cancel = true;
                        Grid.CancelEdit();
                        return;
                    }
                }
            }
            catch (Exception error)
            {

            }

            string userID = e.NewValues["FULLNAME"].ToString().Split('-')[0];
            e.NewValues["FULLNAME"] = e.NewValues["FULLNAME"].ToString().Split('-')[1];
            e.NewValues["USER_ID"] = userID;

            //string tmp1 = e.NewValues["CLUSTER_NAME"].ToString();
            string officename = e.NewValues["CLUSTER_NAME"].ToString().Split('-')[1];
            e.NewValues["CLUSTER_NAME"] = officename;
            e.NewValues["OFFICE_ID"] = officeId;


        }

        protected void Grid_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            string officeId = e.NewValues["CLUSTER_NAME"].ToString().Split('-')[0];
            try
            {
                using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CMAR_SRC"].ConnectionString))
                {
                    //string officeId = e.NewValues["OFFICE_ID"].ToString();
                    bool doesOfficeExist = connection.ExecuteScalar<bool>("SELECT COUNT(1) FROM OFFICE_HEAD WHERE OFFICE_ID = :OFFICE_ID", new { OFFICE_ID = officeId });
                    if (doesOfficeExist)
                    {
                        Grid.JSProperties["cpMessage"] = "This office name already exist.";
                        e.Cancel = true;
                        Grid.CancelEdit();
                        return;
                    }
                }
            }
            catch (Exception error)
            {

            }
            try
            {
                string userID = e.NewValues["FULLNAME"].ToString().Split('-')[0];
                e.NewValues["FULLNAME"] = e.NewValues["FULLNAME"].ToString().Split('-')[1];
                e.NewValues["USER_ID"] = userID;

                //string tmp1 = e.NewValues["CLUSTER_NAME"].ToString();
                string officename = e.NewValues["CLUSTER_NAME"].ToString();
                e.NewValues["CLUSTER_NAME"] = officename;
                e.NewValues["OFFICE_ID"] = officeId;
            }
            catch (Exception error)
            {
            }
        }

        protected void Grid_CellEditorInitialize(object sender, ASPxGridViewEditorEventArgs e)
        {
            ASPxGridView grid = sender as ASPxGridView;
            if (e.Column.FieldName == "CLUSTER_NAME")
                e.Editor.ReadOnly = !grid.IsNewRowEditing;
        }

        protected void HO_Maintenance_Updating(object sender, SqlDataSourceCommandEventArgs e)
        {

        }
    }
}

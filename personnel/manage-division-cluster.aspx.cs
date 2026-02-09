using BIIS_PORTAL._1Public;
using System;

namespace BIIS_PORTAL.personnel
{
    public partial class manage_division_cluster : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void gridviewDivCluster_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];

            var clusterName = e.NewValues["CLUSTER_NAME"];
            var clusterAbbr = e.NewValues["CLUSTER_ABBR"];
            var clusterType = e.NewValues["CLUSTER_TYPE"];

            e.NewValues["CLUSTER_NAME"] = (clusterName == null) ? null : Module1.strToUpNATrim(clusterName.ToString());
            e.NewValues["CLUSTER_ABBR"] = (clusterName == null) ? null : Module1.strToUpNATrim(clusterAbbr.ToString());
            e.NewValues["CLUSTER_TYPE"] = (clusterName == null) ? null : Module1.strToUpNATrim(clusterType.ToString());
        }

        protected void gridviewDivCluster_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }

            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;

            var clusterName = e.NewValues["CLUSTER_NAME"];
            var clusterAbbr = e.NewValues["CLUSTER_ABBR"];
            var clusterType = e.NewValues["CLUSTER_TYPE"];

            e.NewValues["CLUSTER_NAME"] = (clusterName == null) ? null : Module1.strToUpNATrim(clusterName.ToString());
            e.NewValues["CLUSTER_ABBR"] = (clusterName == null) ? null : Module1.strToUpNATrim(clusterAbbr.ToString());
            e.NewValues["CLUSTER_TYPE"] = (clusterName == null) ? null : Module1.strToUpNATrim(clusterType.ToString());
        }

        protected void gridviewDivCluster_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
        }

        protected void gridviewDivCluster_CustomColumnDisplayText(object sender, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.FieldName == "CLUSTER_PARENT" && e.Value == System.DBNull.Value)
                e.DisplayText = "ROOT";
        }

        protected void gridviewDivCluster_RowUpdated(object sender, DevExpress.Web.Data.ASPxDataUpdatedEventArgs e)
        {
            int i = e.AffectedRecords;
            var ex = e.Exception;
        }

        protected void gridviewDivCluster_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if (e.Column.FieldName != "CLUSTER_PARENT")
                return;

            var grid = e.Column.Grid;

            if (grid.IsNewRowEditing)
                SqlDataSourceClusterParent.SelectCommand = "SELECT ID, CLUSTER_NAME, CLUSTER_ABBR FROM DIVISION_CLUSTER ORDER BY CLUSTER_NAME";
            else
                SqlDataSourceClusterParent.SelectCommand = string.Format("SELECT ID, CLUSTER_NAME, CLUSTER_ABBR FROM DIVISION_CLUSTER WHERE ID != '{0}' AND ID NOT IN (SELECT ID FROM DIVISION_CLUSTER WHERE CLUSTER_PARENT = '{0}') ORDER BY CLUSTER_NAME", grid.GetRowValues(e.VisibleIndex, "ID"));
        }

        protected void gridviewDivCluster_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "gridviewDivCluster";
            xportr.FileName = "Division_Clusters_Offices" + DateTime.Now.ToString("yyyyMMdd");
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }
    }
}
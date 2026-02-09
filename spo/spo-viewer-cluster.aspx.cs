using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;

namespace BIIS_PORTAL.spo
{
    public partial class spo_viewer_cluster : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["c"] != null)
            {
                //rbshow1.HeaderText = Request.QueryString["c"];
                string param = Request.QueryString["c"];
                string oid = "";
                string cname = "";

                if (param.Substring(0, 1) == "B")
                {
                    oid = "201905230001";
                    cname = "Border Control Cluster";
                }
                else if (param.Substring(0, 1) == "M")
                {
                    oid = "201905230002";
                    cname = "Management Support Cluster";
                }
                else if (param.Substring(0, 1) == "R")
                {
                    oid = "201905230003";
                    cname = "Regulatory Cluster";
                }
                else if (param.Substring(0, 1) == "S")
                {
                    oid = "201905230004";
                    cname = "Security Enforcement Cluster";
                }

                if (tccluster.Tabs.Count < 1)
                {
                    dynatab(oid, cname);
                }

                rpcontainer.HeaderText = cname;
                sqlgv1.SelectParameters["CLUSTER_ID"].DefaultValue = oid;
                sqlbsc.SelectParameters["CLUSTER_PARENT"].DefaultValue = oid;
            }

            if (Request.QueryString["s"] != null)
            {
                string statusr = Request.QueryString["s"];
                if (statusr == "a")
                {
                    tcstatus.ActiveTabIndex = 1;
                }
                else if (statusr == "b")
                {
                    tcstatus.ActiveTabIndex = 2;
                }
                else if (statusr == "c")
                {
                    tcstatus.ActiveTabIndex = 3;
                }
            }
        }

        protected void JUSTLINK_Init(object sender, EventArgs e)
        {
            ASPxHyperLink link = sender as ASPxHyperLink;
            GridViewDataItemTemplateContainer container = ((ASPxHyperLink)sender).NamingContainer as GridViewDataItemTemplateContainer;
            link.ClientSideEvents.Click = String.Format("function (s, e) {{ openhyperlink(s, e, {0}); }}", container.VisibleIndex);
        }
        protected void spogv_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
        {
            try
            {
                if (e.Column.FieldName == "BI_PARENT" && e.Value == System.DBNull.Value)
                {
                    e.DisplayText = "GROUP";
                }
            }
            catch (Exception ex)
            {

            }
        }

        protected void spogv1_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {
            if (spogv1.VisibleRowCount > 0)
            {
                try
                {
                    //DELAYED
                    if ((Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) < 100) && Convert.ToDateTime(e.GetValue("COMMITTED_TIMELINE").ToString()) < DateTime.Now)
                    {
                        e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#f00");
                        //e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff9f9");
                    }
                    //COMPLETE
                    else if (Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) == 100)
                    {
                        e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00a700");
                        //e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9fff8");
                    }
                }
                catch (Exception ee)
                {

                }
            }
        }

        private void dynatab(string clusterid, string clustername)
        {
            Tab clusterpct = new Tab();
            clusterpct.Name = "00";
            clusterpct.Text = clustername;
            tccluster.Tabs.Add(clusterpct);

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SPO_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT OFFICE_NAME, OFFICE_ID FROM OFFICE_LOOKUP WHERE CLUSTER_PARENT = :CLUSTER_PARENT";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("CLUSTER_PARENT", clusterid);

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        while (dbReader.Read())
                        {
                            Tab aspxpct = new Tab();
                            aspxpct.Name = dbReader[1].ToString();
                            aspxpct.Text = dbReader[0].ToString();
                            tccluster.Tabs.Add(aspxpct);
                        }
                    }
                    dbConnect.Close();
                }
            }
        }

        protected void spogv1_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "PERC_COMP")
            {
                try
                {
                    //DELAYED
                    if ((Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) < 100) && Convert.ToDateTime(e.GetValue("COMMITTED_TIMELINE").ToString()) < DateTime.Now)
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#ff5b5b");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                    }
                    //COMPLETE
                    else if (Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) == 100)
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#10c469");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                    }
                }
                catch (Exception ee)
                {

                }
            }
        }
    }
}
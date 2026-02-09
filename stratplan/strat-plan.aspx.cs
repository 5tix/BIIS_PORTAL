using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;

namespace BIIS_PORTAL.stratplan
{
    public partial class strat_plan : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Request.QueryString["id"] != null)
            {
                string oid = Request.QueryString["id"];
                string status = Request.QueryString["s"];
                string cname = Request.QueryString["c"];
                string oname = Request.QueryString["o"];


                if (status == "1")
                {
                    tcstatus.ActiveTabIndex = 1;
                }
                else if (status == "2")
                {
                    tcstatus.ActiveTabIndex = 2;
                }
                else if (status == "3")
                {
                    tcstatus.ActiveTabIndex = 3;
                }
                else if (status == "4")
                {
                    tcstatus.ActiveTabIndex = 4;
                }
                else if (status == "5")
                {
                    tcstatus.ActiveTabIndex = 5;
                }

                clusterlabel.Text = cname;
                sectionlabel.Text = oname;
                sqlstratplan.SelectParameters["OFFICE_ID"].DefaultValue = oid;
            }

        }

        protected void gvstratplan_CustomColumnSort(object sender, DevExpress.Web.CustomColumnSortEventArgs e)
        {
            //if (e.column.fieldname == "strat_sub")
            //{
            //    string s1 = e.value1.tostring();
            //    string s2 = e.value2.tostring();
            //    string sval1 = new string(s1.takewhile(c => !char.isletter(c)).toarray());
            //    string sval2 = new string(s2.takewhile(c => !char.isletter(c)).toarray());
            //    int val1 = convert.toint32(sval1);
            //    int val2 = convert.toint32(sval2);
            //    e.handled = true;
            //    e.result = system.collections.comparer.default.compare(val1, val2);
            //}
        }

        protected void gvstratplan_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "PERC_COMP")
            {
                try
                {
                    ////DELAYED
                    //if ((Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) < 100) && Convert.ToDateTime(e.GetValue("DEADLINE").ToString()) < DateTime.Now)
                    //{
                    //    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#ff5b5b");
                    //    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                    //}
                    ////COMPLETE
                    //else if (Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) == 100)
                    //{
                    //    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#10c469");
                    //    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                    //}


                    //COMPLETE
                    if (Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) == 100)
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#10c469");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                    }
                    //FOR IMPLEM
                    else if (Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) < 100 && Convert.ToDateTime(e.GetValue("DEADLINE").ToString()) > DateTime.Now && Convert.ToInt32(e.GetValue("STATUS_2").ToString()) == 1)
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#000000");
                    }
                    //ONGING
                    else if (Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) < 100 && Convert.ToDateTime(e.GetValue("DEADLINE").ToString()) > DateTime.Now && Convert.ToInt32(e.GetValue("STATUS_2").ToString()) == 0)
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#F9C851");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                    }
                    //DELAYED
                    else if (Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) < 100 && Convert.ToDateTime(e.GetValue("DEADLINE").ToString()) < DateTime.Now && Convert.ToInt32(e.GetValue("STATUS_2").ToString()) != 2)
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#ff5b5b");
                        e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                    }
                    //CANCELLED
                    else if (Convert.ToInt32(e.GetValue("STATUS_2").ToString()) == 2)
                    {
                        e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#aaaaaa");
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
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using System.Drawing;

namespace BIIS_PORTAL.spo
{
    public partial class spo_viewer : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SPO_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT A.CLUSTER_NAME, (CASE WHEN B.AVERAGE IS NULL THEN 0 ELSE B.AVERAGE END) AS AVERAGE, (CASE WHEN B.FINISHED IS NULL THEN 0 ELSE B.FINISHED END) AS FINISHED, (CASE WHEN B.ONGOING IS NULL THEN 0 ELSE B.ONGOING END) AS ONGOING, (CASE WHEN B.DELAYED IS NULL THEN 0 ELSE B.DELAYED END) AS DELAYED, (CASE WHEN B.TOTAL_PLANS IS NULL THEN 0 ELSE B.TOTAL_PLANS END) AS TOTAL_PLANS FROM CLUSTER_LOOKUP A LEFT OUTER JOIN(SELECT CLUSTER_ID, ROUND(AVG(PERC_COMP), 2) AS AVERAGE, SUM(CASE WHEN PERC_COMP = 100 THEN 1 ELSE 0 END) FINISHED, SUM(CASE WHEN (PERC_COMP < 100 AND COMMITTED_TIMELINE > SYSDATE) THEN 1 ELSE 0 END) AS ONGOING, SUM(CASE WHEN (PERC_COMP < 100 AND COMMITTED_TIMELINE < SYSDATE) THEN 1 ELSE 0 END) AS DELAYED, COUNT(0) AS TOTAL_PLANS FROM STRAT_PLAN WHERE PERC_COMP IS NOT NULL GROUP BY CLUSTER_ID) B ON A.CLUSTER_ID = B.CLUSTER_ID ORDER BY CLUSTER_NAME ASC";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            rbshow1.HeaderText = String.Format("{0}: {1}%", dbReader.GetString(0), dbReader.GetDecimal(1).ToString());
                            pbshow1.Position = dbReader.GetDecimal(1);
                            lbl1text1.Text = String.Format("{1}: {0}", dbReader.GetDecimal(2).ToString(), lbl1text1.Text);
                            lbl1text2.Text = String.Format("{1}: {0}", dbReader.GetDecimal(3).ToString(), lbl1text2.Text);
                            lbl1text3.Text = String.Format("{1}: {0}", dbReader.GetDecimal(4).ToString(), lbl1text3.Text);



                            dbReader.Read();
                            rbshow2.HeaderText = String.Format("{0}: {1}%", dbReader.GetString(0), dbReader.GetDecimal(1).ToString());
                            pbshow2.Position = dbReader.GetDecimal(1);
                            lbl2text1.Text = String.Format("{1}: {0}", dbReader.GetDecimal(2).ToString(), lbl2text1.Text);
                            lbl2text2.Text = String.Format("{1}: {0}", dbReader.GetDecimal(3).ToString(), lbl2text2.Text);
                            lbl2text3.Text = String.Format("{1}: {0}", dbReader.GetDecimal(4).ToString(), lbl2text3.Text);


                            dbReader.Read();
                            rbshow3.HeaderText = String.Format("{0}: {1}%", dbReader.GetString(0), dbReader.GetDecimal(1).ToString());
                            pbshow3.Position = dbReader.GetDecimal(1);
                            lbl3text1.Text = String.Format("{1}: {0}", dbReader.GetDecimal(2).ToString(), lbl3text1.Text);
                            lbl3text2.Text = String.Format("{1}: {0}", dbReader.GetDecimal(3).ToString(), lbl3text2.Text);
                            lbl3text3.Text = String.Format("{1}: {0}", dbReader.GetDecimal(4).ToString(), lbl3text3.Text);


                            dbReader.Read();
                            rbshow4.HeaderText = String.Format("{0}: {1}%", dbReader.GetString(0), dbReader.GetDecimal(1).ToString());
                            pbshow4.Position = dbReader.GetDecimal(1);
                            lbl4text1.Text = String.Format("{1}: {0}", dbReader.GetDecimal(2).ToString(), lbl4text1.Text);
                            lbl4text2.Text = String.Format("{1}: {0}", dbReader.GetDecimal(3).ToString(), lbl4text2.Text);
                            lbl4text3.Text = String.Format("{1}: {0}", dbReader.GetDecimal(4).ToString(), lbl4text3.Text);
                        }
                    }
                    dbConnect.Close();
                }
            }
        }
       

        protected void gvbcc_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gvbcc.VisibleRowCount > 0)
            {
                if (Convert.ToInt32(e.GetValue("TOTAL_DELAYED_STEPS")) > 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#f00");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff9f9");
                }
            }
        }
        protected void gvmsc_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gvmsc.VisibleRowCount > 0)
            {
                if (Convert.ToInt32(e.GetValue("TOTAL_DELAYED_STEPS")) > 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#f00");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff9f9");
                }
            }
        }


        protected void gvrc_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gvrc.VisibleRowCount > 0)
            {
                if (Convert.ToInt32(e.GetValue("TOTAL_DELAYED_STEPS")) > 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#f00");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff9f9");
                }
            }
        }

        protected void gvsec_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gvsec.VisibleRowCount > 0)
            {
                if (Convert.ToInt32(e.GetValue("TOTAL_DELAYED_STEPS")) > 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#f00");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff9f9");
                }
            }
        }

        protected void gv_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            //if (e.DataColumn.FieldName == "TOTAL_COMPLETED_STEPS")
            //{
            //    if (Convert.ToInt32(e.GetValue("TOTAL_COMPLETED_STEPS")) > 0)
            //    {
            //        e.Cell.ForeColor = ColorTranslator.FromHtml("#019801");
            //    }
            //}
            //else if (e.DataColumn.FieldName == "TOTAL_ONGOING_STEPS")
            //{
            //    if (Convert.ToInt32(e.GetValue("TOTAL_ONGOING_STEPS")) > 0)
            //    {
            //        e.Cell.ForeColor = ColorTranslator.FromHtml("#757575");
            //    }
            //}
            //else if (e.DataColumn.FieldName == "TOTAL_DELAYED_STEPS")
            //{
            //    if (Convert.ToInt32(e.GetValue("TOTAL_DELAYED_STEPS")) > 0)
            //    {
            //        e.Cell.ForeColor = ColorTranslator.FromHtml("#cc0000");
            //    }
            //}
        }
    }
}
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.OleDb;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using DevExpress.Web;

namespace BIIS_PORTAL.spo
{
    public partial class spo_grid_editor : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SPO_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT A.OFFICE_ID, B.OFFICE_NAME, B.CLUSTER_PARENT FROM USER_ASSIGNMENT A INNER JOIN OFFICE_LOOKUP B ON A.OFFICE_ID = B.OFFICE_ID WHERE USER_ID = :USER_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            Session["STRAT_PID"] = dbReader[0].ToString();
                            lblheaderofficer.Text = dbReader[1].ToString();
                            Session["STRAT_CID"] = dbReader[2].ToString();
                        }
                    }
                    dbConnect.Close();
                }
            }

            sqlstratplanmain.SelectParameters["OFFICE_ID"].DefaultValue = Session["STRAT_PID"].ToString();
        }

        protected void spogridmain_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.FieldName == "BI_PARENT" && e.Value == System.DBNull.Value)
            {
                e.DisplayText = "GROUP";
            }
        }

        protected void spogridmain_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (e.NewValues["JUSTIFICATION"] != null)
            {
                if (e.NewValues["JUSTIFICATION"].ToString() != e.OldValues["JUSTIFICATION"].ToString())
                {
                    e.NewValues["JUSTIFICATION"] = String.Format("{0}-{1}", hf2.Get("ID").ToString(), e.NewValues["JUSTIFICATION"]);
                }
                
            }

            string text1 = "";
            string text2 = "";
            string text3 = "";
            string text4 = "";
            string text5 = "";
            string text6 = "";
            string text7 = "";
            string text8 = "";
            string text9 = "";
            string text10 = "";
            string text11 = "";
            string text12 = "";

            if (e.OldValues["STRAT_TEXT"] != null)
            {
                text1 = e.OldValues["STRAT_TEXT"].ToString();
            }

            if (e.NewValues["STRAT_TEXT"] != null)
            {
                text2 = e.NewValues["STRAT_TEXT"].ToString();
            }

            if (e.OldValues["PERC_COMP"] != null)
            {
                text3 = e.OldValues["PERC_COMP"].ToString();
            }

            if (e.NewValues["PERC_COMP"] != null)
            {
                text4 = e.NewValues["PERC_COMP"].ToString();
            }

            if (e.OldValues["JUSTIFICATION"] != null)
            {
                text5 = e.OldValues["JUSTIFICATION"].ToString();
            }

            if (e.NewValues["JUSTIFICATION"] != null)
            {
                text6 = e.NewValues["JUSTIFICATION"].ToString();
            }

            if (e.OldValues["TARGET_RESULT"] != null)
            {
                text7 = e.OldValues["TARGET_RESULT"].ToString();
            }

            if (e.NewValues["TARGET_RESULT"] != null)
            {
                text8 = e.NewValues["TARGET_RESULT"].ToString();
            }

            if (e.OldValues["OFFICE_RESPONSIBLE"] != null)
            {
                text9 = e.OldValues["OFFICE_RESPONSIBLE"].ToString();
            }

            if (e.NewValues["OFFICE_RESPONSIBLE"] != null)
            {
                text10 = e.NewValues["OFFICE_RESPONSIBLE"].ToString();
            }

            if (e.OldValues["COMMITTED_TIMELINE"] != null)
            {
                text11 = e.OldValues["COMMITTED_TIMELINE"].ToString();
            }

            if (e.NewValues["COMMITTED_TIMELINE"] != null)
            {
                text12 = e.NewValues["COMMITTED_TIMELINE"].ToString();
            }

            inserttologs(e.OldValues["STRAT_ID"].ToString(), text1, text2, text3, text4, text5, text6, text7, text8, text9, text10, text11, text12, "UPDATE");
        }

        protected void spogridmain_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            inserttologs(e.Values["STRAT_ID"].ToString(), "", e.Values["STRAT_TEXT"].ToString(), "", e.Values["PERC_COMP"].ToString(), "", e.Values["JUSTIFICATION"].ToString(), "", e.Values["TARGET_RESULT"].ToString(), "", e.Values["OFFICE_RESPONSIBLE"].ToString(), "", e.Values["COMMITTED_TIMELINE"].ToString(), "DELETE");
        }

        private string getnewid()
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("yyyyMMdd");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SPO_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT MAX(STRAT_ID) FROM STRAT_PLAN WHERE STRAT_ID LIKE :STRAT_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", string.Format("{0}{1}", dateForID, '%'));

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader.IsDBNull(0))
                            {
                                newID = String.Format("{0}{1}", dateForID, "0001");
                            }
                            else
                            {
                                string sID = dbReader[0].ToString().Substring(8, 4);
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = String.Format("{0}{1}", dateForID, iID.ToString("D4"));
                            }
                        }
                    }
                    dbConnect.Close();
                }
            }
            return newID;
        }
        protected void cbpnew2_Callback(object sender, CallbackEventArgsBase e)
        {
            if (cmbnew1.Value != null)
            {
                sqlnewdojsubparent.SelectParameters["STRAT_PARENT"].DefaultValue = cmbnew1.Value.ToString();
            }
        }

        protected void cbpnew3_Callback(object sender, CallbackEventArgsBase e)
        {
            if (cmbnew1.Value != null && cmbnew2.Value != null)
            {
                sqlnewbiparent.SelectParameters["SQL_DOJ_PARENT"].DefaultValue = cmbnew1.Value.ToString();
                sqlnewbiparent.SelectParameters["SQL_DOJ_SUB_PARENT"].DefaultValue = cmbnew2.Value.ToString();
            }
        }

        protected void cbinsertplan_Callback(object source, CallbackEventArgs e)
        {
            string newid = getnewid();

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SPO_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO STRAT_PLAN (STRAT_ID, DOJ_PARENT, DOJ_SUB_PARENT, BI_PARENT, STRAT_TEXT, PERC_COMP, JUSTIFICATION, JUSTIFICATION_OF, TARGET_RESULT, OFFICE_RESPONSIBLE, COMMITTED_TIMELINE, OFFICE_ID, CLUSTER_ID) VALUES (:STRAT_ID, :DOJ_PARENT, :DOJ_SUB_PARENT, :BI_PARENT, :STRAT_TEXT, :PERC_COMP, :JUSTIFICATION, :JUSTIFICATION_OF, :TARGET_RESULT, :OFFICE_RESPONSIBLE, :COMMITTED_TIMELINE, :OFFICE_ID, :CLUSTER_ID)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", newid);
                    dbCommand.Parameters.Add("DOJ_PARENT", cmbnew1.Value);
                    dbCommand.Parameters.Add("DOJ_SUB_PARENT", cmbnew2.Value);
                    dbCommand.Parameters.Add("BI_PARENT", cmbnew3.Value);
                    dbCommand.Parameters.Add("STRAT_TEXT", mnew1.Text);
                    dbCommand.Parameters.Add("PERC_COMP", senewperc.Value);
                    dbCommand.Parameters.Add("JUSTIFICATION", "");
                    dbCommand.Parameters.Add("JUSTIFICATION_OF", mnew3.Text);
                    dbCommand.Parameters.Add("TARGET_RESULT", mnew2.Text);
                    dbCommand.Parameters.Add("OFFICE_RESPONSIBLE", tbnewoffice.Text);
                    dbCommand.Parameters.Add("COMMITTED_TIMELINE", denewtime.Value);
                    dbCommand.Parameters.Add("OFFICE_ID", Session["STRAT_PID"].ToString());
                    dbCommand.Parameters.Add("CLUSTER_ID", Session["STRAT_CID"].ToString());

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }

            }

            inserttologs(newid, "", mnew1.Text, "", senewperc.Text, "", "", "", mnew2.Text, "", tbnewoffice.Text, "", denewtime.Text, "NEW");
        }

        protected void ucnewjustify_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            string newid = getnewid();
            string testdate = DateTime.Now.ToString("MMddyyyyHHmmssfff");
            string filename = e.UploadedFile.FileName.ToString();

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SPO_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO STRAT_PLAN (STRAT_ID, DOJ_PARENT, DOJ_SUB_PARENT, BI_PARENT, STRAT_TEXT, PERC_COMP, JUSTIFICATION, JUSTIFICATION_OF, TARGET_RESULT, OFFICE_RESPONSIBLE, COMMITTED_TIMELINE, OFFICE_ID, CLUSTER_ID) VALUES (:STRAT_ID, :DOJ_PARENT, :DOJ_SUB_PARENT, :BI_PARENT, :STRAT_TEXT, :PERC_COMP, :JUSTIFICATION, :JUSTIFICATION_OF, :TARGET_RESULT, :OFFICE_RESPONSIBLE, :COMMITTED_TIMELINE, :OFFICE_ID, :CLUSTER_ID)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", newid);
                    dbCommand.Parameters.Add("DOJ_PARENT", cmbnew1.Value);
                    dbCommand.Parameters.Add("DOJ_SUB_PARENT", cmbnew2.Value);
                    dbCommand.Parameters.Add("BI_PARENT", cmbnew3.Value);
                    dbCommand.Parameters.Add("STRAT_TEXT", mnew1.Text);
                    dbCommand.Parameters.Add("PERC_COMP", senewperc.Text);
                    dbCommand.Parameters.Add("JUSTIFICATION", String.Format("{0}-{1}", testdate, filename));
                    dbCommand.Parameters.Add("JUSTIFICATION_OF", mnew3.Text);
                    dbCommand.Parameters.Add("TARGET_RESULT", mnew2.Text);
                    dbCommand.Parameters.Add("OFFICE_RESPONSIBLE", tbnewoffice.Text);
                    dbCommand.Parameters.Add("COMMITTED_TIMELINE", denewtime.Value);
                    dbCommand.Parameters.Add("OFFICE_ID", Session["STRAT_PID"].ToString());
                    dbCommand.Parameters.Add("CLUSTER_ID", Session["STRAT_CID"].ToString());

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }

            //inserttologs(newid, "", mnew1.Text, "", senewperc.Text, "", String.Format("{0}{1}", newid, filename), "", mnew2.Text, "", tbnewoffice.Text, "", denewtime.Value.ToString(), "NEW");

            if (!e.IsValid)
            {
                e.CallbackData = String.Empty;
            }
            string attachedfile = String.Format("attachments/{0}-{1}", testdate, filename);
            e.UploadedFile.SaveAs(MapPath(attachedfile), true);
            e.CallbackData = e.UploadedFile.FileName;
        }

        protected void eucnewjustify_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            string newid = hf2.Get("ID").ToString();
            string filename = e.UploadedFile.FileName.ToString();

            if (!e.IsValid)
            {
                e.CallbackData = String.Empty;
            }

            string attachedfile = String.Format("attachments/{0}-{1}", newid, filename);
            e.UploadedFile.SaveAs(MapPath(attachedfile), true);
            e.CallbackData = filename;
        }

        protected void JUSTLINK_Init(object sender, EventArgs e)
        {
            ASPxHyperLink link = sender as ASPxHyperLink;
            GridViewDataItemTemplateContainer container = ((ASPxHyperLink)sender).NamingContainer as GridViewDataItemTemplateContainer;
            link.ClientSideEvents.Click = String.Format("function (s, e) {{ openhyperlink(s, e, {0}); }}", container.VisibleIndex);
        }

        private void inserttologs(string pstrat, string ptexto, string ptextn, string pperco, string ppercn, string pjusto, string pjustn, string ptargo, string ptargn, string poffo, string poffn, string ptimo, string ptimn, string act)
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("yyyyMMdd");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SPO_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT MAX(LOG_ID) FROM ENCODING_LOGS WHERE LOG_ID LIKE :LOG_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("LOG_ID", string.Format("{0}{1}", dateForID, '%'));

                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader.IsDBNull(0))
                            {
                                newID = String.Format("{0}{1}", dateForID, "0001");
                            }
                            else
                            {
                                string sID = dbReader[0].ToString().Substring(8, 4);
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = String.Format("{0}{1}", dateForID, iID.ToString("D4"));
                            }
                        }
                    }
                    dbConnect.Close();
                }
            }

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_SPO_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO ENCODING_LOGS (LOG_ID, STRAT_ID, TEXT_OLD, TEXT_NEW, PERC_OLD, PERC_NEW, JUST_OLD, JUST_NEW, TARG_OLD, TARG_NEW, OFF_OLD, OFF_NEW, TIME_OLD, TIME_NEW, ACTION_TAKEN, USER_ID, USER_NAME, DATETIME_LOGGED) VALUES (:LOG_ID, :STRAT_ID, :TEXT_OLD, :TEXT_NEW, :PERC_OLD, :PERC_NEW, :JUST_OLD, :JUST_NEW, :TARG_OLD, :TARG_NEW, :OFF_OLD, :OFF_NEW, :TIME_OLD, :TIME_NEW, :ACTION_TAKEN, :USER_ID, :USER_NAME, :DATETIME_LOGGED)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("LOG_ID", newID);
                    dbCommand.Parameters.Add("STRAT_ID", pstrat);
                    dbCommand.Parameters.Add("TEXT_OLD", ptexto);
                    dbCommand.Parameters.Add("TEXT_NEW", ptextn);
                    dbCommand.Parameters.Add("PERC_OLD", pperco);
                    dbCommand.Parameters.Add("PERC_NEW", ppercn);
                    dbCommand.Parameters.Add("JUST_OLD", pjusto);
                    dbCommand.Parameters.Add("JUST_NEW", pjustn);
                    dbCommand.Parameters.Add("TARG_OLD", ptargo);
                    dbCommand.Parameters.Add("TARG_NEW", ptargn);
                    dbCommand.Parameters.Add("OFF_OLD", poffo);
                    dbCommand.Parameters.Add("OFF_NEW", poffn);
                    dbCommand.Parameters.Add("TIME_OLD", ptimo);
                    dbCommand.Parameters.Add("TIME_NEW", ptimn);
                    dbCommand.Parameters.Add("ACTION_TAKEN", act);
                    dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                    dbCommand.Parameters.Add("USER_NAME", Session["FULLNAME"].ToString());
                    dbCommand.Parameters.Add("DATETIME_LOGGED", DateTime.Now);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void spogridmain_HtmlRowPrepared(object sender, ASPxGridViewTableRowEventArgs e)
        {
            if (spogridmain.VisibleRowCount > 0)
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

        protected void spogridmain_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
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
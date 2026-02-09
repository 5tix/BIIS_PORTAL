using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.stratplan
{
    public partial class manage_action_steps : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsCallback)
            {
                if (cmboffice.Value != null)
                {
                    sqlactionstep.SelectParameters["OFFICE_ID"].DefaultValue = cmboffice.Value.ToString();
                    if (deyear.Value == null)
                    {
                        sqlactionstep.SelectCommand = "SELECT A.STRAT_ID, B.STRAT_ID AS SI1, C.STRAT_ID || ' ' || C.STRAT_NAME AS STRAT_PLAN, D.STRAT_ID AS STRAT_SUB_ID, D.STRAT_PARENT || D.STRAT_SEQ || ' ' ||  D.STRAT_NAME AS STRAT_SUB, B.BI_PLAN AS BI_PARENT, A.ACTION_STEP, A.TARGET_RESULT, A.OFFICE_RESPONSIBLE, A.DEADLINE, A.PERC_COMP, A.REMARKS, A.FILE_ATTACHMENT, A.STATUS_2 FROM ACTION_STEPS A INNER JOIN BI_PLAN B ON A.BI_PARENT = B.STRAT_ID INNER JOIN DOJ_STRAT_LKP C ON B.STRAT_PARENT = C.STRAT_ID INNER JOIN DOJ_STRAT_SUB_LKP D ON B.STRAT_PARENT_SUB = D.STRAT_ID WHERE A.OFFICE_ID = :OFFICE_ID";
                    }
                    else
                    {
                        sqlactionstep.SelectCommand = "SELECT A.STRAT_ID, B.STRAT_ID AS SI1, C.STRAT_ID || ' ' || C.STRAT_NAME AS STRAT_PLAN, D.STRAT_ID AS STRAT_SUB_ID, D.STRAT_PARENT || D.STRAT_SEQ || ' ' ||  D.STRAT_NAME AS STRAT_SUB, B.BI_PLAN AS BI_PARENT, A.ACTION_STEP, A.TARGET_RESULT, A.OFFICE_RESPONSIBLE, A.DEADLINE, A.PERC_COMP, A.REMARKS, A.FILE_ATTACHMENT, A.STATUS_2 FROM ACTION_STEPS A INNER JOIN BI_PLAN B ON A.BI_PARENT = B.STRAT_ID INNER JOIN DOJ_STRAT_LKP C ON B.STRAT_PARENT = C.STRAT_ID INNER JOIN DOJ_STRAT_SUB_LKP D ON B.STRAT_PARENT_SUB = D.STRAT_ID WHERE A.OFFICE_ID = :OFFICE_ID AND TRUNC(A.DEADLINE, 'yyyy') = :STRATYEAR";
                        sqlactionstep.SelectParameters.Add("STRATYEAR", System.Data.DbType.DateTime, deyear.Value.ToString());
                        //sqlactionstep.SelectParameters["STRATYEAR"].DefaultValue = deyear.Value.ToString();
                    }
                    sqldojstrat3.SelectParameters["OFFICE_ID"].DefaultValue = cmboffice.Value.ToString();
                }
            }
        }

        protected void cbclusteroffice_Callback(object sender, CallbackEventArgsBase e)
        {
            if (cmbcluster.Value != null)
            {
                sqloffice.SelectParameters["CLUSTER_PARENT"].DefaultValue = cmbcluster.Value.ToString();
            }
        }

        protected void cbdojstrat_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (cmbdojstrat1.Value != null)
            {
                sqldojstrat2.SelectParameters["STRAT_PARENT"].DefaultValue = cmbdojstrat1.Value.ToString();
            }
        }

        protected void cbdojstrat2_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (cmbdojstrat1.Value != null && cmbdojstrat2.Value != null)
            {
                sqldojstrat3.SelectParameters["STRAT_PARENT"].DefaultValue = cmbdojstrat1.Value.ToString();
                sqldojstrat3.SelectParameters["STRAT_PARENT_SUB"].DefaultValue = cmbdojstrat2.Value.ToString();
            }
        }

        protected void cbinsertnewbiplan_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            string newid = getnewid();

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO ACTION_STEPS (STRAT_ID, BI_PARENT, ACTION_STEP, TARGET_RESULT, OFFICE_RESPONSIBLE, DEADLINE, PERC_COMP, REMARKS, DATE_CREATED, CREATED_BY_ID, CREATED_BY_NAME, OFFICE_ID, STATUS_2) VALUES (:STRAT_ID, :BI_PARENT, :ACTION_STEP, :TARGET_RESULT, :OFFICE_RESPONSIBLE, :DEADLINE, :PERC_COMP, :REMARKS, :DATE_CREATED, :CREATED_BY_ID, :CREATED_BY_NAME, :OFFICE_ID, :STATUS_2)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", newid);
                    dbCommand.Parameters.Add("BI_PARENT", cmbdojstrat3.Value);
                    dbCommand.Parameters.Add("ACTION_STEP", mactionstep.Text);
                    dbCommand.Parameters.Add("TARGET_RESULT", mtarget.Text);
                    dbCommand.Parameters.Add("OFFICE_RESPONSIBLE", tboffices.Text);
                    dbCommand.Parameters.Add("DEADLINE", detimeline.Value);
                    dbCommand.Parameters.Add("PERC_COMP", seprogress.Value);
                    dbCommand.Parameters.Add("REMARKS", mjustification.Text);
                    dbCommand.Parameters.Add("DATE_CREATED", DateTime.Now);
                    dbCommand.Parameters.Add("CREATED_BY_ID", "");
                    dbCommand.Parameters.Add("CREATED_BY_NAME", "");
                    dbCommand.Parameters.Add("OFFICE_ID", cmboffice.Value.ToString());
                    dbCommand.Parameters.Add("STATUS_2", cmb2ndstatus.Value.ToString());

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }

            //NEW LOGS INSERT
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO LOGS_ACTION_STEPS (STRAT_ID, ACTION_TAKEN, BI_PARENT_OLD, ACTION_STEP_OLD, TARGET_RESULT_OLD, OFFICE_RESPONSIBLE_OLD, DEADLINE_OLD, PERC_COMP_OLD, REMARKS_OLD, OFFICE_ID_OLD, STATUS_2_OLD, DATE_UPDATED, UPDATED_BY_ID, UPDATED_BY_NAME) VALUES (:STRAT_ID, :ACTION_TAKEN, :BI_PARENT_OLD, :ACTION_STEP_OLD, :TARGET_RESULT_OLD, :OFFICE_RESPONSIBLE_OLD, :DEADLINE_OLD, :PERC_COMP_OLD, :REMARKS_OLD, :OFFICE_ID_OLD, :STATUS_2_OLD, :DATE_UPDATED, :UPDATED_BY_ID, :UPDATED_BY_NAME)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", newid);
                    dbCommand.Parameters.Add("ACTION_TAKEN", "INSERT");
                    dbCommand.Parameters.Add("BI_PARENT_OLD", cmbdojstrat3.Value);
                    dbCommand.Parameters.Add("ACTION_STEP_OLD", mactionstep.Text);
                    dbCommand.Parameters.Add("TARGET_RESULT_OLD", mtarget.Text);
                    dbCommand.Parameters.Add("OFFICE_RESPONSIBLE_OLD", tboffices.Text);
                    dbCommand.Parameters.Add("DEADLINE_OLD", detimeline.Value);
                    dbCommand.Parameters.Add("PERC_COMP_OLD", seprogress.Value);
                    dbCommand.Parameters.Add("REMARKS_OLD", mjustification.Text);
                    dbCommand.Parameters.Add("OFFICE_ID_OLD", cmboffice.Value.ToString());
                    dbCommand.Parameters.Add("STATUS_2_OLD", cmb2ndstatus.Value.ToString());


                    dbCommand.Parameters.Add("DATE_UPDATED", DateTime.Now);
                    dbCommand.Parameters.Add("UPDATED_BY_ID", "");
                    dbCommand.Parameters.Add("UPDATED_BY_NAME", "");

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        private string getnewid()
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("yyyyMMdd");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
            {
                string dbCommandString = "SELECT MAX(STRAT_ID) FROM ACTION_STEPS WHERE STRAT_ID LIKE :STRAT_ID";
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
        protected void gvactionplan_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (e.OldValues["BI_PARENT"].ToString() == e.NewValues["BI_PARENT"].ToString())
            {
                e.NewValues["BI_PARENT"] = hfsp1["hfsp1"].ToString();

                //NEW LOGS INSERT
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
                {
                    string dbCommandString = "INSERT INTO LOGS_ACTION_STEPS (STRAT_ID, ACTION_TAKEN, BI_PARENT_OLD, ACTION_STEP_OLD, TARGET_RESULT_OLD, OFFICE_RESPONSIBLE_OLD, DEADLINE_OLD, PERC_COMP_OLD, REMARKS_OLD, OFFICE_ID_OLD, STATUS_2_OLD, BI_PARENT_NEW, ACTION_STEP_NEW, TARGET_RESULT_NEW, OFFICE_RESPONSIBLE_NEW, DEADLINE_NEW, PERC_COMP_NEW, REMARKS_NEW, OFFICE_ID_NEW, STATUS_2_NEW, DATE_UPDATED, UPDATED_BY_ID, UPDATED_BY_NAME) VALUES (:STRAT_ID, :ACTION_TAKEN, :BI_PARENT_OLD, :ACTION_STEP_OLD, :TARGET_RESULT_OLD, :OFFICE_RESPONSIBLE_OLD, :DEADLINE_OLD, :PERC_COMP_OLD, :REMARKS_OLD, :OFFICE_ID_OLD, :STATUS_2_OLD, :BI_PARENT_NEW, :ACTION_STEP_NEW, :TARGET_RESULT_NEW, :OFFICE_RESPONSIBLE_NEW, :DEADLINE_NEW, :PERC_COMP_NEW, :REMARKS_NEW, :OFFICE_ID_NEW, :STATUS_2_NEW, :DATE_UPDATED, :UPDATED_BY_ID, :UPDATED_BY_NAME)";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("STRAT_ID", e.OldValues["STRAT_ID"].ToString());
                        dbCommand.Parameters.Add("ACTION_TAKEN", "UPDATE");

                        dbCommand.Parameters.Add("BI_PARENT_OLD", e.NewValues["BI_PARENT"].ToString());
                        dbCommand.Parameters.Add("ACTION_STEP_OLD", e.OldValues["ACTION_STEP"].ToString());
                        dbCommand.Parameters.Add("TARGET_RESULT_OLD", e.OldValues["TARGET_RESULT"].ToString());
                        dbCommand.Parameters.Add("OFFICE_RESPONSIBLE_OLD", e.OldValues["OFFICE_RESPONSIBLE"].ToString());
                        dbCommand.Parameters.Add("DEADLINE_OLD", e.OldValues["DEADLINE"]);
                        dbCommand.Parameters.Add("PERC_COMP_OLD", e.OldValues["PERC_COMP"].ToString());
                        dbCommand.Parameters.Add("REMARKS_OLD", e.OldValues["REMARKS"].ToString());
                        dbCommand.Parameters.Add("OFFICE_ID_OLD", cmboffice.Value.ToString());
                        dbCommand.Parameters.Add("STATUS_2_OLD", e.OldValues["STATUS_2"].ToString());

                        dbCommand.Parameters.Add("BI_PARENT_NEW", e.NewValues["BI_PARENT"]);
                        dbCommand.Parameters.Add("ACTION_STEP_NEW", e.NewValues["ACTION_STEP"]);
                        dbCommand.Parameters.Add("TARGET_RESULT_NEW", e.NewValues["TARGET_RESULT"]);
                        dbCommand.Parameters.Add("OFFICE_RESPONSIBLE_NEW", e.NewValues["OFFICE_RESPONSIBLE"]);
                        dbCommand.Parameters.Add("DEADLINE_NEW", e.NewValues["DEADLINE"]);
                        dbCommand.Parameters.Add("PERC_COMP_NEW", e.NewValues["PERC_COMP"].ToString());
                        dbCommand.Parameters.Add("REMARKS_NEW", e.NewValues["REMARKS"]);
                        dbCommand.Parameters.Add("OFFICE_ID_NEW", cmboffice.Value.ToString());
                        dbCommand.Parameters.Add("STATUS_2_NEW", e.NewValues["STATUS_2"].ToString());


                        dbCommand.Parameters.Add("DATE_UPDATED", DateTime.Now);
                        dbCommand.Parameters.Add("UPDATED_BY_ID", "");
                        dbCommand.Parameters.Add("UPDATED_BY_NAME", "");

                        dbConnect.Open();
                        dbCommand.ExecuteNonQuery();
                        dbConnect.Close();
                    }
                }
            }
        }

        protected void gvactionplan_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            //NEW LOGS INSERT
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO LOGS_ACTION_STEPS (STRAT_ID, ACTION_TAKEN, BI_PARENT_OLD, ACTION_STEP_OLD, TARGET_RESULT_OLD, OFFICE_RESPONSIBLE_OLD, DEADLINE_OLD, PERC_COMP_OLD, REMARKS_OLD, OFFICE_ID_OLD, STATUS_2_OLD, DATE_UPDATED, UPDATED_BY_ID, UPDATED_BY_NAME) VALUES (:STRAT_ID, :ACTION_TAKEN, :BI_PARENT_OLD, :ACTION_STEP_OLD, :TARGET_RESULT_OLD, :OFFICE_RESPONSIBLE_OLD, :DEADLINE_OLD, :PERC_COMP_OLD, :REMARKS_OLD, :OFFICE_ID_OLD, :STATUS_2_OLD, :DATE_UPDATED, :UPDATED_BY_ID, :UPDATED_BY_NAME)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", e.Values["STRAT_ID"].ToString());
                    dbCommand.Parameters.Add("ACTION_TAKEN", "DELETE");
                    dbCommand.Parameters.Add("BI_PARENT_OLD", e.Values["BI_PARENT"].ToString());
                    dbCommand.Parameters.Add("ACTION_STEP_OLD", e.Values["ACTION_STEP"].ToString());
                    dbCommand.Parameters.Add("TARGET_RESULT_OLD", e.Values["TARGET_RESULT"].ToString());
                    dbCommand.Parameters.Add("OFFICE_RESPONSIBLE_OLD", e.Values["OFFICE_RESPONSIBLE"].ToString());
                    dbCommand.Parameters.Add("DEADLINE_OLD", e.Values["DEADLINE"]);
                    dbCommand.Parameters.Add("PERC_COMP_OLD", e.Values["PERC_COMP"].ToString());
                    dbCommand.Parameters.Add("REMARKS_OLD", e.Values["REMARKS"].ToString());
                    dbCommand.Parameters.Add("OFFICE_ID_OLD", cmboffice.Value.ToString());
                    dbCommand.Parameters.Add("STATUS_2_OLD", e.Values["STATUS_2"].ToString());


                    dbCommand.Parameters.Add("DATE_UPDATED", DateTime.Now);
                    dbCommand.Parameters.Add("UPDATED_BY_ID", "");
                    dbCommand.Parameters.Add("UPDATED_BY_NAME", "");

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void gvactionstep_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            ASPxGridView gridView = sender as ASPxGridView;
            if (e.Column.FieldName == "BI_PARENT")
            {
                ASPxComboBox cmbbiplan = e.Editor as ASPxComboBox;
                var value = gridView.GetRowValuesByKeyValue(e.KeyValue, "STRAT_SUB_ID");
                cmbbiplan.DataSourceID = "editsqlbiplan";
                editsqlbiplan.SelectParameters["STRAT_PARENT_SUB"].DefaultValue = value.ToString();
                cmbbiplan.DataBind();
            }
        }

        protected void gvactionstep_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "PERC_COMP")
            {
                try
                {
                    //DELAYED
                    if ((Convert.ToInt32(e.GetValue("PERC_COMP").ToString()) < 100) && Convert.ToDateTime(e.GetValue("DEADLINE").ToString()) < DateTime.Now)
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
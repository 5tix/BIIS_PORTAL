using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using DevExpress.Web;

namespace BIIS_PORTAL.stratplan
{
    public partial class manage_strat_plan : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            editsqldojstrat1.SelectCommand = "SELECT STRAT_ID, STRAT_ID ||' ' || STRAT_NAME AS STRAT_NAME FROM DOJ_STRAT_LKP ORDER BY STRAT_ID";
            editsqldojstrat2.SelectCommand = "SELECT STRAT_ID, STRAT_PARENT || UPPER(STRAT_SEQ) || ' ' || STRAT_NAME AS STRAT_NAME FROM DOJ_STRAT_SUB_LKP WHERE STRAT_PARENT = :STRAT_PARENT ORDER BY STRAT_NAME";
            if (IsCallback)
            {
                if (cmboffice.Value != null)
                {
                    sqlbiplan.SelectParameters["OFFICE_ID"].DefaultValue = cmboffice.Value.ToString();
                    if (deyear.Value == null)
                    {
                        sqlbiplan.SelectCommand = "SELECT A.STRAT_ID, B.STRAT_ID AS SI1, C.STRAT_ID AS SI2, B.STRAT_ID || ' ' || B.STRAT_NAME AS STRAT_PARENT, C.STRAT_PARENT || UPPER(C.STRAT_SEQ) || ' ' ||  C.STRAT_NAME AS STRAT_PARENT_SUB, A.BI_PLAN FROM BI_PLAN A INNER JOIN DOJ_STRAT_LKP B ON A.STRAT_PARENT = B.STRAT_ID INNER JOIN DOJ_STRAT_SUB_LKP C ON A.STRAT_PARENT_SUB = C.STRAT_ID INNER JOIN (SELECT BI_PARENT, TRUNC(MAX(DEADLINE), 'yyyy') AS DEADLINE FROM ACTION_STEPS GROUP BY BI_PARENT) D ON A.STRAT_ID = D.BI_PARENT WHERE A.OFFICE_ID = :OFFICE_ID";
                    }
                    else
                    {
                        sqlbiplan.SelectCommand = "SELECT A.STRAT_ID, B.STRAT_ID AS SI1, C.STRAT_ID AS SI2, B.STRAT_ID || ' ' || B.STRAT_NAME AS STRAT_PARENT, C.STRAT_PARENT || UPPER(C.STRAT_SEQ) || ' ' ||  C.STRAT_NAME AS STRAT_PARENT_SUB, A.BI_PLAN FROM BI_PLAN A INNER JOIN DOJ_STRAT_LKP B ON A.STRAT_PARENT = B.STRAT_ID INNER JOIN DOJ_STRAT_SUB_LKP C ON A.STRAT_PARENT_SUB = C.STRAT_ID INNER JOIN (SELECT BI_PARENT, TRUNC(MAX(DEADLINE), 'yyyy') AS DEADLINE FROM ACTION_STEPS GROUP BY BI_PARENT) D ON A.STRAT_ID = D.BI_PARENT WHERE A.OFFICE_ID = :OFFICE_ID AND TRUNC(D.DEADLINE, 'yyyy') = :STRATYEAR";
                        sqlbiplan.SelectParameters.Add("STRATYEAR", System.Data.DbType.DateTime, deyear.Value.ToString());
                    }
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

        protected void cbinsertnewbiplan_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            string newid = getnewid();

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO BI_PLAN (STRAT_ID, STRAT_PARENT, STRAT_PARENT_SUB, BI_PLAN, DATE_CREATED, CREATED_BY_ID, CREATED_BY_NAME, OFFICE_ID) VALUES (:STRAT_ID, :STRAT_PARENT, :STRAT_PARENT_SUB, :BI_PLAN, :DATE_CREATED, :CREATED_BY_ID, :CREATED_BY_NAME, :OFFICE_ID)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", newid);
                    dbCommand.Parameters.Add("STRAT_PARENT", cmbdojstrat1.Value);
                    dbCommand.Parameters.Add("STRAT_PARENT_SUB", cmbdojstrat2.Value);
                    dbCommand.Parameters.Add("BI_PLAN", mbiplan.Value);
                    dbCommand.Parameters.Add("DATE_CREATED", DateTime.Now);
                    dbCommand.Parameters.Add("CREATED_BY_ID", "");
                    dbCommand.Parameters.Add("CREATED_BY_NAME", "");
                    dbCommand.Parameters.Add("OFFICE_ID", cmboffice.Value.ToString());

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }

            //NEW LOGS INSERT
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO LOGS_BI_PLAN (STRAT_ID, ACTION_TAKEN, STRAT_PARENT_OLD, STRAT_PARENT_SUB_OLD, BI_PLAN_OLD,OFFICE_ID_OLD, DATE_UPDATED, UPDATED_BY_ID, UPDATED_BY_NAME) VALUES (:STRAT_ID, :ACTION_TAKEN, :STRAT_PARENT_OLD, :STRAT_PARENT_SUB_OLD, :BI_PLAN_OLD, :OFFICE_ID_OLD, :DATE_UPDATED, :UPDATED_BY_ID, :UPDATED_BY_NAME)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", newid);
                    dbCommand.Parameters.Add("ACTION_TAKEN", "INSERT");
                    dbCommand.Parameters.Add("STRAT_PARENT_OLD", cmbdojstrat1.Value);
                    dbCommand.Parameters.Add("STRAT_PARENT_SUB_OLD", cmbdojstrat2.Value);
                    dbCommand.Parameters.Add("BI_PLAN_OLD", mbiplan.Value);
                    dbCommand.Parameters.Add("OFFICE_ID_OLD", cmboffice.Value.ToString());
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
                string dbCommandString = "SELECT MAX(STRAT_ID) FROM BI_PLAN WHERE STRAT_ID LIKE :STRAT_ID";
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

        protected void gvbiplan_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (e.OldValues["STRAT_PARENT"].ToString() == e.NewValues["STRAT_PARENT"].ToString())
            {
                e.NewValues["STRAT_PARENT"] = hfsp1["hfsp1"].ToString();
                e.NewValues["STRAT_PARENT_SUB"] = hfsp2["hfsp2"].ToString();

                //NEW LOGS INSERT
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
                {
                    string dbCommandString = "INSERT INTO LOGS_BI_PLAN (STRAT_ID, ACTION_TAKEN, STRAT_PARENT_OLD, STRAT_PARENT_SUB_OLD, BI_PLAN_OLD, OFFICE_ID_OLD, STRAT_PARENT_NEW, STRAT_PARENT_SUB_NEW, BI_PLAN_NEW, OFFICE_ID_NEW, DATE_UPDATED, UPDATED_BY_ID, UPDATED_BY_NAME) VALUES (:STRAT_ID, :ACTION_TAKEN, :STRAT_PARENT_OLD, :STRAT_PARENT_SUB_OLD, :BI_PLAN_OLD, :OFFICE_ID_OLD, :STRAT_PARENT_NEW, :STRAT_PARENT_SUB_NEW, :BI_PLAN_NEW, :OFFICE_ID_NEW, :DATE_UPDATED, :UPDATED_BY_ID, :UPDATED_BY_NAME)";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("STRAT_ID", e.OldValues["STRAT_ID"].ToString());
                        dbCommand.Parameters.Add("ACTION_TAKEN", "UPDATE");

                        dbCommand.Parameters.Add("STRAT_PARENT_OLD", e.NewValues["STRAT_PARENT"].ToString());
                        dbCommand.Parameters.Add("STRAT_PARENT_SUB_OLD", e.NewValues["STRAT_PARENT_SUB"].ToString());
                        dbCommand.Parameters.Add("BI_PLAN_OLD", e.OldValues["BI_PLAN"].ToString());
                        dbCommand.Parameters.Add("OFFICE_ID_OLD", cmboffice.Value.ToString());

                        dbCommand.Parameters.Add("STRAT_PARENT_NEW", e.NewValues["STRAT_PARENT"].ToString());
                        dbCommand.Parameters.Add("STRAT_PARENT_SUB_NEW", e.NewValues["STRAT_PARENT_SUB"].ToString());
                        dbCommand.Parameters.Add("BI_PLAN_NEW", e.NewValues["BI_PLAN"].ToString());
                        dbCommand.Parameters.Add("OFFICE_ID_NEW", cmboffice.Value.ToString());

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

        protected void gvbiplan_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            //NEW LOGS INSERT
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_STRATPLAN"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO LOGS_BI_PLAN (STRAT_ID, ACTION_TAKEN, STRAT_PARENT_OLD, STRAT_PARENT_SUB_OLD, BI_PLAN_OLD,OFFICE_ID_OLD, DATE_UPDATED, UPDATED_BY_ID, UPDATED_BY_NAME) VALUES (:STRAT_ID, :ACTION_TAKEN, :STRAT_PARENT_OLD, :STRAT_PARENT_SUB_OLD, :BI_PLAN_OLD, :OFFICE_ID_OLD, :DATE_UPDATED, :UPDATED_BY_ID, :UPDATED_BY_NAME)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STRAT_ID", e.Values["STRAT_ID"].ToString());
                    dbCommand.Parameters.Add("ACTION_TAKEN", "DELETE");
                    dbCommand.Parameters.Add("STRAT_PARENT_OLD", e.Values["SI1"].ToString());
                    dbCommand.Parameters.Add("STRAT_PARENT_SUB_OLD", e.Values["SI2"].ToString());
                    dbCommand.Parameters.Add("BI_PLAN_OLD", e.Values["BI_PLAN"].ToString());
                    dbCommand.Parameters.Add("OFFICE_ID_OLD", cmboffice.Value.ToString());
                    dbCommand.Parameters.Add("DATE_UPDATED", DateTime.Now);
                    dbCommand.Parameters.Add("UPDATED_BY_ID", "");
                    dbCommand.Parameters.Add("UPDATED_BY_NAME", "");

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void gvbiplan_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            ASPxGridView gridView = sender as ASPxGridView;
            if (gridView.IsEditing && e.Column.FieldName == "STRAT_PARENT_SUB")
            {
                ASPxComboBox cmbSTRAT_PARENT_SUB = e.Editor as ASPxComboBox;
                cmbSTRAT_PARENT_SUB.Callback += STRAT_PARENT_SUB_Callback;
                var cmbSTRAT_PARENT = gridView.GetRowValues(e.VisibleIndex, "STRAT_PARENT");
                if (e.KeyValue != DBNull.Value && e.KeyValue != null && cmbSTRAT_PARENT != null && cmbSTRAT_PARENT != DBNull.Value)
                {
                    fillsubparentcmb(cmbSTRAT_PARENT_SUB, cmbSTRAT_PARENT.ToString());
                }
                else
                {
                    cmbSTRAT_PARENT_SUB.DataSourceID = null;
                    cmbSTRAT_PARENT_SUB.Items.Clear();
                }
            }
        }

        private void fillsubparentcmb(ASPxComboBox STRAT_PARENT_SUB, string STRAT_PARENT)
        {
            if (string.IsNullOrEmpty(STRAT_PARENT)) return;

            editsqldojstrat2.SelectParameters["STRAT_PARENT"].DefaultValue = STRAT_PARENT;
            STRAT_PARENT_SUB.DataSourceID = "editsqldojstrat2";
            STRAT_PARENT_SUB.DataBindItems();
        }

        private void STRAT_PARENT_SUB_Callback(object sender, CallbackEventArgsBase e)
        {
            fillsubparentcmb(sender as ASPxComboBox, e.Parameter);
        }
    }
}
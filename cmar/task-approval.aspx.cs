using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cmar
{
    public partial class task_approval : System.Web.UI.Page
    {
        public static OracleConnection GetConnectionCMAR()
        {
            String connection = ConfigurationManager.ConnectionStrings["CMAR_SRC"].ToString();
            return new OracleConnection(connection);
        }
        public OracleConnection GetConnectionCMAR1()
        {
            String connection = ConfigurationManager.ConnectionStrings["CMAR_SRC"].ToString();
            return new OracleConnection(connection);
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST LAYDIA";
            //END TEST

            MainGrid.DataBind();
        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await GetMainGridLists_Approval();
        }

        public async Task<IEnumerable<GridLists_Main>> GetMainGridLists_Approval()
        {
            using (IDbConnection connection = GetConnectionCMAR())
                return await connection.QueryAsync<GridLists_Main>(sql: @"SELECT * FROM BI_CMAR WHERE ID IN (SELECT CMAR_ID FROM BI_CMAR_LOGS WHERE ACTION = 'REVIEWED' AND CMAR_ID NOT IN (SELECT CMAR_ID FROM BI_CMAR_LOGS WHERE ACTION = 'APPROVED') ) AND STATUS = 'ACTIVE'  ");
        }
        public class GridLists_Main
        {
            public string ID { get; set; }
            public string FULLNAME { get; set; }
            public string TASK_TYPE { get; set; }
            public string TASK { get; set; }
        }

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                lblSelID.Text = hidDetails["Id"].ToString();
                lblSelTaskBy.Text = hidDetails["TaskBy"].ToString();
                lblTaskType.Text = hidDetails["TaskType"].ToString();
                lblTask.Text = hidDetails["Task"].ToString();
                lblTaskBy1.Text = hidDetails["TaskBy"].ToString();
                getReviewDetails(hidDetails["Id"].ToString());
            }
            catch (Exception ex)
            {

            }

        }

        private Boolean getReviewDetails(string taskID)
        {
            bool tempBool;
            using (var conn = GetConnectionCMAR1())
            {
                conn.Open();
                using (var cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = "SELECT * FROM BI_CMAR_LOGS WHERE CMAR_ID = :CMAR_ID AND ACTION = 'REVIEWED' ORDER BY DATE_ACTION DESC";
                    cmd.Parameters.Add("CMAR_ID", OracleDbType.Varchar2).Value = taskID;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {

                                var tempReviewDate = Convert.ToDateTime(dr["DATE_ACTION"].ToString()).ToString("MM/dd/yyyy");
                                lblReviewBy.Text = dr["FULLNAME"].ToString();
                                lblReviewDate.Text = tempReviewDate;
                                lblReviewRemarks.Text = dr["CHANGES"].ToString();
                                tempBool = true;
                            }
                            else
                            {
                                tempBool = false;
                            }
                        }
                        catch (Exception ex)
                        {
                            tempBool = false;
                        }

                    }
                }
                conn.Close();
                return tempBool;
            }

        }

        protected void cbpStartAction_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (txtRemarks.Text == "")
            {
                cbActionResult.Value = "remarks-required";
                lblMsg.Text = "REMARKS FIELD REQUIRED!";
                return;
            }
            else
            {
                if (startSubmit(hidDetails["Id"].ToString()) == true)
                {
                    btnSubmit.Visible = false;
                    cbActionResult.Value = "success";
                    lblMsg.Text = "REMARKS SUCCESSFULLY REVIEWED";
                }
                else
                {
                    cbActionResult.Value = "error";
                    lblMsg.Text = "ERROR..";
                }
            }
        }
        public bool startSubmit(string taskID)
        {
            bool tempBool;
            using (var conn = GetConnectionCMAR1())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {

                            string query1 = "INSERT INTO BI_CMAR_LOGS (USER_ID, CMAR_ID, FULLNAME, ACTION, CHANGES) VALUES (:USER_ID, :CMAR_ID, :FULLNAME, :ACTION, :CHANGES)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("USER_ID", OracleDbType.NVarchar2).Value = Session["USER_ID"].ToString();
                            cmd.Parameters.Add("CMAR_ID", OracleDbType.NVarchar2).Value = taskID;
                            cmd.Parameters.Add("FULLNAME", OracleDbType.NVarchar2).Value = Session["FULLNAME"].ToString();
                            cmd.Parameters.Add("ACTION", OracleDbType.NVarchar2).Value = "APPROVED";
                            cmd.Parameters.Add("CHANGES", OracleDbType.NVarchar2).Value = txtRemarks.Text;
                            cmd.ExecuteNonQuery();


                            transaction.Commit();
                            tempBool = true;
                            //return true;
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false;
                            //return false;
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }



        }
    }
}
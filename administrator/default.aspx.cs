using Oracle.ManagedDataAccess.Client;
using System;
using System.Configuration;
using DevExpress.Web;
using BIIS_PORTAL.Helper;
using DATA_ENCRYPTION;
using System.Collections.Generic;
using static BIIS_PORTAL.Helper.BISystemCentralHelper;
using System.Linq;
using System.Threading.Tasks;
using Dapper;


namespace BIIS_PORTAL.administrator
{
    public partial class index : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                return;
            }
            Search();
            await SearchByLocation();
        }

        // begin manage pages //
        protected void gridviewPages_CustomColumnDisplayText(object sender, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.FieldName == "PARENT_ID" && e.Value == System.DBNull.Value)
                e.DisplayText = "ROOT";
        }
        protected void gridviewPages_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["PAGE_ADDRESS"] = (e.NewValues["PAGE_ADDRESS"] == null) ? null : e.NewValues["PAGE_ADDRESS"].ToString().ToLower();
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
        }
        protected void gridviewPages_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["PAGE_ADDRESS"] = (e.NewValues["PAGE_ADDRESS"] == null) ? null : e.NewValues["PAGE_ADDRESS"].ToString().ToLower();
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewPages_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                }
                catch (Exception)
                {
                    e.Cancel = true;
                }
                using (OracleTransaction tran = conn.BeginTransaction())
                {
                    try
                    {
                        using (OracleCommand cmd = conn.CreateCommand())
                        {
                            cmd.Transaction = tran;
                            cmd.CommandText = "DELETE FROM USER_GROUPS_PAGE_ACCESS WHERE PAGE_ID = :PAGE_ID";
                            cmd.Parameters.Add("PAGE_ID", OracleDbType.Varchar2).Value = e.Values[0];
                            cmd.ExecuteNonQuery();
                            cmd.Parameters.Clear();
                            cmd.CommandText = "UPDATE WEB_CONTENT SET PARENT_ID = NULL WHERE PARENT_ID = :PARENT_ID";
                            cmd.Parameters.Add("PARENT_ID", OracleDbType.Varchar2).Value = e.Values[0];
                            cmd.ExecuteNonQuery();
                            tran.Commit();
                        }
                    }
                    catch (Exception)
                    {
                        tran.Rollback();
                        e.Cancel = true;
                    }
                }
            }
        }
        // end manage pages //

        // begin manage groups //
        protected void gridviewGroups_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
        }
        protected void gridviewGroups_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewGroups_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                }
                catch (Exception)
                {

                    e.Cancel = true;
                }
                using (OracleTransaction tran = conn.BeginTransaction())
                {
                    try
                    {
                        using (OracleCommand cmd = conn.CreateCommand())
                        {
                            cmd.Transaction = tran;

                            cmd.CommandText = "DELETE FROM USER_GROUPS_ASSIGN WHERE USER_GROUPS_ID = :USER_GROUPS_ID";
                            cmd.Parameters.Add("USER_GROUPS_ID", OracleDbType.Varchar2).Value = e.Values[0];
                            cmd.ExecuteNonQuery();
                            tran.Commit();
                        }
                    }
                    catch (Exception)
                    {
                        tran.Rollback();
                        e.Cancel = true;
                    }
                }
            }
        }
        // end manage groups //

        // begin manage groups access //
        protected void gridviewGroupsPageAccess_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["USER_GROUPS_ID"] = cboGroup.Value;
        }
        protected void gridviewGroupsPageAccess_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewGroupsPageAccess_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
        }
        protected void gridviewGroupsPageAccess_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if (e.Column.FieldName != "PAGE_ID")
                return;
            SqlDataSourcePage.SelectCommand = string.Format("SELECT ID, PARENT_ID, PAGE_NAME, PAGE_ADDRESS FROM WEB_CONTENT WHERE ID NOT IN (SELECT PAGE_ID FROM USER_GROUPS_PAGE_ACCESS WHERE USER_GROUPS_ID = '{0}') ORDER BY PAGE_NAME", cboGroup.Value);
        }
        protected void gridviewGroupsPageAccess_CommandButtonInitialize(object sender, ASPxGridViewCommandButtonEventArgs e)
        {
            if (cboGroup.Value == null)
                e.Visible = false;
        }
        // end manage groups access //

        // begin manage users //
        void Search()
        {
            var btnEditSearch = gridviewUserAccounts.Toolbars[0].Items.FindByName("txtSearchTB").FindControl("txtSearchUsers") as ASPxButtonEdit;
            var value = btnEditSearch.Text;

            var helper = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
            var res = helper.FindUserAccountByName(Session["USER_ACCOUNT_TOKEN"].ToString(), value);
            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                gridviewUserAccounts.DataSource = res.Data;
                gridviewUserAccounts.DataBind();
            }
        }
        protected void gridviewUserAccounts_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            var oldStatus = (bool)e.OldValues["IsEnabled"];
            var newStatus = (bool)e.NewValues["IsEnabled"];
            var userId = e.Keys["UserId"].ToString();
            if (oldStatus == newStatus)
                return;
            var helper = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
            var res = helper.ChangeUserAccountStatus(Session["USER_ACCOUNT_TOKEN"].ToString(), userId, newStatus);
            if (res.StatusCode == System.Net.HttpStatusCode.OK)
            {
                return;
            }
            else
            {
                throw new Exception(res.StatusCode.ToString());
            }
        }
        protected void gridviewUserAccounts_RowUpdated(object sender, DevExpress.Web.Data.ASPxDataUpdatedEventArgs e)
        {
            if (e.Exception.Message == "Specified method is not supported.")
            {
                Search();
                e.ExceptionHandled = true;
            }
        }
        protected void gridviewUserAccounts_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            var userId = gridviewUserAccounts.GetRowValues(gridviewUserAccounts.FocusedRowIndex, "UserId").ToString();
            var fullname = gridviewUserAccounts.GetRowValues(gridviewUserAccounts.FocusedRowIndex, "FullName").ToString();


            var helper = new BISystemCentralHelper(new Uri(ConfigurationManager.AppSettings["BI_SYSTEM_CENTRAL_URI"]));
            
            var res = helper.ResetAccountCredentials(Session["USER_ACCOUNT_TOKEN"].ToString(), userId);
            if (res.StatusCode != System.Net.HttpStatusCode.OK)
                throw new Exception(res.StatusCode.ToString());
            Search();

            var lname = fullname.Split(',');
            var unNpw = lname[0] + DateTime.Now.ToString("yyMMdd");
            using (OracleConnection conn = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_PORTAL_OracleDataAccessClient"].ConnectionString))
            {
                try
                {
                    conn.Open();
                    using (OracleCommand cmd = conn.CreateCommand())
                    {



                        var sql = "UPDATE USER_ACCOUNTS SET USERNAME = :USERNAME, PASSWORD = :PASSWORD, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME WHERE USER_ID = :USER_ID";


                        var ph = new Microsoft.AspNet.Identity.PasswordHasher();
                        var encryptedPassword = ph.HashPassword(unNpw);

                        cmd.CommandText = sql;


                        cmd.Parameters.Add("USERNAME", OracleDbType.Varchar2).Value = unNpw;

                        cmd.Parameters.Add("PASSWORD", OracleDbType.Varchar2).Value = encryptedPassword;

                        cmd.Parameters.Add("UP_BY_USER_ID", OracleDbType.Varchar2).Value = Session["USER_ID"];
                        cmd.Parameters.Add("UP_BY_FULLNAME", OracleDbType.Varchar2).Value = Session["FULLNAME"];


                        cmd.Parameters.Add("USER_ID", OracleDbType.Varchar2).Value = userId;

                        cmd.ExecuteNonQuery();
                    }

                }
                catch (Exception EX)
                {

                }

            }


        }
        // end manage users //

        // begin manage user access //
        protected void gridviewUserGroups_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["USER_ID"] = cboUser.Value;
       }
        protected void gridviewUserGroups_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewUserGroups_RowDeleting(object sender, DevExpress.Web.Data.ASPxDataDeletingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
        }
        protected void gridviewUserGroups_CommandButtonInitialize(object sender, DevExpress.Web.ASPxGridViewCommandButtonEventArgs e)
        {
            if (cboUser.Value == null)
                e.Visible = false;
        }
        protected void gridviewUserGroups_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if (e.Column.FieldName != "USER_GROUPS_ID")
                return;
            SqlDataSourceGroup.SelectCommand = string.Format("SELECT ID, GROUP_NAME, GROUP_DESC, GROUP_ACCESS_TYPE FROM USER_GROUPS WHERE ID NOT IN (SELECT USER_GROUPS_ID FROM USER_GROUPS_ASSIGN WHERE USER_ID = '{0}') ORDER BY GROUP_NAME", cboUser.Value);
        }

        //FindByLocationClass Section
        public static OracleConnection GetConnection()
        {
            //CONNECTION STRING FOR THE PROGRAM
            String connection = ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ToString();
            return new OracleConnection(connection);
        }

        public class EMPLocation
        {
            public string USER_ID { get; set; }
            public string FULLNAME { get; set; }
            public string ASSIGNED_LOC { get; set; }

            public string TELLER_CODE_ARIS { get; set; }
        }

        async Task SearchByLocation()
        {
            var btnEditSearch = gridViewUserAccountEmpLocation.Toolbars[0].Items.FindByName("txtSearchTBLocation").FindControl("txtSearchUsersLocation") as ASPxButtonEdit;
            var value = btnEditSearch.Text;
            Session["btnSearch"] = value;
            gridViewUserAccountEmpLocation.DataBind();
        }

        public async Task<IEnumerable<EMPLocation>> GetEmployeeInformationAsync(string name)
        {
            using (System.Data.IDbConnection connection = GetConnection())
                return await connection.QueryAsync<EMPLocation>("SELECT USER_ID, FULLNAME, ASSIGNED_LOC FROM EMP_INFO WHERE FULLNAME LIKE :NAME", param: new { NAME = "%" + name.ToUpper() + "%" });
        }
        public async Task UpdateEmployeeInformationAsync(string ID, string LocationCode)
        {
            using (System.Data.IDbConnection connection = GetConnection())
                await connection.ExecuteAsync("UPDATE EMP_INFO SET ASSIGNED_LOC = :LOCATION_CODE WHERE (USER_ID = :ID)", new { LOCATION_CODE = LocationCode, ID = ID });
        }

        protected async void gridViewUserAccountEmpLocation_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

            if (e.NewValues["ASSIGNED_LOC"] == null)
            {
                e.Cancel = true;
                return;
            }

            var ApplicationID = e.Keys[0].ToString();
            var LocationCode = e.NewValues["ASSIGNED_LOC"].ToString();
            await UpdateEmployeeInformationAsync(ApplicationID, LocationCode);
            gridViewUserAccountEmpLocation.DataBind();
            e.Cancel = true;
            gridViewUserAccountEmpLocation.CancelEdit();
        }

        protected async void gridViewUserAccountEmpLocation_DataBinding(object sender, EventArgs e)
        {
            gridViewUserAccountEmpLocation.DataSource = await GetEmployeeInformationAsync(Session["btnSearch"].ToString());
        }

        async Task SearchByTellerAris()
        {
            var btnEditSearch = gridViewUserAccountEmpLocation.Toolbars[0].Items.FindByName("txtSearchTBTellerAris").FindControl("txtSearchUsersTellerARIS") as ASPxButtonEdit;
            var value = btnEditSearch.Text;
            Session["btnSearch"] = value;
            gvaristeller.DataBind();
        }

        public async Task<IEnumerable<EMPLocation>> GetEmployeeInformationAsyncARISTeller(string name)
        {
            using (System.Data.IDbConnection connection = GetConnection())
                return await connection.QueryAsync<EMPLocation>("SELECT USER_ID, FULLNAME, TELLER_CODE_ARIS FROM EMP_INFO WHERE FULLNAME LIKE :NAME", param: new { NAME = "%" + name.ToUpper() + "%" });
        }
        public async Task UpdateEmployeeInformationAsyncARISTeller(string ID, string LocationCode)
        {
            using (System.Data.IDbConnection connection = GetConnection())
                await connection.ExecuteAsync("UPDATE EMP_INFO SET TELLER_CODE_ARIS = :TELLER_CODE_ARIS WHERE (USER_ID = :ID)", new { TELLER_CODE_ARIS = LocationCode, ID = ID });
        }

        protected async void gvaristeller_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            //var ApplicationID = e.Keys[0].ToString();
            var ApplicationID = hfuserid["userid"].ToString();
            var TellerCode = getNewTeller();
            await UpdateEmployeeInformationAsyncARISTeller(ApplicationID, TellerCode);
            gridViewUserAccountEmpLocation.DataBind();
            e.Cancel = true;
            gridViewUserAccountEmpLocation.CancelEdit();
        }

        protected async void gvaristeller_DataBinding(object sender, EventArgs e)
        {
            gvaristeller.DataSource = await GetEmployeeInformationAsyncARISTeller(Session["btnSearch"].ToString());
        }

        private string getNewTeller()
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("yyyyMMdd");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ASIS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT max(TELLER_CODE_ARIS) FROM EMP_INFO";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbConnect.Open();
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader.IsDBNull(0))
                            {
                                newID = "001";
                            }
                            else
                            {
                                string sID = dbReader[0].ToString();
                                int iID = Convert.ToInt32(sID);
                                iID++;
                                newID = iID.ToString("D3");
                            }

                        }
                    }

                    dbConnect.Close();
                }
            }
            return newID;
        }
        // end manage user access //
    }
}
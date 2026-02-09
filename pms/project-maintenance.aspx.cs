using Oracle.ManagedDataAccess.Client;
using System;
using System.Data;
using System.Configuration;
using DevExpress.Web;
using BIIS_PORTAL.Helper;
using DATA_ENCRYPTION;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Dapper;
using BIIS_PORTAL.pms.cls;
using static BIIS_PORTAL.pms.cls.ProjConnection;
using static BIIS_PORTAL.pms.cls.ProjModel;
using static BIIS_PORTAL.pms.cls.ProjQuery;

namespace BIIS_PORTAL.pms
{
    public partial class project_maintenance : System.Web.UI.Page
    {
        ProjConnection pc = new ProjConnection();
        ProjModel pm = new ProjModel();
        ProjQuery pq = new ProjQuery();

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "0012300";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "TEST LAYDIA";
            //END TEST

            gridProjectType.DataBind();
            gridProjectTypeSteps.DataBind();
            //gridProjectStatus.DataBind();
        }

        protected void cbpAction_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }

        #region "Project Type"
        protected async void gridProjectType_DataBinding(object sender, EventArgs e)
        {
            gridProjectType.DataSource = await GetProjectTypeLists();
        }

        public async Task<IEnumerable<csGridProjectType>> GetProjectTypeLists()
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridProjectType>(sql: @"SELECT * FROM PROJ_TYPE ORDER BY CREATED ASC");
        }

        protected async void gridProjectType_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var tempNewTypeName = e.NewValues["TYPE_NAME"].ToString();
            var tempNewStatus = e.NewValues["IS_DELETED"].ToString();
            await AddNewProjectTypeDetails(tempNewTypeName, tempNewStatus);
            gridProjectType.DataBind();
            e.Cancel = true;
            gridProjectType.CancelEdit();
        }

        public async Task AddNewProjectTypeDetails(string typeName, string status)
        {
            using (System.Data.IDbConnection connection = GetConnectionPMSStatic())
                await connection.ExecuteAsync("INSERT INTO PROJ_TYPE (TYPE_NAME, IS_DELETED, CREATED_BY, CREATED_BY_FULLNAME) VALUES (:TYPE_NAME, :IS_DELETED, :CREATED_BY, :CREATED_BY_FULLNAME)", new { TYPE_NAME = typeName, IS_DELETED = status, CREATED_BY = Session["USER_ID"].ToString(), CREATED_BY_FULLNAME = Session["FULLNAME"].ToString() });
        }

        protected async void gridProjectType_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            var tempId = e.Keys[0].ToString();
            var tempNewTypeName = e.NewValues["TYPE_NAME"].ToString();
            var tempNewStatus = e.NewValues["IS_DELETED"].ToString();
            await UpdateProjectTypeDetails(tempId, tempNewTypeName, tempNewStatus);
            gridProjectType.DataBind();
            e.Cancel = true;
            gridProjectType.CancelEdit();
        }

        public async Task UpdateProjectTypeDetails(string ID, string typeName, string status)
        {
            using (System.Data.IDbConnection connection = GetConnectionPMSStatic())
                await connection.ExecuteAsync("UPDATE PROJ_TYPE SET TYPE_NAME = :TYPE_NAME, IS_DELETED = :IS_DELETED, UP_DATE = :UP_DATE, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME  WHERE (ID = :ID)", new { TYPE_NAME = typeName, IS_DELETED = status, UP_DATE = DateTime.Now, UP_BY_USER_ID = Session["USER_ID"].ToString(), UP_BY_FULLNAME = Session["FULLNAME"].ToString(),  ID = ID });
        }
        #endregion

        #region "Project Status"
        protected async void gridProjectStatus_DataBinding(object sender, EventArgs e)
        {
            gridProjectStatus.DataSource = await GetProjectStatusLists();
        }
        public async Task<IEnumerable<csGridProjectStatus>> GetProjectStatusLists()
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridProjectStatus>(sql: @"SELECT * FROM PROJ_STATUS WHERE PROJ_TYPE_ID IS NOT NULL ORDER BY PROJ_TYPE_ID, POSITION ASC");
        }
        protected async void gridProjectStatus_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var tempProjTypeId = e.NewValues["PROJ_TYPE_ID"].ToString();
            var tempNewStatusName = e.NewValues["STATUS"].ToString();
            var tempNewPercentage = e.NewValues["PERCENTAGE"].ToString();
            var tempNewPosition = e.NewValues["POSITION"].ToString();
            var tempNewStatus = e.NewValues["IS_DELETED"].ToString();

            var tempNewId = pq.sinQuery("SELECT MAX(ID) FROM PROJ_STATUS");
            int iID = Convert.ToInt32(tempNewId);
            iID++;

            await AddNewProjectStatusDetails(Convert.ToString(iID), tempProjTypeId, tempNewStatusName, tempNewPercentage, tempNewPosition, tempNewStatus);
            gridProjectStatus.DataBind();
            e.Cancel = true;
            gridProjectStatus.CancelEdit();
        }

        public async Task AddNewProjectStatusDetails(string ID, string projType, string statusName, string percent, string pos, string status)
        {
            using (System.Data.IDbConnection connection = GetConnectionPMSStatic())
                await connection.ExecuteAsync("INSERT INTO PROJ_STATUS (ID, PROJ_TYPE_ID, STATUS, PERCENTAGE, POSITION, IS_DELETED) VALUES (:ID, :PROJ_TYPE_ID, :STATUS, :PERCENTAGE, :POSITION, :IS_DELETED)", 
                    new { ID = ID, PROJ_TYPE_ID = projType, STATUS = statusName, PERCENTAGE = percent, POSITION = pos, IS_DELETED = status });
        }

        protected async void gridProjectStatus_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            var tempId = e.Keys[0].ToString();
            var tempProjTypeId = e.NewValues["PROJ_TYPE_ID"].ToString();
            var tempNewStatusName = e.NewValues["STATUS"].ToString();
            var tempNewPercentage = e.NewValues["PERCENTAGE"].ToString();
            var tempNewPosition = e.NewValues["POSITION"].ToString();
            var tempNewStatus = e.NewValues["IS_DELETED"].ToString();

            await UpdateProjectStatusDetails(tempId, tempProjTypeId, tempNewStatusName, tempNewPercentage, tempNewPosition, tempNewStatus);
            gridProjectStatus.DataBind();
            e.Cancel = true;
            gridProjectStatus.CancelEdit();
        }

        public async Task UpdateProjectStatusDetails(string ID, string projType, string statusName, string percent, string pos, string status)
        {
            using (System.Data.IDbConnection connection = GetConnectionPMSStatic())
                await connection.ExecuteAsync("UPDATE PROJ_STATUS SET PROJ_TYPE_ID = :PROJ_TYPE_ID, STATUS = :STATUS, PERCENTAGE = :PERCENTAGE, POSITION = :POSITION, IS_DELETED = :IS_DELETED  WHERE (ID = :ID)", 
                    new { PROJ_TYPE_ID = projType, STATUS = statusName, PERCENTAGE = percent, POSITION = pos, IS_DELETED = status, ID = ID });
        }
        #endregion


        protected async void gridProjectTypeSteps_DataBinding(object sender, EventArgs e)
        {
            gridProjectTypeSteps.DataSource = await GetProjectTypeStepsLists();
        }
        public async Task<IEnumerable<csGridProjectTypeSteps>> GetProjectTypeStepsLists()
        {
            using (IDbConnection connection = GetConnectionPMSStatic())
                return await connection.QueryAsync<csGridProjectTypeSteps>(sql: @"SELECT * FROM PROJ_TYPE_STEPS ORDER BY CREATED ASC");
        }

        protected async void gridProjectTypeSteps_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var tempProjTypeId = e.NewValues["PROJ_TYPE_ID"].ToString();
            var tempStepName = e.NewValues["STEP_NAME"].ToString();
            var tempPosition = e.NewValues["POSITION"].ToString();
            var tempStatus = e.NewValues["IS_DELETED"].ToString();
            await AddNewProjectTypeStepDetails(tempProjTypeId, tempStepName, tempPosition, tempStatus);
            gridProjectTypeSteps.DataBind();
            e.Cancel = true;
            gridProjectTypeSteps.CancelEdit();
        }

        public async Task AddNewProjectTypeStepDetails(string tempProjTypeId, string tempStepName, string tempPosition, string tempStatus)
        {
            using (System.Data.IDbConnection connection = GetConnectionPMSStatic())
                await connection.ExecuteAsync("INSERT INTO PROJ_TYPE_STEPS (PROJ_TYPE_ID, STEP_NAME, POSITION, IS_DELETED, CREATED_BY) VALUES (:PROJ_TYPE_ID, :STEP_NAME, :POSITION, :IS_DELETED, :CREATED_BY)", new { PROJ_TYPE_ID = tempProjTypeId , STEP_NAME = tempStepName, POSITION = tempPosition, IS_DELETED = tempStatus, CREATED_BY = Session["USER_ID"].ToString() });
        }

        protected async void gridProjectTypeSteps_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            var tempId = e.Keys[0].ToString();
            var tempProjTypeId = e.NewValues["PROJ_TYPE_ID"].ToString();
            var tempStepName = e.NewValues["STEP_NAME"].ToString();
            var tempPosition = e.NewValues["POSITION"].ToString();
            var tempStatus = e.NewValues["IS_DELETED"].ToString();
            await UpdateProjectTypeDetails(tempId, tempProjTypeId, tempStepName, tempPosition, tempStatus);
            gridProjectTypeSteps.DataBind();
            e.Cancel = true;
            gridProjectTypeSteps.CancelEdit();
        }

        public async Task UpdateProjectTypeDetails(string ID, string tempProjTypeId, string tempStepName, string tempPosition, string tempStatus)
        {
            using (System.Data.IDbConnection connection = GetConnectionPMSStatic())
                await connection.ExecuteAsync("UPDATE PROJ_TYPE_STEPS SET PROJ_TYPE_ID = :PROJ_TYPE_ID, STEP_NAME = :STEP_NAME, POSITION = :POSITION, IS_DELETED = :IS_DELETED, UP_DATE = :UP_DATE, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME  WHERE (ID = :ID)", new { PROJ_TYPE_ID = tempProjTypeId , STEP_NAME = tempStepName, POSITION = tempPosition, IS_DELETED = tempStatus, UP_DATE = DateTime.Now, UP_BY_USER_ID = Session["USER_ID"].ToString(), UP_BY_FULLNAME = Session["FULLNAME"].ToString(), ID = ID });
        }
    }
}
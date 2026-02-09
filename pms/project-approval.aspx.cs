using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using BIIS_PORTAL.ecc.Helper;
using BIIS_PORTAL.ecc_approval.Helper;
using System.Data;
using System.Globalization;
using DevExpress.XtraPrinting;
using Dapper;
using System.IO;
using System.Collections;
using DevExpress.Web;
using System.Net;
using Newtonsoft.Json.Linq;
using System.Drawing;
using Newtonsoft.Json;
using DevExpress.XtraGrid;
using System.Windows.Forms;
using System.Net.NetworkInformation;
using BIIS_PORTAL.pms.cls;
using static BIIS_PORTAL.pms.cls.ProjConnection;
using static BIIS_PORTAL.pms.cls.ProjModel;
using static BIIS_PORTAL.pms.cls.ProjQuery;

namespace BIIS_PORTAL.pms
{
    public partial class project_approval : System.Web.UI.Page
    {
        ProjConnection pc = new ProjConnection();
        ProjModel pm = new ProjModel();
        ProjQuery pq = new ProjQuery();

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST V2
            //Session["USER_LOC_CODE"] = "101";
            //Session["USER_LOC_NAME"] = "TEST LOCATION";
            //Session["USER_ID"] = "D82FFC18E75B456E9B4C33B3766D3B3F";
            //Session["USERNAME"] = "TESTLR";
            //Session["FULLNAME"] = "LAYDIA, RALPH LAUREN E.";
            //END TEST

            lblUser_Name.Text = "Hi, " + Session["USERNAME"].ToString() + "!";
            MainGrid.DataBind();
        }

        #region "Get Details"
        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await pq.GetMainGridLists_Approval("");
        }

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (retrieveProjectDetails() == true)
            {
                lblSelProjName.Text = hidProjName.Value;
                lblProjectStatus.Text = hidProjStatus.Value;
                gridAttachmentsEdit.DataBind();
                cbGetDetailsAction.Value = "200"; //OK

                //GET TASKS
                gridTasks.DataBind();
            }
            else
            {
                cbGetDetailsAction.Value = "400"; //ERROR
            }
        }

        private Boolean retrieveProjectDetails()
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = "SELECT * FROM PROJECTS a INNER JOIN PROJ_TYPE b ON b.ID = a.PROJECT_TYPE_ID WHERE a.ID = :ID";
                    cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = hidProjID.Value;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {
                                //editProjName.Text = dr["PROJECT_NAME"].ToString();
                                lblProjtype.Text = dr["TYPE_NAME"].ToString();
                                lblStakeholders.Text = dr["STAKEHOLDERS"].ToString();

                                lblPriority.Text= dr["PRIORITY"].ToString();
                                lblScope.Text = dr["SCOPE"].ToString();

                                lblProjDesc.Text = dr["PROJECT_DESC"].ToString();

                                //Session["oldProjectName"] = dr["PROJECT_NAME"].ToString();
                                //Session["oldProjectDesc"] = dr["PROJECT_DESC"].ToString();
                                //Session["oldStakeHolders"] = dr["STAKEHOLDERS"].ToString();
                                //Session["oldProjectType"] = strProjType;
                                //Session["oldPriority"] = strPriority;
                                //Session["oldScope"] = strScope;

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
        #endregion

        #region "tasks"
        protected void cbpActions_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "ApproveProject" || tempParam == "RejectProject")
            {
                int tmpStatus;
                string tmpCBValue;
                if (tempParam == "ApproveProject") tmpStatus = 1; else tmpStatus = 2;

                if (saveApproveRejectProject(hidProjID.Value, tmpStatus) == true){

                    if (tempParam == "ApproveProject")
                    {
                        gridTasks.DataBind();/////
                        ActionVal.Value = "project_action_success_a";
                        lblMsg1.Text = "PROJECT ACTION APPROVED";
                        //hidProjStatus.Value = "Approved";
                        hidProjStatus.Value = "In Progress";
                    }
                    else
                    {
                        ActionVal.Value = "project_action_success_r";
                        lblMsg1.Text = "PROJECT ACTION REJECTED";
                        hidProjStatus.Value = "Rejected";
                    }
                }
                else
                {
                    ActionVal.Value = "project_action_error";
                    lblMsg1.Text = "PROJECT ACTION ERROR";
                }
            }
            else if (tempParam == "LoadTasks")
            {
                ActionVal.Value = "project_task_loaded";
                //LoadTasks();
                gridTasks.DataBind();
                //gridActivities.DataBind();
            }
            else if (tempParam == "RemoveAttachment")
            {
                RemoveAttachment();
            }
        }

        private Boolean saveApproveRejectProject(string ProjectId, int tmpProjectStatus)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            //UPDATE PROJECT
                            String query1 = "UPDATE PROJECTS SET ACTION_DATE = :ACTION_DATE, STATUS = :STATUS, UP_DATE = :UP_DATE, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME  WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("ACTION_DATE", DateTime.Now);
                            cmd.Parameters.Add("STATUS", tmpProjectStatus);
                            cmd.Parameters.Add("UP_DATE", DateTime.Now);
                            cmd.Parameters.Add("UP_BY_USER_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("UP_BY_FULLNAME", Session["FULLNAME"].ToString());
                            cmd.Parameters.Add("ID", ProjectId);
                            cmd.ExecuteNonQuery();


                            //SAVE ACTION LOGS
                            var tmpActTaken = "";
                            if (tmpProjectStatus == 1) tmpActTaken = "PROJECT APPROVED"; else if (tmpProjectStatus == 2) tmpActTaken = "PROJECT REJECTED"; 
                            string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryPA;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("ACT_TAKEN", tmpActTaken);
                            cmd.Parameters.Add("REMARKS", txtPopupRemarks.Text);
                            cmd.Parameters.Add("CHANGES", "");
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tempBool = true;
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
 
        private Boolean SaveTasks(string ProjectId, string taskType, string projTypeId)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string tmpTaskID = System.Guid.NewGuid().ToString().ToUpper();
                            //ADD NEW TASK
                            String query1 = "INSERT INTO PROJ_TASKS (ID, TASK_TYPE, PROJ_ID, PROJ_TYPE_ID, TASK_NAME, PROJ_TYPE_STEP_ID, DATE_FROM, DATE_TO, DEPENDENT_ON, CREATED_BY) VALUES (:ID, :TASK_TYPE, :PROJ_ID, :PROJ_TYPE_ID, :TASK_NAME, :PROJ_TYPE_STEP_ID, :DATE_FROM, :DATE_TO, :DEPENDENT_ON, :CREATED_BY)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("ID", tmpTaskID);
                            cmd.Parameters.Add("TASK_TYPE", taskType);
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("PROJ_TYPE_ID", projTypeId);
                            cmd.Parameters.Add("TASK_NAME", taskName.Text);
                            cmd.Parameters.Add("PROJ_TYPE_STEP_ID", taskProjTypeStep.Value);
                            //cmd.Parameters.Add("TASK_STATUS_ID", taskTaskStatus.Text);
                            cmd.Parameters.Add("DATE_FROM", Convert.ToDateTime(taskStartDate.Text));
                            cmd.Parameters.Add("DATE_TO", Convert.ToDateTime(taskEndDate.Text));
                            cmd.Parameters.Add("DEPENDENT_ON", taskDependentOn.Value);
                            cmd.Parameters.Add("CREATED_BY", Session["USER_ID"].ToString());
                            cmd.ExecuteNonQuery();


                            //for names only - sample
                            //foreach (string tkn in tokenTaskOwner.Tokens)
                            //{
                            //    string tmpVal = tkn;
                            //    string tmpVal1 = tokenTaskOwner.Value.ToString();
                            //}
                            //string tempTerst = tokenTaskOwner.Tokens[1].ToString();

                            string str = tokenTaskOwner.Value.ToString();
                            if (string.IsNullOrEmpty(str) == false)
                            {
                                string[] tokenValues = str.Split(',');
                                int tknValCnt = 0;
                                foreach (string tknVal in tokenValues)
                                {
                                    string tmpOwnerUserID = tknVal;
                                    string tmpOwnerFullname = tokenTaskOwner.Tokens[tknValCnt].ToString();

                                    //ADD OWNER(S)
                                    String queryOwner = "INSERT INTO PROJ_TASK_OWNERS (PROJ_ID, TASK_ID, USER_ID, FULLNAME, CREATED_BY) VALUES (:PROJ_ID, :TASK_ID, :USER_ID, :FULLNAME, :CREATED_BY)";
                                    cmd.Parameters.Clear();
                                    cmd.CommandText = queryOwner;
                                    cmd.Parameters.Add("PROJ_ID", ProjectId);
                                    cmd.Parameters.Add("TASK_ID", tmpTaskID);
                                    cmd.Parameters.Add("USER_ID", tmpOwnerUserID);
                                    cmd.Parameters.Add("FULLNAME", tmpOwnerFullname);
                                    cmd.Parameters.Add("CREATED_BY", Session["USER_ID"].ToString());
                                    cmd.ExecuteNonQuery();

                                    tknValCnt += 1;
                                }
                            }
                            

                            //SAVE ACTION LOGS
                            var tmpActTaken = "";
                            if (taskType == "0") tmpActTaken = "ADDED NEW TASK"; else if (taskType == "1") tmpActTaken = "ADDED SUB TASK";
                            string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryPA;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("ACT_TAKEN", tmpActTaken);
                            cmd.Parameters.Add("REMARKS", taskName.Text);
                            cmd.Parameters.Add("CHANGES", "");
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tempBool = true;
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

        protected void cbpTaskAction_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "LoadTaskComboBox")
            {
                //clear form
                clearTaskForm();
                //FOR TASK POPUP
                ds_taskProjTypeStep.SelectParameters["PROJ_TYPE_ID"].DefaultValue = hidProjTypeId.Value;
                ds_taskDependentOn.SelectParameters["PROJ_ID"].DefaultValue = hidProjID.Value;
                TaskActionVal.Value = "project_task_form_loaded";
            }
            else if (tempParam == "SaveTasks")
            {
                if (SaveTasks(hidProjID.Value, "0", hidProjTypeId.Value) == true)
                {
                    TaskActionVal.Value = "project_task_success";
                }
                else
                {
                    TaskActionVal.Value = "project_task_error";
                }
            }
            else if (tempParam == "RemoveTask")
            {
                if (RemoveTask(hidProjID.Value, hidSelectedTaskId.Value) == true)
                {
                    TaskActionVal.Value = "project_task_remove_success";
                }
                else
                {
                    TaskActionVal.Value = "project_task_remove_error";
                }

            }
        }

        void clearTaskForm()
        {
            taskProjTypeStep.SelectedIndex = -1;
            taskName.Text = "";
            //taskTaskStatus.SelectedIndex = -1;
            taskStartDate.Text = "";
            taskEndDate.Text = "";
            taskDependentOn.SelectedIndex = -1;
            tokenTaskOwner.Tokens.Clear();

            taskProjTypeStep.Text = "";
            taskDependentOn.Text = "";
        }

        protected void gridTasks_DataBinding(object sender, EventArgs e)
        {
            dtTasksByStep.SelectParameters["PROJ_ID"].DefaultValue = hidProjID.Value;
        }

        protected void gridTasksDetails_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var tempStepId = (sender as ASPxGridView).GetMasterRowKeyValue();
            dtTasksDetails.SelectParameters["PROJ_ID"].DefaultValue = hidProjID.Value;
            dtTasksDetails.SelectParameters["PROJ_TYPE_STEP_ID"].DefaultValue = tempStepId.ToString();

            ds_taskProjTypeStep.SelectParameters["PROJ_TYPE_ID"].DefaultValue = hidProjTypeId.Value;
            ds_taskDependentOn.SelectParameters["PROJ_ID"].DefaultValue = hidProjID.Value;
        }

        protected void gridTasksDetails_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            var TEMP = e.DataColumn.FieldName.ToString();
            if (e.DataColumn.FieldName == "TASK_NAME")
            {
                //check user_id per task
                var tempRowTaskId = e.GetValue("ID").ToString();
                var tempOwnerDet = pq.sinQuery("SELECT ID FROM PROJ_TASK_OWNERS WHERE TASK_ID ='" + tempRowTaskId + "' AND USER_ID = '" + Session["USER_ID"].ToString() +"'");

                if (String.IsNullOrEmpty(tempOwnerDet) == false)
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#DCDCDC");
                }

            }
            else if (e.DataColumn.FieldName == "STATUS")
            {
                if (e.GetValue("TASK_STATUS_ID").ToString() == "1")//NEW
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#8178b0");
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                }
                else if (e.GetValue("TASK_STATUS_ID").ToString() == "2")//OPEN
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#0275d8");
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                }
                else if (e.GetValue("TASK_STATUS_ID").ToString() == "3")//IN PROGRRESS
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#f0ad4e");
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                }
                else if (e.GetValue("TASK_STATUS_ID").ToString() == "4") //COMPLETED
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#5cb85c");
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                }
                else if (e.GetValue("TASK_STATUS_ID").ToString() == "5") //ON HOLD
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#292b2c");
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                }
                else if (e.GetValue("TASK_STATUS_ID").ToString() == "6") //REMOVED
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#d9534f");
                    e.Cell.ForeColor = System.Drawing.ColorTranslator.FromHtml("#ffffff");
                }
            }
            
        }

        #endregion

        #region "task owners"
        protected async void gridTaskOwners_DataBinding(object sender, EventArgs e)
        {
            gridTaskOwners.DataSource = await pq.GetTaskOwners(hidProjID.Value, hidSelectedTaskId.Value);
        }

        protected void cbpTaskOwner_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "LoadTaskOwners")
            {
                TaskOwnerActionVal.Value = "task_owner_load_success";
                gridTaskOwners.DataBind();
            }
            else if (tempParam == "RemoveTaskOwner")
            {
                if (RemoveTaskOwner(hidProjID.Value, hidSelectedTaskId.Value, hidSelectedTaskOwnerId.Value, hidSelectedTaskOwnerName.Value) == true)
                {
                    TaskOwnerActionVal.Value = "task_owner_remove_success";
                    gridTaskOwners.DataBind();
                }
                else TaskOwnerActionVal.Value = "task_owner_remove_error";
            }
            else if (tempParam == "SaveNewTaskOwners")
            {
                if (tokenAddTaskOwner.Tokens.Count > 0)
                {
                    if (SaveNewTaskOwners(hidProjID.Value, hidSelectedTaskId.Value) == true)
                    {
                        TaskOwnerActionVal.Value = "task_owner_add_success";
                        gridTaskOwners.DataBind();
                    }
                    else
                    {
                        TaskOwnerActionVal.Value = "task_owner_add_error";
                    }
                }
                else
                {
                    TaskOwnerActionVal.Value = "task_owner_add_req";
                }

                
            }
        }

        private Boolean RemoveTaskOwner(string projId, string taskId, string taskOwnerId, string taskOwnerName)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            //UPDATE TASK OWNER STATUS
                            String query1 = "UPDATE PROJ_TASK_OWNERS SET IS_DELETED='1' WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("ID", taskOwnerId);
                            cmd.ExecuteNonQuery();

                            //SAVE ACTION LOGS
                            string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, CHANGES_OTHER_INFO, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :CHANGES_OTHER_INFO, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryPA;
                            cmd.Parameters.Add("PROJ_ID", projId);
                            cmd.Parameters.Add("ACT_TAKEN", "REMOVE TASK OWNER");
                            cmd.Parameters.Add("REMARKS", "");
                            cmd.Parameters.Add("CHANGES", taskOwnerName);
                            cmd.Parameters.Add("CHANGES_OTHER_INFO", taskId);
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tempBool = true;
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

        private Boolean SaveNewTaskOwners(string ProjectId, string taskId)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string str = tokenAddTaskOwner.Value.ToString();
                            if (string.IsNullOrEmpty(str) == false)
                            {
                                string[] tokenValues = str.Split(',');
                                int tknValCnt = 0;
                                foreach (string tknVal in tokenValues)
                                {
                                    string tmpOwnerUserID = tknVal;
                                    string tmpOwnerFullname = tokenAddTaskOwner.Tokens[tknValCnt].ToString();

                                    string tempCheckPTO_Record = pq.sinQuery("SELECT ID FROM PROJ_TASK_OWNERS pto WHERE pto.PROJ_ID='" + ProjectId + "' AND pto.TASK_ID='" + taskId  + "' AND pto.USER_ID='" + tmpOwnerUserID + "'");
                                    if (string.IsNullOrEmpty(tempCheckPTO_Record) == true)
                                    {
                                        //ADD OWNER(S)
                                        String queryOwner = "INSERT INTO PROJ_TASK_OWNERS (PROJ_ID, TASK_ID, USER_ID, FULLNAME, CREATED_BY) VALUES (:PROJ_ID, :TASK_ID, :USER_ID, :FULLNAME, :CREATED_BY)";
                                        cmd.Parameters.Clear();
                                        cmd.CommandText = queryOwner;
                                        cmd.Parameters.Add("PROJ_ID", ProjectId);
                                        cmd.Parameters.Add("TASK_ID", taskId);
                                        cmd.Parameters.Add("USER_ID", tmpOwnerUserID);
                                        cmd.Parameters.Add("FULLNAME", tmpOwnerFullname);
                                        cmd.Parameters.Add("CREATED_BY", Session["USER_ID"].ToString());
                                        cmd.ExecuteNonQuery();
                                    }
                                    else
                                    {
                                        String query1 = "UPDATE PROJ_TASK_OWNERS SET IS_DELETED='0' WHERE ID = :ID";
                                        cmd.Parameters.Clear();
                                        cmd.CommandText = query1;
                                        cmd.Parameters.Add("ID", tempCheckPTO_Record);
                                        cmd.ExecuteNonQuery();
                                    }

                                    tknValCnt += 1;
                                }
                            }

                            //SAVE ACTION LOGS
                            string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryPA;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("ACT_TAKEN", "ADDED TASK OWNER");
                            cmd.Parameters.Add("REMARKS", "");
                            cmd.Parameters.Add("CHANGES", "Added Task Owner(s): " + tokenAddTaskOwner.Tokens.Count().ToString());
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tempBool = true;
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

        private Boolean RemoveTask(string ProjectId, string taskId)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            //UPDATE TASK STATUS
                            String query1 = "UPDATE PROJ_TASKS SET TASK_STATUS_ID = '6', IS_DELETED='0' WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("ID", taskId);
                            cmd.ExecuteNonQuery();

                            var taskName = pq.sinQuery("SELECT TASK_NAME FROM PROJ_TASKS WHERE ID ='" + taskId + "'");
                            //SAVE ACTION LOGS
                            string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, CHANGES_OTHER_INFO, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :CHANGES_OTHER_INFO, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryPA;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("ACT_TAKEN", "REMOVE TASK");
                            cmd.Parameters.Add("REMARKS", txtPopupRemarks.Text);
                            cmd.Parameters.Add("CHANGES", taskName);
                            cmd.Parameters.Add("CHANGES_OTHER_INFO", taskId);
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tempBool = true;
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

        #endregion

        #region "task notes"
        protected async void gridTaskNotes_DataBinding(object sender, EventArgs e)
        {
            gridTaskNotes.DataSource = await pq.GetTaskNotes(hidProjID.Value, hidSelectedTaskId.Value);
        }

        protected void cbpTaskNotes_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "LoadTaskNotes")
            {
                TaskNoteActionVal.Value = "task_note_load_success";
                gridTaskNotes.DataBind();
            }
            else if (tempParam == "SaveNewTaskNotes")
            {
                if (string.IsNullOrEmpty(txtTaskNote.Text) == false)
                {
                    if (SaveNewTaskNotes(hidProjID.Value, hidSelectedTaskId.Value) == true)
                    {
                        TaskNoteActionVal.Value = "task_note_add_success";
                        gridTaskNotes.DataBind();
                    }
                    else
                    {
                        TaskNoteActionVal.Value = "task_note_add_error";
                    }
                }
                else
                {
                    TaskNoteActionVal.Value = "task_note_add_req";
                    txtTaskNote.Focus();
                }

                
            }
        }

        private Boolean SaveNewTaskNotes(string ProjectId, string taskId)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var taskName = pq.sinQuery("SELECT TASK_NAME FROM PROJ_TASKS WHERE ID ='" + taskId + "'");
                            //SAVE NOTE
                            String queryNotes = "INSERT INTO PROJ_TASK_NOTES (PROJ_ID, TASK_ID, NOTES, CREATED_BY, CREATED_BY_FULLNAME) VALUES (:PROJ_ID, :TASK_ID, :NOTES, :CREATED_BY, :CREATED_BY_FULLNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryNotes;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("TASK_ID", taskId);
                            cmd.Parameters.Add("NOTES", txtTaskNote.Text);
                            cmd.Parameters.Add("CREATED_BY", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("CREATED_BY_FULLNAME", Session["FULLNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            //SAVE ACTION LOGS
                            string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryPA;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("ACT_TAKEN", "ADD TASK NOTES");
                            cmd.Parameters.Add("REMARKS", txtTaskNote.Text);
                            cmd.Parameters.Add("CHANGES", taskName);
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tempBool = true;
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
        #endregion

        #region "Activities"
        protected async void gridActivities_DataBinding(object sender, EventArgs e)
        {
            gridActivities.DataSource = await pq.GetActivities(hidProjID.Value);
        }

        protected void cbpActivities_Callback(object sender, CallbackEventArgsBase e)
        {
            gridActivities.DataBind();
        }
        
        #endregion

        #region "Update Task Details"

        protected void cbpEditTaskAction_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "LoadTaskDetails")
            {
                retrieveTaskDetails(hidSelectedTaskId.Value);
                EditTaskActionVal.Value = "edittaskdetails_load";
            }
            else if (tempParam == "UpdateTasks")
            {
                if (UpdateTasks(hidProjID.Value, hidSelectedTaskId.Value) == true)
                {
                    EditTaskActionVal.Value = "update_task_success";
                }
                else EditTaskActionVal.Value = "update_task_error";
            }
        }

        private Boolean retrieveTaskDetails(string taskId)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = "SELECT * FROM PROJ_TASKS WHERE ID = :ID";
                    cmd.Parameters.Add("ID", OracleDbType.Varchar2).Value = taskId;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {
                                var dtStart1 = dr["DATE_FROM"].ToString();
                                var dtTo1 = dr["DATE_TO"].ToString();

                                EditTaskName.Text = dr["TASK_NAME"].ToString();
                                EditTaskStartDate.Text = String.Format("{0:d}", Convert.ToDateTime(dtStart1));
                                EditTaskEndDate.Text = String.Format("{0:d}", Convert.ToDateTime(dtTo1));

                                var tmpValStepId = dr["PROJ_TYPE_STEP_ID"].ToString();
                                int indexPTS = EditTaskProjTypeStep.Items.IndexOfValue(tmpValStepId);
                                EditTaskProjTypeStep.SelectedIndex = indexPTS;

                                var tmpValStatusId = dr["TASK_STATUS_ID"].ToString();
                                int indexTS = EditTaskStatus.Items.IndexOfValue(tmpValStatusId);
                                EditTaskStatus.SelectedIndex = indexTS;

                                var tmpValDepOnId = dr["DEPENDENT_ON"].ToString();
                                int indexDO = EditTaskDependentOn.Items.IndexOfValue(tmpValDepOnId);
                                EditTaskDependentOn.SelectedIndex = indexDO;

                                //Session["oldProjectName"] = dr["PROJECT_NAME"].ToString();
                                //Session["oldProjectDesc"] = dr["PROJECT_DESC"].ToString();
                                //Session["oldStakeHolders"] = dr["STAKEHOLDERS"].ToString();
                                //Session["oldProjectType"] = strProjType;
                                //Session["oldPriority"] = strPriority;
                                //Session["oldScope"] = strScope;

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

        private Boolean UpdateTasks(string ProjectId, string TaskId)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var taskName = pq.sinQuery("SELECT TASK_NAME FROM PROJ_TASKS WHERE ID ='" + TaskId + "'");
                            var Old_TaskStatusID = pq.sinQuery("SELECT TASK_STATUS_ID FROM PROJ_TASKS WHERE ID = '" + TaskId + "'");
                            var Old_TaskStatusName = pq.sinQuery("SELECT STATUS FROM TASK_STATUS WHERE ID = '" + Old_TaskStatusID + "'");
                            var New_TaskStatusID = EditTaskStatus.Value.ToString();

                            if (Old_TaskStatusID != New_TaskStatusID)
                            {
                                var temp1 = taskName + " [From :" + Old_TaskStatusName + ", To : " + EditTaskStatus.Text + "]";
                                //SAVE TASK STATUS CHANGE
                                string query2 = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, CHANGES_OTHER_INFO, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :CHANGES_OTHER_INFO, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query2;
                                cmd.Parameters.Add("PROJ_ID", ProjectId);
                                cmd.Parameters.Add("ACT_TAKEN", "UPDATE TASK STATUS");
                                cmd.Parameters.Add("REMARKS", "");
                                cmd.Parameters.Add("CHANGES", temp1);
                                cmd.Parameters.Add("CHANGES_OTHER_INFO", TaskId);
                                cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                                cmd.ExecuteNonQuery();
                            }
                            else
                            {
                                //SAVE ACTION LOGS
                                string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, CHANGES_OTHER_INFO, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :CHANGES_OTHER_INFO, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryPA;
                                cmd.Parameters.Add("PROJ_ID", ProjectId);
                                cmd.Parameters.Add("ACT_TAKEN", "UPDATE TASK");
                                cmd.Parameters.Add("REMARKS", "");
                                cmd.Parameters.Add("CHANGES", taskName);
                                cmd.Parameters.Add("CHANGES_OTHER_INFO", TaskId);
                                cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                                cmd.ExecuteNonQuery();
                            }


                            //UPDATE TASK DETAILS
                            String query1 = "UPDATE PROJ_TASKS SET TASK_NAME = :TASK_NAME, PROJ_TYPE_STEP_ID = :PROJ_TYPE_STEP_ID, TASK_STATUS_ID = :TASK_STATUS_ID, DATE_FROM = :DATE_FROM, DATE_TO = :DATE_TO, DEPENDENT_ON = :DEPENDENT_ON WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("TASK_NAME", EditTaskName.Text);
                            cmd.Parameters.Add("PROJ_TYPE_STEP_ID", EditTaskProjTypeStep.Value);
                            cmd.Parameters.Add("TASK_STATUS_ID", EditTaskStatus.Value);
                            cmd.Parameters.Add("DATE_FROM", Convert.ToDateTime(EditTaskStartDate.Text));
                            cmd.Parameters.Add("DATE_TO", Convert.ToDateTime(EditTaskEndDate.Text));
                            cmd.Parameters.Add("DEPENDENT_ON", EditTaskDependentOn.Value);
                            cmd.Parameters.Add("ID", TaskId);
                            cmd.ExecuteNonQuery();

                            


                            


                            transaction.Commit();
                            tempBool = true;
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
        #endregion

        #region "Attachments"
        protected async void gridAttachmentsEdit_DataBinding(object sender, EventArgs e)
        {
            gridAttachmentsEdit.DataSource = await pq.GetAttachments(hidProjID.Value);
        }

        protected void addAttachments_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;

            string origFilename = e.UploadedFile.FileName;
            string tempFilename = origFilename.Replace(',', ' ');
            string nameBytes = ("ADD_ATTACHMENT_BYTES" + tempFilename);
            string nameName = ("ADD_ATTACHMENT_NAME" + tempFilename);
            string nameType = ("ADD_ATTACHMENT_TYPE" + tempFilename);

            Session[nameBytes] = e.UploadedFile.FileBytes;
            Session[nameName] = tempFilename;
            Session[nameType] = Path.GetExtension(origFilename);
            e.CallbackData = tempFilename;
        }

        protected void cbpAddAttachments_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "SaveAttachments")
            {
                int TokenCnt = tokenUploadedFiles.Tokens.Count();

                if (TokenCnt > 0)
                {
                    if (saveAttachments(hidProjID.Value) == true)
                    {
                        AddAttachActionVal.Value = "add_attach_success";
                    }
                    else
                    {
                        AddAttachActionVal.Value = "add_attach_error";
                    }
                }
                else
                {
                    AddAttachActionVal.Value = "add_attach_req";
                }
            }
        }

        private Boolean saveAttachments(string projectID)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            //save attachements
                            foreach (string fileName in tokenUploadedFiles.Tokens)
                            {
                                string origFilename = fileName;
                                string tempFilename = origFilename.Replace(',', ' ');

                                string nameBytes = ("ADD_ATTACHMENT_BYTES" + tempFilename);
                                string nameName = ("ADD_ATTACHMENT_NAME" + tempFilename);
                                string nameType = ("ADD_ATTACHMENT_TYPE" + tempFilename);

                                string query2 = "INSERT INTO PROJ_ATTACH(PROJECT_ID, ATTACHMENT, ATTACHMENT_NAME, ATTACHMENT_TYPE, CREATED_BY_ID, CREATED_BY_FULLNAME) VALUES (:PROJECT_ID, :ATTACHMENT, :ATTACHMENT_NAME, :ATTACHMENT_TYPE, :CREATED_BY_ID, :CREATED_BY_FULLNAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query2;
                                cmd.Parameters.Add("PROJECT_ID", projectID);
                                cmd.Parameters.Add("ATTACHMENT", OracleDbType.Blob).Value = Session[nameBytes];
                                cmd.Parameters.Add("ATTACHMENT_NAME", OracleDbType.NVarchar2).Value = Session[nameName];
                                cmd.Parameters.Add("ATTACHMENT_TYPE", OracleDbType.NVarchar2).Value = Session[nameType];
                                cmd.Parameters.Add("CREATED_BY_ID", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("CREATED_BY_FULLNAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();
                            }

                            //save logs
                            string tmpChanges = "Count:" + tokenUploadedFiles.Tokens.Count();
                            string query3 = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, CHANGES, ACTION_BY_ID, ACTION_BY_USERNAME, ACTION_DATE) VALUES (:PROJ_ID, :ACT_TAKEN, :CHANGES, :ACTION_BY_ID, :ACTION_BY_USERNAME, :ACTION_DATE)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query3;
                            cmd.Parameters.Add("PROJ_ID", projectID);
                            cmd.Parameters.Add("ACT_TAKEN", "ADDED NEW ATTACHMENT(S)");
                            cmd.Parameters.Add("CHANGES", tmpChanges);
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.Parameters.Add("ACTION_DATE", DateTime.Now);
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tempBool = true;
                        }
                        catch
                        {
                            tempBool = false;
                        }

                    }
                }
                conn.Close();
                return tempBool;
            }


        }

        private void RemoveAttachment()
        {
            if (String.IsNullOrEmpty(txtPopupRemarks.Text) == false)
            {
                if (RemovingAttachment(hidProjID.Value) == true)
                {
                    lblMsg1.Text = "ATTACHMENT SUCCESSFULLY REMOVED";
                    ActionVal.Value = "attach_update_success";
                }
                else
                {
                    lblMsg1.Text = "ERROR ON REMOVE ATTACHMENT";
                    ActionVal.Value = "attach_update_error";
                }
            }
            else
            {
                lblMsg1.Text = "REMARKS FIELD REQUIRED";
                ActionVal.Value = "attach_update_required";
            }

        }

        private Boolean RemovingAttachment(string ProjectId)
        {
            try
            {
                using (var conn = pc.GetConnectionPMS())
                {
                    conn.Open();
                    using (var transaction = conn.BeginTransaction())
                    {
                        using (var cmd = conn.CreateCommand())
                        {
                            //UPDATE ATTACHMENT
                            string query1 = "UPDATE PROJ_ATTACH SET STATUS=0, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("UP_BY_USER_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("UP_BY_FULLNAME", Session["FULLNAME"].ToString());
                            cmd.Parameters.Add("UP_DATE", DateTime.Now);
                            cmd.Parameters.Add("ID", hidSelRemoveAttachId.Value);
                            cmd.ExecuteNonQuery();


                            //SAVE ACTION LOGS
                            string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryPA;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("ACT_TAKEN", "REMOVE ATTACHMENT");
                            cmd.Parameters.Add("REMARKS", txtPopupRemarks.Text);
                            cmd.Parameters.Add("CHANGES", hidSelRemoveAttachFilename.Value);
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            return true;
                        }
                    }
                    conn.Close();
                }
            }
            catch (Exception ex)
            {
                return false;
            }
        }

        protected void cbpAttachments_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "LoadAttachments")
            {
                gridAttachmentsEdit.DataBind();
            }
        }
        #endregion

        protected void cbpProjStatusUpdate_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "LoadComboBox")
            {
                txtUPS_Remarks.Text = "";
                ds_ProjectStatus.SelectParameters["IS_DELETED"].DefaultValue = "0";
                UpdateProjStatusActionVal.Value = "cmbStatus_loaded";
            }
            else if(tempParam == "UpdateProjectStatus"){

                if (String.IsNullOrEmpty(cmbUPS_Status.Text) == false)
                {
                    if (String.IsNullOrEmpty(txtUPS_Remarks.Text) == false)
                    {
                        bool tempBoolOk =true;
                        if (cmbUPS_Status.Value.ToString() == "4")
                        {
                            //If selected status is Completed, check all task status if completed or removed.
                            var checkProjectTasksStatus = pq.sinQuery("SELECT * FROM PROJ_TASKS WHERE TASK_STATUS_ID NOT IN ('4','6') AND PROJ_ID='" + hidProjID.Value + "'");
                            if (String.IsNullOrEmpty(checkProjectTasksStatus) == false)
                            {
                                tempBoolOk = false;
                            }
                            else tempBoolOk = true;
                        }
                        
                        if (tempBoolOk == true)
                        {
                            if (UpdateProjectStatus(hidProjID.Value) == true)
                            {
                                lblProjectStatus.Text = cmbUPS_Status.Text;

                                UpdateProjStatusActionVal.Value = "update_projstat_success";
                            }
                            else UpdateProjStatusActionVal.Value = "update_projstat_error";
                        }
                        else UpdateProjStatusActionVal.Value = "ups_tasks_notdone";


                    }
                    else UpdateProjStatusActionVal.Value = "ups_inputRemarks";
                }
                else UpdateProjStatusActionVal.Value = "ups_selectPS";
                ds_ProjectStatus.SelectParameters["IS_DELETED"].DefaultValue = "0";

            }
        }

        private Boolean UpdateProjectStatus(string ProjectId)
        {
            bool tempBool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            //var taskName = pq.sinQuery("SELECT TASK_NAME FROM PROJ_TASKS WHERE ID ='" + TaskId + "'");
                            var Old_ProjStatusID = pq.sinQuery("SELECT STATUS FROM PROJECTS WHERE ID = '" + ProjectId + "'");
                            var Old_ProjStatusName = pq.sinQuery("SELECT STATUS FROM PROJ_STATUS WHERE ID = '" + Old_ProjStatusID + "'");
                            //var New_TaskStatusID = cmbUPS_Status.Value.ToString();

                            var temp1 = "From :" + Old_ProjStatusName + ", To : " + cmbUPS_Status.Text;
                            //SAVE PROJECT STATUS CHANGE
                            string query2 = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, CHANGES_OTHER_INFO, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :CHANGES_OTHER_INFO, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query2;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("ACT_TAKEN", "UPDATE PROJECT STATUS");
                            cmd.Parameters.Add("REMARKS", txtUPS_Remarks.Text);
                            cmd.Parameters.Add("CHANGES", temp1);
                            cmd.Parameters.Add("CHANGES_OTHER_INFO", "");
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();


                            //UPDATE TASK DETAILS
                            String query1 = "UPDATE PROJECTS SET STATUS = :STATUS, UP_DATE = :UP_DATE, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("STATUS", cmbUPS_Status.Value.ToString());
                            cmd.Parameters.Add("UP_DATE", DateTime.Now);
                            cmd.Parameters.Add("UP_BY_USER_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("UP_BY_FULLNAME", Session["FULLNAME"].ToString());
                            cmd.Parameters.Add("ID", ProjectId);
                            cmd.ExecuteNonQuery();


                            transaction.Commit();
                            tempBool = true;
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
    }
}
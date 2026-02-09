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
    public partial class task_owner : System.Web.UI.Page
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
            //Session["USERNAME"] = "LR";
            //Session["FULLNAME"] = "LAYDIA, RALPH LAUREN E.";
            //END TEST

            lblUser_Name.Text = "Hi, " + Session["USERNAME"].ToString() + "!";
            MainGrid.DataBind();
        }
        #region "GET DETAILS"
        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await pq.GetMainGridLists_TaskOwner(Session["USER_ID"].ToString());
        }

        protected void cbpGetDetails_Callback(object sender, CallbackEventArgsBase e)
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
            else cbGetDetailsAction.Value = "400"; //ERROR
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
                                lblPriority.Text = dr["PRIORITY"].ToString();
                                lblScope.Text = dr["SCOPE"].ToString();
                                lblProjDesc.Text = dr["PROJECT_DESC"].ToString();
                                tempBool = true;
                            }
                            else tempBool = false;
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

        #region "ATTACHMENTS"
        protected async void gridAttachmentsEdit_DataBinding(object sender, EventArgs e)
        {
            gridAttachmentsEdit.DataSource = await pq.GetAttachments(hidProjID.Value);
        }

        protected void cbpAttachments_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();
            if (tempParam == "LoadAttachments")
            {
                gridAttachmentsEdit.DataBind();
                hidAttachmentsAction.Value = "attach_loaded";
            }
            else if (tempParam == "RemoveAttachment")
            {
                RemoveAttachment();
            }
        }

        private void RemoveAttachment()
        {
            var checkAttachmentBy = pq.sinQuery("SELECT ID FROM PROJ_ATTACH WHERE ID ='" + hidSelRemoveAttachId.Value + "' AND CREATED_BY_ID ='" + Session["USER_ID"].ToString() + "'");
            if (string.IsNullOrEmpty(checkAttachmentBy) == false)
            {
                if (String.IsNullOrEmpty(txtPopupRemarks.Text) == false)
                {
                    if (RemovingAttachment(hidProjID.Value) == true)
                    {
                        gridAttachmentsEdit.DataBind();
                        hidAttachmentsAction.Value = "attach_remove_success";
                    }
                    else hidAttachmentsAction.Value = "attach_remove_error";
                }
                else hidAttachmentsAction.Value = "attach_remove_notes_req";
            }
            else hidAttachmentsAction.Value = "attach_remove_denied";


        }

        private Boolean RemovingAttachment(string ProjectId)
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

        protected void cbpAddAttachments_Callback(object sender, CallbackEventArgsBase e)
        {
            int TokenCnt = tokenUploadedFiles.Tokens.Count();

            if (TokenCnt > 0)
            {
                if (saveAttachments(hidProjID.Value) == true) AddAttachActionVal.Value = "add_attach_success";
                else AddAttachActionVal.Value = "add_attach_error";
            }
            else AddAttachActionVal.Value = "add_attach_req";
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


        #endregion

        #region "TASKS"
        protected void gridTasks_DataBinding(object sender, EventArgs e)
        {
            dtTasksByStep.SelectParameters["PROJ_ID"].DefaultValue = hidProjID.Value;
        }

        protected void gridTasksDetails_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var tempStepId = (sender as ASPxGridView).GetMasterRowKeyValue();
            dtTasksDetails.SelectParameters["PROJ_ID"].DefaultValue = hidProjID.Value;
            dtTasksDetails.SelectParameters["PROJ_TYPE_STEP_ID"].DefaultValue = tempStepId.ToString();

            //ds_taskProjTypeStep.SelectParameters["PROJ_TYPE_ID"].DefaultValue = hidProjTypeId.Value;
            //ds_taskDependentOn.SelectParameters["PROJ_ID"].DefaultValue = hidProjID.Value;
        }
        
        protected void gridTasksDetails_HtmlDataCellPrepared(object sender, ASPxGridViewTableDataCellEventArgs e)
        {
            var TEMP = e.DataColumn.FieldName.ToString();
            if (e.DataColumn.FieldName == "TASK_NAME")
            {
                //check user_id per task
                var tempRowTaskId = e.GetValue("ID").ToString();
                var tempOwnerDet = pq.sinQuery("SELECT ID FROM PROJ_TASK_OWNERS WHERE TASK_ID ='" + tempRowTaskId + "' AND USER_ID = '" + Session["USER_ID"].ToString() + "'");

                if (String.IsNullOrEmpty(tempOwnerDet) == false)
                {
                    e.Cell.BackColor = System.Drawing.ColorTranslator.FromHtml("#DCDCDC");
                }

            }
            else if(e.DataColumn.FieldName == "STATUS")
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

        protected void cbpTaskActions_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "LoadTasks")
            {
                ActionVal.Value = "tasks_load_success";
                gridTasks.DataBind();
            }
        }
        #endregion

        #region "TASK OWNERS"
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
        }

        #endregion

        #region "Task Notes"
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
            else if (tempParam == "LoadTaskStatus")
            {
                var checkTaskOwnerBy = pq.sinQuery("SELECT ID FROM PROJ_TASK_OWNERS WHERE TASK_ID ='" + hidSelectedTaskId.Value + "' AND USER_ID ='" + Session["USER_ID"].ToString() + "'");
                if (string.IsNullOrEmpty(checkTaskOwnerBy) == false)
                {
                    var tmpValStatusId = hidSelectedTaskStatusId.Value;
                    int indexTS = EditTaskStatus.Items.IndexOfValue(tmpValStatusId);
                    EditTaskStatus.SelectedIndex = indexTS;

                    TaskNoteActionVal.Value = "task_status_loaded";
                }
                else TaskNoteActionVal.Value = "task_status_input_denied";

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
                    else TaskNoteActionVal.Value = "task_note_add_error";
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

                            //UPDATE STTAUS
                            String queryStatus = "UPDATE PROJ_TASKS SET TASK_STATUS_ID = :TASK_STATUS_ID WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryStatus;
                            cmd.Parameters.Add("TASK_STATUS_ID", EditTaskStatus.Value);
                            cmd.Parameters.Add("ID", taskId);
                            cmd.ExecuteNonQuery();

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
    }
}
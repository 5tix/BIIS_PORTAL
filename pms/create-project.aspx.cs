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
    public partial class create_project : System.Web.UI.Page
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
            //Session["FULLNAME"] = "TEST LAYDIA";
            //END TEST

            MainGrid.DataBind();
        }

        protected async void MainGrid_DataBinding(object sender, EventArgs e)
        {
            MainGrid.DataSource = await pq.GetMainGridLists();
        }

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (retrieveProjectDetails() == true)
            {
                lblSelProjName.Text = hidProjName.Value;
                lblSelProjStatus.Text = " (" + hidProjStatus.Value + ")";
                gridAttachmentsEdit.DataBind();

                if (hidProjStatus.Value != "For Approval")
                {
                    btnUpdateProject.Visible = false;
                }

                cbGetDetailsAction.Value = "200"; //OK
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
                                editProjName.Text = dr["PROJECT_NAME"].ToString();
                                editProjDesc.Text = dr["PROJECT_DESC"].ToString();
                                editStakeholders.Text = dr["STAKEHOLDERS"].ToString();

                                var strProjType = dr["TYPE_NAME"].ToString();
                                int index1 = editProjType.Items.IndexOfText(strProjType);
                                editProjType.SelectedIndex = index1;

                                var strPriority = dr["PRIORITY"].ToString();
                                int index2 = editPriority.Items.IndexOfText(strPriority);
                                editPriority.SelectedIndex = index2;

                                var strScope = dr["SCOPE"].ToString();
                                int index3 = editScope.Items.IndexOfText(strScope);
                                editScope.SelectedIndex = index3;

                                lblEncodedBy.Text = "Encoded By : " + dr["CREATED_BY_FULLNAME"].ToString(); ;

                                Session["oldProjectName"] = dr["PROJECT_NAME"].ToString();
                                Session["oldProjectDesc"] = dr["PROJECT_DESC"].ToString();
                                Session["oldStakeHolders"] = dr["STAKEHOLDERS"].ToString();
                                Session["oldProjectType"] = strProjType;
                                Session["oldPriority"] = strPriority;
                                Session["oldScope"] = strScope;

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

        protected async void gridAttachmentsEdit_DataBinding(object sender, EventArgs e)
        {
            gridAttachmentsEdit.DataSource = await pq.GetAttachments(hidProjID.Value);
        }

        #region "create project"
        protected void addAttachments1_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;

            //string origFilename = e.UploadedFile.FileName;
            //string nameBytes = ("ADD_ATTACHMENT_BYTES" + origFilename);
            //string nameName = ("ADD_ATTACHMENT_NAME" + origFilename);
            //string nameType = ("ADD_ATTACHMENT_TYPE" + origFilename);

            //Session[nameBytes] = e.UploadedFile.FileBytes;
            //Session[nameName] = origFilename;
            //Session[nameType] = Path.GetExtension(origFilename);
            //e.CallbackData = origFilename;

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

        protected void cbpActionsCreate_Callback(object sender, CallbackEventArgsBase e)
        {
            if (CreateNewProject() == true)
            {
                lblMsg.Text = "PROJECT SUCCESSFULLY SAVED";
                actionCallback.Value = "action_create_project_success";
            }
            else
            {
                lblMsg.Text = "ERROR SAVING PROJECT";
                actionCallback.Value = "action_create_project_error";
            }
        }

        private string generateNewProjectID()
        {
            try
            {
                string yy = DateTime.Now.ToString("yy");

                string random6Digits = pq.RandomString(6);

                return yy + random6Digits + pq.GenerateCheckDigit(string.Concat(yy + random6Digits));
            }
            catch (Exception ex)
            {
                return null;
            }
        }

        private Boolean CreateNewProject()
        {
            bool tempbool;
            using (var conn = pc.GetConnectionPMS())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var tempNewProjectID = generateNewProjectID();

                            string query1 = "INSERT INTO PROJECTS (ID, PROJECT_TYPE_ID, PROJECT_NAME, PROJECT_DESC, STAKEHOLDERS, PRIORITY, SCOPE, CREATED_BY_ID, CREATED_BY_FULLNAME, STATUS, IS_DELETED) VALUES (:ID, :PROJECT_TYPE_ID, :PROJECT_NAME, :PROJECT_DESC, :STAKEHOLDERS, :PRIORITY, :SCOPE, :CREATED_BY_ID, :CREATED_BY_FULLNAME, :STATUS, :IS_DELETED)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("ID", tempNewProjectID);
                            cmd.Parameters.Add("PROJECT_TYPE_ID", cmbProjType.Value);
                            cmd.Parameters.Add("PROJECT_NAME", txtProjName.Text);
                            cmd.Parameters.Add("PROJEC_DESC", txtProjDesc.Text);
                            cmd.Parameters.Add("STAKEHOLDERS", txtStakeholders.Text);
                            cmd.Parameters.Add("PRIORITY", cmbPriority.Value);
                            cmd.Parameters.Add("SCOPE", cmbScope.Value);
                            cmd.Parameters.Add("CREATED_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("CREATED_BY_FULLNAME", Session["FULLNAME"].ToString());
                            cmd.Parameters.Add("STATUS", "0");
                            cmd.Parameters.Add("IS_DELETED", "0");
                            cmd.ExecuteNonQuery();

                            //SAVE ATTACHMENTS IF ANY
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
                                cmd.Parameters.Add("PROJECT_ID", tempNewProjectID);
                                cmd.Parameters.Add("ATTACHMENT", OracleDbType.Blob).Value = Session[nameBytes];
                                cmd.Parameters.Add("ATTACHMENT_NAME", OracleDbType.NVarchar2).Value = Session[nameName];
                                cmd.Parameters.Add("ATTACHMENT_TYPE", OracleDbType.NVarchar2).Value = Session[nameType];
                                cmd.Parameters.Add("CREATED_BY_ID", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("CREATED_BY_FULLNAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();
                            }

                            //save logs
                            string query3 = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query3;
                            cmd.Parameters.Add("PROJ_ID", tempNewProjectID);
                            cmd.Parameters.Add("ACT_TAKEN", "CREATED NEW PROJECT");
                            cmd.Parameters.Add("REMARKS", "");
                            cmd.Parameters.Add("ACTION_BY_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACTION_BY_USERNAME", Session["USERNAME"].ToString());
                            cmd.ExecuteNonQuery();

                            transaction.Commit();
                            tempbool = true;
                        }
                        catch
                        {
                            tempbool = false;
                        }
                    }
                }
                conn.Close();
                return tempbool;
            }


        }

        #endregion

        protected void cbpActionsUpdate_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "RemoveAttachment")
            {
                RemoveAttachment();
            }
            else if (tempParam == "SaveNewAttachments")
            {
                int TokenCnt = tokenUploadedFiles1.Tokens.Count();

                if (TokenCnt > 0)
                {
                    if (saveAttachments(hidProjID.Value) == true)
                    {
                        actionCallback1.Value = "add_attachment_success";
                        lblMsg1.Text = "New Attachment Saved";
                        gridAttachmentsEdit.DataBind();
                    }
                    else 
                    {
                        lblMsg1.Text = "New Attachment Saving Error";
                        actionCallback1.Value = "add_attachment_error"; 
                    }
                }
                else
                {
                    lblMsg1.Text = "No Attachment(s) found";
                    actionCallback1.Value = "add_attachment_noattach";
                }
            }
            else if (tempParam == "UpdateProject")
            {
                UpdateProject();
            }
            lblSelProjName.Text = hidProjName.Value;
            lblSelProjStatus.Text = " (" + hidProjStatus.Value + ")";
        }

        private void RemoveAttachment()
        {
            if (String.IsNullOrEmpty(editRemarks.Text) == false)
            {
                if (RemovingAttachment(hidProjID.Value) == true)
                {
                    lblMsg1.Text = "ATTACHMENT SUCCESSFULLY REMOVED";
                    gridAttachmentsEdit.DataBind();
                    actionCallback1.Value = "attach_update_success";
                }
                else
                {
                    lblMsg1.Text = "ERROR ON REMOVE ATTACHMENT";
                    actionCallback1.Value = "attach_update_error";
                }
            }
            else
            {
                lblMsg1.Text = "REMARKS FIELD REQUIRED";
                actionCallback1.Value = "attach_update_required";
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
                            cmd.Parameters.Add("REMARKS", editRemarks.Text);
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

        protected void addAttachments2_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid)
                return;

            string origFilename = e.UploadedFile.FileName;
            string tempFilename = origFilename.Replace(',', ' ');
            string nameBytes = ("1ADD_ATTACHMENT_BYTES" + tempFilename);
            string nameName = ("1ADD_ATTACHMENT_NAME" + tempFilename);
            string nameType = ("1ADD_ATTACHMENT_TYPE" + tempFilename);

            Session[nameBytes] = e.UploadedFile.FileBytes;
            Session[nameName] = tempFilename;
            Session[nameType] = Path.GetExtension(origFilename);
            e.CallbackData = tempFilename;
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
                            foreach (string fileName in tokenUploadedFiles1.Tokens)
                            {
                                string origFilename = fileName;
                                string tempFilename = origFilename.Replace(',', ' ');

                                string nameBytes = ("1ADD_ATTACHMENT_BYTES" + tempFilename);
                                string nameName = ("1ADD_ATTACHMENT_NAME" + tempFilename);
                                string nameType = ("1ADD_ATTACHMENT_TYPE" + tempFilename);

                                string query2 = "INSERT INTO PROJ_ATTACH(PROJECT_ID, ATTACHMENT, ATTACHMENT_NAME, ATTACHMENT_TYPE, CREATED_BY_ID, CREATED_BY_FULLNAME, AAA1) VALUES (:PROJECT_ID, :ATTACHMENT, :ATTACHMENT_NAME, :ATTACHMENT_TYPE, :CREATED_BY_ID, :CREATED_BY_FULLNAME, :AAA1)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query2;
                                cmd.Parameters.Add("PROJECT_ID", projectID);
                                cmd.Parameters.Add("ATTACHMENT", OracleDbType.Blob).Value = Session[nameBytes];
                                cmd.Parameters.Add("ATTACHMENT_NAME", OracleDbType.NVarchar2).Value = Session[nameName];
                                cmd.Parameters.Add("ATTACHMENT_TYPE", OracleDbType.NVarchar2).Value = Session[nameType];
                                cmd.Parameters.Add("CREATED_BY_ID", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("CREATED_BY_FULLNAME", Session["FULLNAME"].ToString());
                                cmd.Parameters.Add("AAA1", OracleDbType.Clob).Value = Session[nameBytes];
                                cmd.ExecuteNonQuery();
                            }

                            //save logs
                            string tmpChanges = "Count:" + tokenUploadedFiles1.Tokens.Count();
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

        private void UpdateProject()
        {

            if (String.IsNullOrEmpty(editRemarks.Text) == false)
            {
                string logs = getLogs();

                if (String.IsNullOrEmpty(logs) == false)
                {
                    if (UpdatingProject(hidProjID.Value, logs, editRemarks.Text) == true)
                    {
                        retrieveProjectDetails();
                        hidProjName.Value = editProjName.Text;
                        actionCallback1.Value = "action_update_project_success";
                        lblMsg1.Text = "PROJECT SUCCESSFULLY UPDATED";
                    }
                    else
                    {
                        actionCallback1.Value = "action_update_project_error";
                        lblMsg1.Text = "ERROR ON UPDATING PROJECT";
                    }
                }
                else
                {
                    actionCallback1.Value = "action_update_project_nochanges";
                    lblMsg1.Text = "NO CHANGES MADE";
                }
            }
            else
            {
                actionCallback1.Value = "action_update_project_required";
                lblMsg1.Text = "REMARKS FIELD REQUIRED";
            }


        }

        private string getLogs()
        {
            string gtlogs = "";

            if (Session["oldProjectName"].ToString() != editProjName.Text)
            {
                hidProjName.Value = editProjName.Text;
                gtlogs += "Project Name Old: " + Session["oldProjectName"].ToString() + ", New: " + editProjName.Text + ",  ";
            }

            if (Session["oldProjectDesc"].ToString() != editProjDesc.Text) gtlogs += "Project Desc Old: " + Session["oldProjectDesc"].ToString() + ", New: " + editProjDesc.Text + ",  ";

            if (Session["oldStakeHolders"].ToString() != editStakeholders.Text) gtlogs += "Stakeholders Old: " + Session["oldStakeHolders"].ToString() + ", New: " + editStakeholders.Text + ",  ";

            if (Session["oldProjectType"].ToString() != editProjType.SelectedItem.Text) gtlogs += "Project Type Old: " + Session["oldProjectType"].ToString() + ", New: " + editProjType.SelectedItem.Text + ",  ";

            if (Session["oldPriority"].ToString() != editPriority.SelectedItem.Text) gtlogs += "Priority Old: " + Session["oldPriority"].ToString() + ", New: " + editPriority.SelectedItem.Text + ",  ";

            if (Session["oldScope"].ToString() != editScope.SelectedItem.Text) gtlogs += "Scope Old: " + Session["oldScope"].ToString() + ", New: " + editScope.SelectedItem.Text + ",  ";

            return gtlogs;
        }

        private Boolean UpdatingProject(string ProjectId, string logs, string remarks)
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
                            String query1 = "UPDATE PROJECTS SET PROJECT_NAME = :PROJECT_NAME, PROJECT_DESC = :PROJECT_DESC, PROJECT_TYPE_ID = :PROJECT_TYPE_ID, STAKEHOLDERS = :STAKEHOLDERS, PRIORITY = :PRIORITY, SCOPE = :SCOPE, UP_DATE = :UP_DATE, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME  WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("PROJECT_NAME", editProjName.Text);
                            cmd.Parameters.Add("PROJECT_DESC", editProjDesc.Text);
                            cmd.Parameters.Add("PROJECT_TYPE_ID", editProjType.SelectedItem.Value);
                            cmd.Parameters.Add("STAKEHOLDERS", editStakeholders.Text);
                            cmd.Parameters.Add("PRIORITY", editPriority.SelectedItem.Text);
                            cmd.Parameters.Add("SCOPE", editScope.SelectedItem.Text);
                            cmd.Parameters.Add("UP_DATE", DateTime.Now);
                            cmd.Parameters.Add("UP_BY_USER_ID", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("UP_BY_FULLNAME", Session["FULLNAME"].ToString());
                            cmd.Parameters.Add("ID", ProjectId);
                            cmd.ExecuteNonQuery();


                            //SAVE ACTION LOGS
                            string queryPA = "INSERT INTO PROJ_ACTIONS (PROJECT_ID, ACT_TAKEN, REMARKS, CHANGES, ACTION_BY_ID, ACTION_BY_USERNAME) VALUES (:PROJ_ID, :ACT_TAKEN, :REMARKS, :CHANGES, :ACTION_BY_ID, :ACTION_BY_USERNAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryPA;
                            cmd.Parameters.Add("PROJ_ID", ProjectId);
                            cmd.Parameters.Add("ACT_TAKEN", "MODIFIED PROJECT DETAILS");
                            cmd.Parameters.Add("REMARKS", remarks);
                            cmd.Parameters.Add("CHANGES", logs);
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

    }
}
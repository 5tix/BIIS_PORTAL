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
    public partial class manage_project : System.Web.UI.Page
    {
        ProjConnection pc = new ProjConnection();
        ProjModel pm = new ProjModel();
        ProjQuery pq = new ProjQuery();

        protected void Page_Load(object sender, EventArgs e)
        {
            //TEST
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
            MainGrid.DataSource = await pq.GetMainGridLists_Approval("");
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
                //gridTasks.DataBind();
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

    }
}
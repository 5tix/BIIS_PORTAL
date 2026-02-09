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
using BIIS_PORTAL.E_Learning.cls;
using static BIIS_PORTAL.E_Learning.cls.ELConnection;
using static BIIS_PORTAL.E_Learning.cls.ELModels;
using static BIIS_PORTAL.E_Learning.cls.ManageTrainings;
using System.Threading.Tasks;

namespace BIIS_PORTAL.E_Learning
{
    public partial class manage_trainings : System.Web.UI.Page
    {

        ELConnection eConn = new ELConnection();
        ELModels eMod = new ELModels();
        ManageTrainings mt = new ManageTrainings();

        protected void Page_Load(object sender, EventArgs e)
        {

            //START TEST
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
            MainGrid.DataSource = await mt.GetManageTraining_MainGridLists();
        }

        protected void cbpGetDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "loadTrainingDetails")
            {
                if (Get_Details(hidTrainingID.Value) == true)
                {
                    lblHeadName.Text = hidTrainingName.Value;

                    GridLoad();

                    cbGetDetailsAction.Value = "load_training_details_success";
                }
                else
                {
                    cbGetDetailsAction.Value = "load_training_details_error";
                }

            }

        }

        private void GridLoad()
        {
            GridModule.DataBind();
            gridTrainingBatch.DataBind();
            gridAttachments.DataBind();
            gridParticipants.DataBind();
        }

        private Boolean Get_Details(string TrainingID)
        {
            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var cmd = conn.CreateCommand())
                {
                    cmd.Parameters.Clear();
                    cmd.CommandText = "SELECT * FROM TRAININGS WHERE TRAINING_ID = :TRAINING_ID";
                    cmd.Parameters.Add("TRAINING_ID", OracleDbType.Varchar2).Value = TrainingID;
                    using (OracleDataReader dr = cmd.ExecuteReader())
                    {
                        try
                        {
                            if (dr.Read())
                            {
                                string strType = dr["TRAINING_TYPE"].ToString();
                                int indType = addcmbTrainingType.Items.IndexOfText(strType);
                                addcmbTrainingType.SelectedIndex = indType;

                                addtxtName.Text = dr["TRAINING_NAME"].ToString();
                                addtxtDesc.Text = dr["TRAINING_DESC"].ToString();
                                addtxtElig.Text = dr["ELIGIBILITY"].ToString();
                                addtxtMethodology.Text = dr["METHODOLOGY"].ToString();
                                addtxtObj.Text = dr["OBJECTIVE"].ToString();
                                addtxtVenue.Text = dr["VENUE"].ToString();

                                string strX = dr["SG_SELECT"].ToString();
                                int indX = addcmbSG.Items.IndexOfText(strX);
                                addcmbSG.SelectedIndex = indX;

                                addtxtSGfrom.Text = dr["SG_FROM"].ToString();
                                addtxtSGto.Text = dr["SG_TO"].ToString();

                                checkSalaryGradeRange(dr["SG_FROM"].ToString(), dr["SG_TO"].ToString());

                                string strInteractivity = dr["INTERACTIVITY"].ToString();
                                int indInteractivity = addcmbInteractivity.Items.IndexOfText(strInteractivity);
                                addcmbInteractivity.SelectedIndex = indInteractivity;

                                hfModTraining.Clear();
                                hfModTraining["TRAINING_TYPE"] = dr["TRAINING_TYPE"].ToString();
                                hfModTraining["TRAINING_NAME"] = dr["TRAINING_NAME"].ToString();
                                hfModTraining["TRAINING_DESC"] = dr["TRAINING_DESC"].ToString();
                                hfModTraining["ELIGIBILITY"] = dr["ELIGIBILITY"].ToString();
                                hfModTraining["METHODOLOGY"] = dr["METHODOLOGY"].ToString();
                                hfModTraining["OBJECTIVE"] = dr["OBJECTIVE"].ToString();
                                hfModTraining["VENUE"] = dr["VENUE"].ToString();
                                hfModTraining["INTERACTIVITY"] = dr["INTERACTIVITY"].ToString();

                                hfModTraining["SG_SELECT"] = dr["SG_SELECT"].ToString();
                                hfModTraining["SG_FROM"] = dr["SG_FROM"].ToString();
                                hfModTraining["SG_TO"] = dr["SG_TO"].ToString();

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

        private void checkSalaryGradeRange(string sgFrom, string sgTo)
        {
            int sgFromVal;
            int sgToVal;

            //check if null value, assign 0 to null values, else convert it to int
            if (string.IsNullOrEmpty(sgFrom) == true) sgFromVal = 0; else sgFromVal = Convert.ToInt32(sgFrom);
            if (string.IsNullOrEmpty(sgTo) == true) sgToVal = 0; else sgToVal = Convert.ToInt32(sgFrom);

            if (sgFromVal == 0) addtxtSGfrom.ClientEnabled = false; else addtxtSGfrom.ClientEnabled = true;
            if (sgToVal == 0) addtxtSGto.ClientEnabled = false; else addtxtSGto.ClientEnabled = true;
        }

        protected void cbpActions_Callback(object sender, CallbackEventArgsBase e)
        {
            var tempParam = e.Parameter.ToString();

            if (tempParam == "SaveNewTraining")
            {
                SaveNewTraining();
                GridLoad();
            }
            else if (tempParam == "ModifyTrainingDetails")
            {
                ModifyTrainingDetails();
            }
            else if (tempParam == "SaveNewModuleDet")
            {
                SaveNewModuleDet();
                GridModule.DataBind();
            }
            else if (tempParam == "UpdateModuleDet")
            {
                UpdateModuleDet();
                GridModule.DataBind();
            }
            else if (tempParam == "SaveNewAttachments")
            {
                SaveNewAttachments();
                gridAttachments.DataBind();
            }
            else if (tempParam == "RemoveAttachment")
            {
                RemoveAttachment();
                gridAttachments.DataBind();
            }
            else if (tempParam == "clearModFields")
            {
                clearModFields();
            }
            else if (tempParam == "SaveNewParticipants")
            {
                SaveNewParticipants();
                gridParticipants.DataBind();
            }
            else if (tempParam == "RemoveParticipant")
            {
                RemoveParticipant();
                gridParticipants.DataBind();
            }
        }


        #region "Save Training Details"

        private void SaveNewTraining()
        {

            if (string.IsNullOrEmpty(addtxtName.Text) == false)
            {
                var sgFrom = Convert.ToInt32(addtxtSGfrom.Text);
                var sgTo = Convert.ToInt32(addtxtSGto.Text);
                if (addcmbSG.SelectedIndex == 4)
                {
                    if (sgFrom >= sgTo)
                    {
                        lblMsgAction.Text = "PLEASE INPUT CORRECT SALARY GRADE RANGE";
                        actionCallback.Value = "training_save_required";
                        return;
                    }
                }
                else if(addcmbSG.SelectedIndex != 0)
                {
                    if (sgFrom == 0){
                        lblMsgAction.Text = "PLEASE INPUT SALARY GRADE";
                        actionCallback.Value = "training_save_required";
                        return;
                    }
                }

                //SAVE NEW TRAINING
                if (savingNewTrainingDetails() == true)
                {
                    assignValueToHF();
                    lblMsgAction.Text = "NEW TRAINING DETAILS SUCCESSFULLY SAVED";
                    actionCallback.Value = "training_save_success";
                }
                else
                {
                    lblMsgAction.Text = "ERROR ON SAVING TRAINING DETAILS. CONTACT ADMINISTRATOR [1]";
                    actionCallback.Value = "training_save_error";
                }
            }
            else
            {
                lblMsgAction.Text = "FILL REQUIRED DETAIL(S)";
                actionCallback.Value = "training_save_required";
                addtxtName.Focus();
            }
        }

        private string generateNewtrainingID()
        {
            try
            {
                string yy = DateTime.Now.ToString("yy");

                string random6Digits = mt.RandomString(6);

                return yy + random6Digits + mt.GenerateCheckDigit(string.Concat(yy + random6Digits));
            }
            catch (Exception ex)
            {
                return null;
            }

        }

        private Boolean savingNewTrainingDetails()
        {
            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var tempNewTrainingID = generateNewtrainingID();

                            if (string.IsNullOrEmpty(tempNewTrainingID) == false)
                            {
                                string query1 = "INSERT INTO TRAININGS (TRAINING_ID, TRAINING_TYPE, TRAINING_NAME, TRAINING_DESC, OBJECTIVE, METHODOLOGY, ELIGIBILITY, INTERACTIVITY, VENUE, ENCODED_BY, ENCODED_BY_NAME, SG_SELECT, SG_FROM, SG_TO) VALUES (:TRAINING_ID, :TRAINING_TYPE, :TRAINING_NAME, :TRAINING_DESC, :OBJECTIVE, :METHODOLOGY, :ELIGIBILITY, :INTERACTIVITY, :VENUE, :ENCODED_BY, :ENCODED_BY_NAME, :SG_SELECT, :SG_FROM, :SG_TO)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query1;
                                cmd.Parameters.Add("TRAINING_ID", tempNewTrainingID);
                                cmd.Parameters.Add("TRAINING_TYPE", addcmbTrainingType.Value);
                                cmd.Parameters.Add("TRAINING_NAME", addtxtName.Text);
                                cmd.Parameters.Add("TRAINING_DESC", addtxtDesc.Text);
                                cmd.Parameters.Add("OBJECTIVE", addtxtObj.Text);
                                cmd.Parameters.Add("METHODOLOGY", addtxtMethodology.Text);
                                cmd.Parameters.Add("ELIGIBILITY", addtxtElig.Text);
                                cmd.Parameters.Add("INTERACTIVITY", addcmbInteractivity.Value);
                                cmd.Parameters.Add("VENUE", addtxtVenue.Text);
                                cmd.Parameters.Add("ENCODED_BY", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ENCODED_BY_NAME", Session["FULLNAME"].ToString());

                                cmd.Parameters.Add("SG_SELECT", addcmbSG.Value);
                                cmd.Parameters.Add("SG_FROM", addtxtSGfrom.Text);
                                cmd.Parameters.Add("SG_TO", addtxtSGto.Text);
                                cmd.ExecuteNonQuery();

                                string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryActTaken;
                                cmd.Parameters.Add("TRAINING_ID", tempNewTrainingID);
                                cmd.Parameters.Add("ACT_TAKEN_ID", tempNewTrainingID);
                                cmd.Parameters.Add("ACT_TAKEN", "SAVE NEW TRAINING DETAILS");
                                cmd.Parameters.Add("ACT_DETAILS", "Training Name: " + addtxtName.Text);
                                cmd.Parameters.Add("REMARKS", "");
                                cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();

                                transaction.Commit();

                                hidTrainingID.Value = tempNewTrainingID;
                                hidTrainingName.Value = addtxtName.Text;
                                //hidTrainingStatus.Value = "1";
                                tempBool = true;
                            }
                            else
                            {
                                tempBool = false; //null training id
                            }

                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false; //error while saving
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }


        }

        private void assignValueToHF()
        {
            hfModTraining.Clear();
            hfModTraining["TRAINING_NAME"] = addtxtName.Text;
            hfModTraining["TRAINING_DESC"] = addtxtDesc.Text;
            hfModTraining["ELIGIBILITY"] = addtxtElig.Text;
            hfModTraining["METHODOLOGY"] = addtxtMethodology.Text;
            hfModTraining["OBJECTIVE"] = addtxtObj.Text;
            hfModTraining["VENUE"] = addtxtVenue.Text;
            hfModTraining["INTERACTIVITY"] = addcmbInteractivity.Text;
            hfModTraining["SG_SELECT"] = addcmbSG.Text;
            hfModTraining["SG_FROM"] = addtxtSGfrom.Text;
            hfModTraining["SG_TO"] = addtxtSGto.Text;
        }

        #endregion

        #region "Modify/Update Training Details"

        private void ModifyTrainingDetails()
        {
            if (string.IsNullOrEmpty(addtxtName.Text) == false)
            {
                string tmpActTakenDetails = getActTakenDetails_TrainingDetails();
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false)
                {

                    var sgFrom = Convert.ToInt32(addtxtSGfrom.Text);
                    var sgTo = Convert.ToInt32(addtxtSGto.Text);
                    if (addcmbSG.SelectedIndex == 4)
                    {
                        if (sgFrom >= sgTo)
                        {
                            lblMsgAction.Text = "PLEASE INPUT CORRECT SALARY GRADE RANGE";
                            actionCallback.Value = "training_update_required";
                            return;
                        }
                    }
                    else if (addcmbSG.SelectedIndex != 0)
                    {
                        if (sgFrom == 0)
                        {
                            lblMsgAction.Text = "PLEASE INPUT SALARY GRADE";
                            actionCallback.Value = "training_update_required";
                            return;
                        }
                    }



                    if (UpdaterainingDetails(tmpActTakenDetails) == true)
                    {
                        lblMsgAction.Text = "TRAINING DETAILS SUCCESSFULLY UPDATED";
                        actionCallback.Value = "training_update_success";
                    }
                    else
                    {
                        lblMsgAction.Text = "ERROR ON UPDATING TRAINING DETAILS. CONTACT ADMINISTRATOR [1.1]";
                        actionCallback.Value = "training_update_error";
                    }
                }
                else
                {
                    lblMsgAction.Text = "THERE ARE NO DIFFERENCES BETWEEN SELECTED INPUTS";
                    actionCallback.Value = "training_update_required";
                }
                
            }
            else
            {
                lblMsgAction.Text = "FILL REQUIRED DETAIL(S)";
                actionCallback.Value = "training_update_required";
                addtxtName.Focus();
            }
        }

        private string getActTakenDetails_TrainingDetails()
        {
            string tmpActTakenDetails = null;
            if (hfModTraining["TRAINING_TYPE"].ToString() != addcmbTrainingType.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "Training Type [Old: " + hfModTraining["TRAINING_TYPE"].ToString() + ", New: " + addcmbTrainingType.Text + "] ";
                hfModTraining["TRAINING_TYPE"] = addcmbTrainingType.Text;
            }

            if (hfModTraining["TRAINING_NAME"].ToString() != addtxtName.Text)
            {
                tmpActTakenDetails += "Training Name [Old: " + hfModTraining["TRAINING_NAME"].ToString() + ", New: " + addtxtName.Text + "] ";
                hfModTraining["TRAINING_NAME"] = addtxtName.Text;
            }

            if (hfModTraining["TRAINING_DESC"].ToString() != addtxtDesc.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "Training Desc [Old: " + hfModTraining["TRAINING_DESC"].ToString() + ", New: " + addtxtDesc.Text + "] ";
                hfModTraining["TRAINING_DESC"] = addtxtDesc.Text;
            }

            if (hfModTraining["ELIGIBILITY"].ToString() != addtxtElig.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "Eligibility [Old: " + hfModTraining["ELIGIBILITY"].ToString() + ", New: " + addtxtElig.Text + "] ";
                hfModTraining["ELIGIBILITY"] = addtxtElig.Text;
            }

            if (hfModTraining["METHODOLOGY"].ToString() != addtxtMethodology.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "Methodology [Old: " + hfModTraining["METHODOLOGY"].ToString() + ", New: " + addtxtMethodology.Text + "] ";
                hfModTraining["METHODOLOGY"] = addtxtMethodology.Text;
            }

            if (hfModTraining["OBJECTIVE"].ToString() != addtxtObj.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "Objective [Old: " + hfModTraining["OBJECTIVE"].ToString() + ", New: " + addtxtObj.Text + "] ";
                hfModTraining["OBJECTIVE"] = addtxtObj.Text;
            }

            if (hfModTraining["VENUE"].ToString() != addtxtVenue.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "Venue [Old: " + hfModTraining["VENUE"].ToString() + ", New: " + addtxtVenue.Text + "] ";
                hfModTraining["VENUE"] = addtxtVenue.Text;
            }

            if (hfModTraining["INTERACTIVITY"].ToString() != addcmbInteractivity.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "Interactivity [Old: " + hfModTraining["INTERACTIVITY"].ToString() + ", New: " + addcmbInteractivity.Text + "] ";
                hfModTraining["INTERACTIVITY"] = addcmbInteractivity.Text;
            }

            if (hfModTraining["SG_SELECT"].ToString() != addcmbSG.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "SG Select [Old: " + hfModTraining["SG_SELECT"].ToString() + ", New: " + addcmbSG.Text + "] ";
                hfModTraining["SG_SELECT"] = addcmbSG.Text;
            }

            if (hfModTraining["SG_FROM"].ToString() != addtxtSGfrom.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "SG From [Old: " + hfModTraining["SG_FROM"].ToString() + ", New: " + addtxtSGfrom.Text + "] ";
                hfModTraining["SG_FROM"] = addtxtSGfrom.Text;
            }

            if (hfModTraining["SG_TO"].ToString() != addtxtSGto.Text)
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "SG To [Old: " + hfModTraining["SG_TO"].ToString() + ", New: " + addtxtSGto.Text + "] ";
                hfModTraining["SG_TO"] = addtxtSGto.Text;
            }

            return tmpActTakenDetails;
        }

        private Boolean UpdaterainingDetails(string tmpActTakenDetails)
        {
            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var tempTrainingID = hidTrainingID.Value;

                            if (string.IsNullOrEmpty(tempTrainingID) == false)
                            {
                                string query1 = "UPDATE TRAININGS SET TRAINING_TYPE = :TRAINING_TYPE, TRAINING_NAME = :TRAINING_NAME, TRAINING_DESC = :TRAINING_DESC, " +
                                    "OBJECTIVE = :OBJECTIVE, METHODOLOGY = :METHODOLOGY, ELIGIBILITY = :ELIGIBILITY, INTERACTIVITY = :INTERACTIVITY, " +
                                    "VENUE = :VENUE, SG_SELECT = :SG_SELECT, SG_FROM = :SG_FROM, SG_TO = :SG_TO  WHERE TRAINING_ID = :TRAINING_ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query1;
                                cmd.Parameters.Add("TRAINING_TYPE", addcmbTrainingType.Value);
                                cmd.Parameters.Add("TRAINING_NAME", addtxtName.Text);
                                cmd.Parameters.Add("TRAINING_DESC", addtxtDesc.Text);
                                cmd.Parameters.Add("OBJECTIVE", addtxtObj.Text);
                                cmd.Parameters.Add("METHODOLOGY", addtxtMethodology.Text);
                                cmd.Parameters.Add("ELIGIBILITY", addtxtElig.Text);
                                cmd.Parameters.Add("INTERACTIVITY", addcmbInteractivity.Value);
                                cmd.Parameters.Add("VENUE", addtxtVenue.Text);
                                cmd.Parameters.Add("SG_SELECT", addcmbSG.Value);
                                cmd.Parameters.Add("SG_FROM", addtxtSGfrom.Text);
                                cmd.Parameters.Add("SG_TO", addtxtSGto.Text);
                                cmd.Parameters.Add("TRAINING_ID", tempTrainingID);
                                cmd.ExecuteNonQuery();

                                string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryActTaken;
                                cmd.Parameters.Add("TRAINING_ID", tempTrainingID);
                                cmd.Parameters.Add("ACT_TAKEN_ID", tempTrainingID);
                                cmd.Parameters.Add("ACT_TAKEN", "UPDATE TRAINING DETAILS");
                                cmd.Parameters.Add("ACT_DETAILS", tmpActTakenDetails);
                                cmd.Parameters.Add("REMARKS", "");
                                cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();

                                transaction.Commit();
                                tempBool = true;
                            }
                            else
                            {
                                tempBool = false; //null training id
                            }

                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false; //error while saving
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }


        }

        #endregion

        #region "Save/Update Module Details"

        protected async void GridModule_DataBinding(object sender, EventArgs e)
        {
            GridModule.DataSource = await mt.GetModule_GridLists(hidTrainingID.Value);
        }

        private void clearModFields()
        {
            modName.Text = "";
            modDesc.Text = "";
            modStartDate.Text = "";
            modEndDate.Text = "";
            modStartTime.Text = "";
            modEndTime.Text = "";
            modLecturerName.Text = "";
            modLecturerAffiliation.Text = "";
            actionCallback.Value = "module_clear_success";
        }

        private void SaveNewModuleDet()
        {
            if (string.IsNullOrEmpty(modName.Text) == false)
            {
                if (savingNewModuleDetails() == true)
                {
                    clearModFields();
                    lblMsgAction.Text = "NEW MODULE DETAILS SUCCESSFULLY SAVED";
                    actionCallback.Value = "module_save_success";
                }
                else
                {
                    lblMsgAction.Text = "ERROR ON SAVING MODULE DETAILS. CONTACT ADMINISTRATOR [2]";
                    actionCallback.Value = "module_save_error";
                }
            }
            else
            {
                lblMsgAction.Text = "FILL REQUIRED DETAIL(S)";
                actionCallback.Value = "module_save_required";
                modName.Focus();
            }
        }

        private DateTime? getTimeDate(string type)
        {
            try
            {
                DateTime d1 = new DateTime();
                DateTime d2 = new DateTime();
                if (type == "S")
                {
                    try
                    {
                        d1 = Convert.ToDateTime(modStartDate.Text);
                    }
                    catch
                    {
                        d1 = DateTime.Now;
                    }

                    d2 = Convert.ToDateTime(modStartTime.Text);
                }
                else if (type == "E")
                {
                    try
                    {
                        d1 = Convert.ToDateTime(modEndDate.Text);
                    }
                    catch
                    {
                        d1 = DateTime.Now;
                    }
                    d2 = Convert.ToDateTime(modEndTime.Text);
                }
                else if (type == "A1")
                {
                    d1 = Convert.ToDateTime(modStartDate.Text);
                    d2 = DateTime.Now;
                }
                else if (type == "A2")
                {
                    d1 = Convert.ToDateTime(modEndDate.Text);
                    d2 = DateTime.Now;
                }

                var d1Y = d1.Year;
                var d1M = d1.Month;
                var d1D = d1.Day;

                var d2H = d2.Hour;
                var d2M = d2.Minute;
                var d2S = d2.Second;

                DateTime d3 = new DateTime(d1Y, d1M, d1D, d2H, d2M, d2S);

                return d3;
            }
            catch
            {
                return null;
            }

        }

        private Boolean savingNewModuleDetails()
        {
            var tmpStartDate = getTimeDate("A1");
            var tmpEndDate = getTimeDate("A2");

            var tmpStartTime = getTimeDate("S");
            var tmpEndTime = getTimeDate("E");

            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var tempSelTrainingID = hidTrainingID.Value;
                            var tmpNewModuleId = System.Guid.NewGuid().ToString("N").ToUpper();
                            if (string.IsNullOrEmpty(hidTrainingID.Value) == false)
                            {
                                string query1 = "INSERT INTO TRAINING_MODULES (MODULE_ID, TRAINING_ID, MODULE_NAME, MODULE_DESC, START_DATE, END_DATE, START_TIME, END_TIME, LECTURER_NAME, LECTURER_AFFILIATION, ENCODED_BY, ENCODED_BY_NAME) VALUES (:MODULE_ID, :TRAINING_ID, :MODULE_NAME, :MODULE_DESC, :START_DATE, :END_DATE, :START_TIME, :END_TIME, :LECTURER_NAME, :LECTURER_AFFILIATION, :ENCODED_BY, :ENCODED_BY_NAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query1;
                                cmd.Parameters.Add("MODULE_ID", tmpNewModuleId);
                                cmd.Parameters.Add("TRAINING_ID", tempSelTrainingID);
                                cmd.Parameters.Add("MODULE_NAME", modName.Text);
                                cmd.Parameters.Add("MODULE_DESC", modDesc.Text);
                                cmd.Parameters.Add("START_DATE", tmpStartDate);
                                cmd.Parameters.Add("END_DATE", tmpEndDate);
                                cmd.Parameters.Add("START_TIME", tmpStartTime);
                                cmd.Parameters.Add("END_TIME", tmpEndTime);
                                cmd.Parameters.Add("LECTURER_NAME", modLecturerName.Text);
                                cmd.Parameters.Add("LECTURER_AFFILIATION", modLecturerAffiliation.Text);
                                cmd.Parameters.Add("ENCODED_BY", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ENCODED_BY_NAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();

                                //string tempCheck_LecturerID = mt.sinQuery("SELECT ID FROM TRAINING_LECTURER WHERE FULLNAME ='" + modLecturerName.Text + "'");
                                //if (string.IsNullOrEmpty(tempCheck_LecturerID) == true)
                                //{
                                //    var tmpLecturerID = System.Guid.NewGuid();
                                //    //string queryLecturer = "INSERT INTO TRAINING_LECTURER (LECTURER_ID, FULLNAME, AFFILIATION, EMAIL, CONTACT, ENCODED_BY, ENCODED_BY_NAME) VALUES (:LECTURER_ID, :FULLNAME, :AFFILIATION, :EMAIL, :CONTACT, :ENCODED_BY, :ENCODED_BY_NAME)";
                                //    string queryLecturer = "INSERT INTO TRAINING_LECTURER (LECTURER_ID, FULLNAME, AFFILIATION, ENCODED_BY, ENCODED_BY_NAME) VALUES (:LECTURER_ID, :FULLNAME, :AFFILIATION, :ENCODED_BY, :ENCODED_BY_NAME)";
                                //    cmd.Parameters.Clear();
                                //    cmd.CommandText = queryLecturer;
                                //    cmd.Parameters.Add("LECTURER_ID", tmpLecturerID);
                                //    cmd.Parameters.Add("FULLNAME", modLecturerName.Text);
                                //    cmd.Parameters.Add("AFFILIATION", modLecturerAffiliation.Text);
                                //    //cmd.Parameters.Add("EMAIL", modLecturerEmail.Text);
                                //    //cmd.Parameters.Add("CONTACT", modLecturerContact.Text);
                                //    cmd.Parameters.Add("ENCODED_BY", Session["USER_ID"].ToString());
                                //    cmd.Parameters.Add("ENCODED_BY_NAME", Session["FULLNAME"].ToString());
                                //    cmd.ExecuteNonQuery();
                                //}

                                string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryActTaken;
                                cmd.Parameters.Add("TRAINING_ID", tempSelTrainingID);
                                cmd.Parameters.Add("ACT_TAKEN_ID", tmpNewModuleId);
                                cmd.Parameters.Add("ACT_TAKEN", "SAVE NEW MODULE DETAILS");
                                cmd.Parameters.Add("ACT_DETAILS", "Module Name: " + modName.Text); ;
                                cmd.Parameters.Add("REMARKS", "");
                                cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();

                                transaction.Commit();
                                tempBool = true;
                            }
                            else
                            {
                                tempBool = false; //null training id
                            }

                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false; //error while saving
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }


        }

        private void UpdateModuleDet()
        {
            if (string.IsNullOrEmpty(modName.Text) == false)
            {
                string tmpActTakenDetails = getActTakenDetails_ModuleDetails();
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false)
                {
                    if (updatingModuleDetails(tmpActTakenDetails) == true)
                    {
                        lblMsgAction.Text = "MODULE DETAILS SUCCESSFULLY UPDATED";
                        actionCallback.Value = "module_update_success";
                    }
                    else
                    {
                        lblMsgAction.Text = "ERROR ON UPDATING MODULE DETAILS. CONTACT ADMINISTRATOR [2.1]";
                        actionCallback.Value = "module_update_error";
                    }
                }
                else
                {
                    lblMsgAction.Text = "THERE ARE NO DIFFERENCES BETWEEN SELECTED INPUTS";
                    actionCallback.Value = "module_update_required";
                }
            }
            else
            {
                lblMsgAction.Text = "FILL REQUIRED DETAIL(S)";
                actionCallback.Value = "module_update_required";
                modName.Focus();
            }
        }
        private string getActTakenDetails_ModuleDetails()
        {
            string tmpActTakenDetails = "1";
            //if (hfModModule["MODULE_NAME"].ToString() != modName.Text)
            //{
            //    tmpActTakenDetails += "Module Name [Old: " + hfModModule["MODULE_NAME"].ToString() + ", New: " + modName.Text + "] ";
            //    hfModModule["MODULE_NAME"] = modName.Text;
            //}

            //var hfmodDesc = hfModModule["MODULE_DESC"].ToString();
            //if (hfmodDesc != modDesc.Text)
            //{
            //    if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
            //    tmpActTakenDetails += "Module Desc [Old: " + hfModModule["MODULE_DESC"].ToString() + ", New: " + modDesc.Text + "] ";
            //    hfModModule["MODULE_DESC"] = modDesc.Text;
            //}

            //if (hfModModule["START_DATE"].ToString() != modStartDate.Text)
            //{
            //    if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
            //    tmpActTakenDetails += "Start Date [Old: " + hfModModule["START_DATE"].ToString() + ", New: " + modStartDate.Text + "] ";
            //    hfModModule["START_DATE"] = modStartDate.Text;
            //}

            //if (hfModModule["END_DATE"].ToString() != modEndDate.Text)
            //{
            //    if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
            //    tmpActTakenDetails += "End Date [Old: " + hfModModule["END_DATE"].ToString() + ", New: " + modEndDate.Text + "] ";
            //    hfModModule["END_DATE"] = modEndDate.Text;
            //}

            //if (hfModModule["START_TIME"].ToString() != modStartTime.Text)
            //{
            //    if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
            //    tmpActTakenDetails += "Start Time [Old: " + hfModModule["START_TIME"].ToString() + ", New: " + modStartTime.Text + "] ";
            //    hfModModule["START_TIME"] = modStartTime.Text;
            //}

            //if (hfModModule["END_TIME"].ToString() != modEndTime.Text)
            //{
            //    if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
            //    tmpActTakenDetails += "End Time [Old: " + hfModModule["END_TIME"].ToString() + ", New: " + modEndTime.Text + "] ";
            //    hfModModule["END_TIME"] = modEndTime.Text;
            //}

            //if (hfModModule["LECTURER_NAME"].ToString() != modLecturerName.Text)
            //{
            //    if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
            //    tmpActTakenDetails += "Lecturer Name [Old: " + hfModModule["LECTURER_NAME"].ToString() + ", New: " + modLecturerName.Text + "] ";
            //    hfModModule["LECTURER_NAME"] = modLecturerName.Text;
            //}

            //if (hfModModule["LECTURER_AFFILIATION"].ToString() != modLecturerAffiliation.Text)
            //{
            //    if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
            //    tmpActTakenDetails += "Lecturer Affiliation [Old: " + hfModModule["LECTURER_AFFILIATION"].ToString() + ", New: " + modLecturerAffiliation.Text + "] ";
            //    hfModModule["LECTURER_AFFILIATION"] = modLecturerAffiliation.Text;
            //}

            return tmpActTakenDetails;
        }

        private Boolean updatingModuleDetails(string tmpActTakenDetails)
        {
            var tmpStartDate = getTimeDate("A1");
            var tmpEndDate = getTimeDate("A2");

            var tmpStartTime = getTimeDate("S");
            var tmpEndTime = getTimeDate("E");

            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var tempSelTrainingID = hidTrainingID.Value;
                            var tempSelModuleID = hidSelModuleId.Value;
                            if (string.IsNullOrEmpty(hidTrainingID.Value) == false)
                            {
                                //
                                string query1 = "UPDATE TRAINING_MODULES SET MODULE_NAME = :MODULE_NAME, MODULE_DESC = :MODULE_DESC, START_DATE = :START_DATE, END_DATE = :END_DATE, START_TIME = :START_TIME, END_TIME = :END_TIME, LECTURER_NAME = :LECTURER_NAME, LECTURER_AFFILIATION = :LECTURER_AFFILIATION WHERE MODULE_ID = :MODULE_ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query1;
                                cmd.Parameters.Add("MODULE_NAME", modName.Text);
                                cmd.Parameters.Add("MODULE_DESC", modDesc.Text);
                                cmd.Parameters.Add("START_DATE", tmpStartDate);
                                cmd.Parameters.Add("END_DATE", tmpEndDate);
                                cmd.Parameters.Add("START_TIME", tmpStartTime);
                                cmd.Parameters.Add("END_TIME", tmpEndTime);
                                cmd.Parameters.Add("LECTURER_NAME", modLecturerName.Text);
                                cmd.Parameters.Add("LECTURER_AFFILIATION", modLecturerAffiliation.Text);
                                cmd.Parameters.Add("MODULE_ID", tempSelModuleID);
                                cmd.ExecuteNonQuery();

                                string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryActTaken;
                                cmd.Parameters.Add("TRAINING_ID", tempSelTrainingID);
                                cmd.Parameters.Add("ACT_TAKEN_ID", tempSelModuleID);
                                cmd.Parameters.Add("ACT_TAKEN", "UPDATE MODULE DETAILS");
                                cmd.Parameters.Add("ACT_DETAILS", ""); ;
                                cmd.Parameters.Add("REMARKS", "");
                                cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();

                                transaction.Commit();
                                tempBool = true;
                            }
                            else
                            {
                                tempBool = false; //null training id
                            }

                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false; //error while saving
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }


        }

        #endregion

        #region "Save/Update Batch Details"

        protected async void gridTrainingBatch_DataBinding(object sender, EventArgs e)
        {
            gridTrainingBatch.DataSource = await mt.GetBatch_GridLists(hidTrainingID.Value);
        }

        protected async void gridTrainingBatch_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            var tempTrainingID = hidTrainingID.Value;
            var batchNo = e.NewValues["BATCH_NO"].ToString();
            var startDate = Convert.ToDateTime(e.NewValues["START_DATE"].ToString());
            var endDate = Convert.ToDateTime(e.NewValues["END_DATE"].ToString());
            var noDays = e.NewValues["NO_OF_DAYS"].ToString();
            var tmpNewBatchId = System.Guid.NewGuid().ToString("N").ToUpper();

            if (await InsertNewBatchDetails(tmpNewBatchId, tempTrainingID, batchNo, startDate, endDate, noDays) == true)
            {
                var tmpActTaken = "SAVE NEW BATCH";
                var tmpActDetails = "Batch No:" + batchNo;
                await InsertBatchLogs(tmpNewBatchId, tempTrainingID, tmpActTaken, tmpActDetails, "");
                gridTrainingBatch.DataBind();
                e.Cancel = true;
                gridTrainingBatch.CancelEdit();
            }

        }

        public async Task<bool> InsertNewBatchDetails(string newBatchID, string trainingID, string batchNo, DateTime startDate, DateTime endDate, string noDays)
        {
            var isSuccess = false;
            try
            {

                using (System.Data.IDbConnection connection = GetConnectionEL_Static())
                    await connection.ExecuteAsync("INSERT INTO TRAINING_BATCHES (BATCH_ID, TRAINING_ID, BATCH_NO, START_DATE, END_DATE, NO_OF_DAYS, ENCODED_BY, ENCODED_BY_NAME) VALUES (:BATCH_ID, :TRAINING_ID, :BATCH_NO, :START_DATE, :END_DATE, :NO_OF_DAYS, :ENCODED_BY, :ENCODED_BY_NAME)", new { BATCH_ID = newBatchID, TRAINING_ID = trainingID, BATCH_NO = batchNo, START_DATE = startDate, END_DATE = endDate, NO_OF_DAYS = noDays, ENCODED_BY = Session["USER_ID"].ToString(), ENCODED_BY_NAME = Session["FULLNAME"].ToString() });
                isSuccess = true;
            }
            catch (Exception ex)
            {
                var tempEx = ex.ToString();
                isSuccess = false;
            }
            return isSuccess;
        }

        protected async void gridTrainingBatch_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            var tempTrainingID = hidTrainingID.Value;
            var batchId = e.Keys[0].ToString();
            var batchNo = e.NewValues["BATCH_NO"].ToString();
            var startDate = Convert.ToDateTime(e.NewValues["START_DATE"].ToString());
            var endDate = Convert.ToDateTime(e.NewValues["END_DATE"].ToString());
            var noDays = e.NewValues["NO_OF_DAYS"].ToString();

            string tmpActTakenDetails = null;

            if (e.OldValues["BATCH_NO"].ToString() != e.NewValues["BATCH_NO"].ToString())
            {
                tmpActTakenDetails += "Batch No. [Old: " + e.OldValues["BATCH_NO"].ToString() + ", New: " + e.NewValues["BATCH_NO"].ToString() + "] ";
            }

            if (e.OldValues["START_DATE"].ToString() != e.NewValues["START_DATE"].ToString())
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "Start Date [Old: " + Convert.ToDateTime(e.OldValues["START_DATE"].ToString()).ToShortDateString() + ", New: " + Convert.ToDateTime(e.NewValues["START_DATE"].ToString()).ToShortDateString() + "] ";
            }

            if (e.OldValues["END_DATE"].ToString() != e.NewValues["END_DATE"].ToString())
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "End Date [Old: " + Convert.ToDateTime(e.OldValues["END_DATE"].ToString()).ToShortDateString() + ", New: " + Convert.ToDateTime(e.NewValues["END_DATE"].ToString()).ToShortDateString() + "] ";
            }

            if (e.OldValues["NO_OF_DAYS"].ToString() != e.NewValues["NO_OF_DAYS"].ToString())
            {
                if (string.IsNullOrEmpty(tmpActTakenDetails) == false) tmpActTakenDetails += ", ";
                tmpActTakenDetails += "No. of Days [Old: " + e.OldValues["NO_OF_DAYS"].ToString() + ", New: " + e.NewValues["NO_OF_DAYS"].ToString() + "] ";
            }


            if (await UpdateBatchDetails(batchId, batchNo, startDate, endDate, noDays) == true)
            {
                var tmpActTaken = "UPDATE BATCH DETAILS";
                var tmpActDetails = tmpActTakenDetails; //"Batch No:" + batchNo;
                await InsertBatchLogs(batchId, tempTrainingID, tmpActTaken, tmpActDetails, "");
                gridTrainingBatch.DataBind();
                e.Cancel = true;
                gridTrainingBatch.CancelEdit();
            }
        }

        public async Task<bool> UpdateBatchDetails(string batchId, string batchNo, DateTime startDate, DateTime endDate, string noDays)
        {
            var isSuccess = false;
            try
            {
                using (System.Data.IDbConnection connection = GetConnectionEL_Static())
                    await connection.ExecuteAsync("UPDATE TRAINING_BATCHES SET BATCH_NO = :BATCH_NO, START_DATE = :START_DATE, END_DATE = :END_DATE, NO_OF_DAYS = :NO_OF_DAYS WHERE BATCH_ID = :BATCH_ID", new { BATCH_NO = batchNo, START_DATE = startDate, END_DATE = endDate, NO_OF_DAYS = noDays, BATCH_ID = batchId });
                isSuccess = true;
            }
            catch (Exception ex)
            {
                var tempEx = ex.ToString();
                isSuccess = false;
            }
            return isSuccess;
        }

        public async Task<bool> InsertBatchLogs(string batchId, string trainingID, string actTaken, string actDetails, string actRemarks)
        {
            var isSuccess = false;
            try
            {
                using (System.Data.IDbConnection connection = GetConnectionEL_Static())
                    await connection.ExecuteAsync("INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)", new { TRAINING_ID = trainingID, ACT_TAKEN_ID = batchId, ACT_TAKEN = actTaken, ACT_DETAILS = actDetails, REMARKS = actRemarks, ACT_BY = Session["USER_ID"].ToString(), ACT_BY_NAME = Session["FULLNAME"].ToString() });
                isSuccess = true;
            }
            catch (Exception ex)
            {
                var tempEx = ex.ToString();
                isSuccess = false;
            }
            return isSuccess;
        }

        //private void SaveNewBatch()
        //{
        //    if (string.IsNullOrEmpty(batchNum.Text) == false)
        //    {
        //        if (savingNewBatchDetails() == true)
        //        {
        //            lblMsgAction.Text = "NEW BATCH DETAILS SUCCESSFULLY SAVED";
        //            actionCallback.Value = "batch_save_success";
        //        }
        //        else
        //        {
        //            lblMsgAction.Text = "ERROR ON SAVING BATCH DETAILS. CONTACT ADMINISTRATOR [4]";
        //            actionCallback.Value = "batch_save_error";
        //        }
        //    }
        //    else
        //    {
        //        lblMsgAction.Text = "FILL REQUIRED DETAIL(S)";
        //        actionCallback.Value = "batch_save_required";
        //        batchNum.Focus();
        //    }
        //}

        //private Boolean savingNewBatchDetails()
        //{
        //    bool tempBool;
        //    using (var conn = eConn.GetConnectionEL())
        //    {
        //        conn.Open();
        //        using (var transaction = conn.BeginTransaction())
        //        {
        //            using (var cmd = conn.CreateCommand())
        //            {
        //                try
        //                {
        //                    var tempSelTrainingID = hidTrainingID.Value;
        //                    if (string.IsNullOrEmpty(hidTrainingID.Value) == false)
        //                    {
        //                        string query1 = "INSERT INTO TRAINING_BATCHES (TRAINING_ID, BATCH_NO, START_DATE, END_DATE, NO_OF_DAYS) VALUES (:TRAINING_ID, :BATCH_NO, :START_DATE, :END_DATE, :NO_OF_DAYS)";
        //                        cmd.Parameters.Clear();
        //                        cmd.CommandText = query1;
        //                        cmd.Parameters.Add("TRAINING_ID", tempSelTrainingID);
        //                        cmd.Parameters.Add("BATCH_NO", batchNum.Text);
        //                        cmd.Parameters.Add("START_DATE", batchStartDate.Text);
        //                        cmd.Parameters.Add("END_DATE", batchEndDate.Text);
        //                        cmd.Parameters.Add("NO_OF_DAYS", batchNumDays.Text);
        //                        cmd.ExecuteNonQuery();

        //                        string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
        //                        cmd.Parameters.Clear();
        //                        cmd.CommandText = queryActTaken;
        //                        cmd.Parameters.Add("TRAINING_ID", tempSelTrainingID);
        //                        cmd.Parameters.Add("ACT_TAKEN", "SAVE NEW BATCH DETAILS");
        //                        cmd.Parameters.Add("ACT_DETAILS", "Batch Number: " + batchNum.Text); ;
        //                        cmd.Parameters.Add("REMARKS", "");
        //                        cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
        //                        cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
        //                        cmd.ExecuteNonQuery();

        //                        transaction.Commit();
        //                        tempBool = true;
        //                    }
        //                    else
        //                    {
        //                        tempBool = false; //null training id
        //                    }

        //                }
        //                catch (Exception ex)
        //                {
        //                    transaction.Rollback();
        //                    tempBool = false; //error while saving
        //                }
        //            }
        //        }
        //        conn.Close();
        //        return tempBool;
        //    }


        //}

        //protected async void GridBatch_DataBinding(object sender, EventArgs e)
        //{
        //    GridBatch.DataSource = await mt.GetBatch_GridLists(hidTrainingID.Value);
        //}

        #endregion

        #region "Attachments"
        protected async void gridAttachments_DataBinding(object sender, EventArgs e)
        {
            gridAttachments.DataSource = await mt.GetAttachments_GridLists(hidTrainingID.Value);
        }

        protected void AddAttachments_FileUploadComplete(object sender, FileUploadCompleteEventArgs e)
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

        private void SaveNewAttachments()
        {
            if (tokenUploadedFiles.Tokens.Count > 0)
            {
                if (savingNewAttachments() == true)
                {
                    lblMsgAction.Text = "NEW ATTACHMENTS SUCCESSFULLY SAVED";
                    actionCallback.Value = "attach_save_success";
                }
                else
                {
                    lblMsgAction.Text = "ERROR ON SAVING ATTACHMENTS. CONTACT ADMINISTRATOR [4]";
                    actionCallback.Value = "attach_save_error";
                }
            }
            else
            {
                lblMsgAction.Text = "INSERT ATTACHMENT(S)";
                actionCallback.Value = "attach_save_required";
            }
        }

        private Boolean savingNewAttachments()
        {
            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var tempSelTrainingID = hidTrainingID.Value;
                            
                            if (string.IsNullOrEmpty(tempSelTrainingID) == false)
                            {
                                string concatFilenames = null;
                                foreach (string fileName in tokenUploadedFiles.Tokens)
                                {
                                    string origFilename = fileName;
                                    string tempFilename = origFilename.Replace(',', ' ');

                                    string nameBytes = ("ADD_ATTACHMENT_BYTES" + tempFilename);
                                    string nameName = ("ADD_ATTACHMENT_NAME" + tempFilename);
                                    string nameType = ("ADD_ATTACHMENT_TYPE" + tempFilename);

                                    concatFilenames += tempFilename + ",";

                                    string queryAttach = "INSERT INTO TRAINING_ATTACHMENTS(TRAINING_ID, ATTACHMENT, ATTACHMENT_NAME, ATTACHMENT_TYPE, ENCODED_BY, ENCODED_BY_NAME, DOC_ACCESS_GROUP) VALUES (:TRAINING_ID, :ATTACHMENT, :ATTACHMENT_NAME, :ATTACHMENT_TYPE, :ENCODED_BY, :ENCODED_BY_NAME, :DOC_ACCESS_GROUP)";
                                    cmd.Parameters.Clear();
                                    cmd.CommandText = queryAttach;
                                    cmd.Parameters.Add("TRAINING_ID", tempSelTrainingID);
                                    cmd.Parameters.Add("ATTACHMENT", OracleDbType.Blob).Value = Session[nameBytes];
                                    cmd.Parameters.Add("ATTACHMENT_NAME", OracleDbType.NVarchar2).Value = Session[nameName];
                                    cmd.Parameters.Add("ATTACHMENT_TYPE", OracleDbType.NVarchar2).Value = Session[nameType];
                                    cmd.Parameters.Add("ENCODED_BY", Session["USER_ID"].ToString());
                                    cmd.Parameters.Add("ENCODED_BY_NAME", Session["FULLNAME"].ToString());
                                    cmd.Parameters.Add("DOC_ACCESS_GROUP", cmbAttachmentGrp.Value);
                                    cmd.ExecuteNonQuery();
                                }

                                var tokenCnt = tokenUploadedFiles.Tokens.Count.ToString();
                                string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryActTaken;
                                cmd.Parameters.Add("TRAINING_ID", tempSelTrainingID);
                                cmd.Parameters.Add("ACT_TAKEN", "SAVE NEW ATTACHMENTS");
                                cmd.Parameters.Add("ACT_DETAILS", "Total: " + tokenCnt + " | Filenames: [" + concatFilenames + "]"); ;
                                cmd.Parameters.Add("REMARKS", "");
                                cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();

                                transaction.Commit();
                                tempBool = true;
                            }
                            else
                            {
                                tempBool = false; //null training id
                            }

                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false; //error while saving
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }


        }

        private void RemoveAttachment()
        {
            if (RemovingAttachment() == true)
            {
                lblMsgAction.Text = "ATTACHMENT SUCCESSFULLY REMOVED";
                actionCallback.Value = "attach_delete_success";
            }
            else
            {
                lblMsgAction.Text = "ERROR ON DELETING ATTACHMENT. CONTACT ADMINISTRATOR [4.1]";
                actionCallback.Value = "attach_delete_error";
            }
        }

        private Boolean RemovingAttachment()
        {
            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            var tempSelTrainingID = hidTrainingID.Value;
                            if (string.IsNullOrEmpty(tempSelTrainingID) == false)
                            {

                                //UPDATE ATTACHMENT
                                //string query1 = "UPDATE TRAINING_ATTACHMENTS SET STATUS=0, UP_BY_USER_ID = :UP_BY_USER_ID, UP_BY_FULLNAME = :UP_BY_FULLNAME, UP_DATE = :UP_DATE WHERE ID = :ID";
                                //cmd.Parameters.Clear();
                                //cmd.CommandText = query1;
                                //cmd.Parameters.Add("UP_BY_USER_ID", Session["USER_ID"].ToString());
                                //cmd.Parameters.Add("UP_BY_FULLNAME", Session["FULLNAME"].ToString());
                                //cmd.Parameters.Add("UP_DATE", DateTime.Now);
                                //cmd.Parameters.Add("ID", hidSelRemoveAttachId.Value);
                                //cmd.ExecuteNonQuery();
                                string tmpSelectedAttachmentRemoveID = hidSelRemoveAttachId.Value;
                                string query1 = "UPDATE TRAINING_ATTACHMENTS SET IS_DELETED=1 WHERE ID = :ID";
                                cmd.Parameters.Clear();
                                cmd.CommandText = query1;
                                cmd.Parameters.Add("ID", tmpSelectedAttachmentRemoveID);
                                cmd.ExecuteNonQuery();

                                string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
                                cmd.Parameters.Clear();
                                cmd.CommandText = queryActTaken;
                                cmd.Parameters.Add("TRAINING_ID", tempSelTrainingID);
                                cmd.Parameters.Add("ACT_TAKEN_ID", hidSelRemoveAttachId.Value);
                                cmd.Parameters.Add("ACT_TAKEN", "ATTACHMENT REMOVED");
                                cmd.Parameters.Add("ACT_DETAILS", "Attachment: " + hidSelRemoveAttachFilename.Value); ;
                                cmd.Parameters.Add("REMARKS", "");
                                cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
                                cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
                                cmd.ExecuteNonQuery();

                                transaction.Commit();
                                tempBool = true;
                            }
                            else
                            {
                                tempBool = false; //null training id
                            }

                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            tempBool = false; //error while saving
                        }
                    }
                }
                conn.Close();
                return tempBool;
            }
        }

        #endregion

        #region "Participants"
        protected async void gridParticipants_DataBinding(object sender, EventArgs e)
        {
            gridParticipants.DataSource = await mt.GetParticipants_GridLists(hidTrainingID.Value);
        }

        private void SaveNewParticipants()
        {
            if (tokenAddParticipants.Tokens.Count > 0)
            {
                if (SavingNewParticipants(hidTrainingID.Value) == true)
                {
                    lblMsgAction.Text = "NEW PARTICIPANTS SUCCESSFULLY SAVED";
                    actionCallback.Value = "participants_save_success";
                }
                else
                {
                    actionCallback.Value = "participants_save_error";
                }
            }
            else
            {
                actionCallback.Value = "participants_save_required";
            }
        }

        private Boolean SavingNewParticipants(string trainingId)
        {
            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            string concatNames = null;
                            string str = tokenAddParticipants.Value.ToString();
                            if (string.IsNullOrEmpty(str) == false)
                            {
                                string[] tokenValues = str.Split(',');
                                int tknValCnt = 0;
                                foreach (string tknVal in tokenValues)
                                {
                                    string tmpParticipantUserID = tknVal;
                                    string tmpParticipantFullname = tokenAddParticipants.Tokens[tknValCnt].ToString();

                                    concatNames += tmpParticipantFullname + ",";

                                    string tempCheck_Record_Id = mt.sinQuery("SELECT ID FROM TRAINING_PARTICIPANTS WHERE TRAINING_ID ='" + trainingId + "' AND USER_ID='" + tmpParticipantUserID + "'");
                                    if (string.IsNullOrEmpty(tempCheck_Record_Id) == true)
                                    {
                                        //ADD PARTICIPANTS(S)
                                        String querySaveParticipants = "INSERT INTO TRAINING_PARTICIPANTS (TRAINING_ID, USER_ID, PARTICIPANT_NAME, ENCODED_BY, ENCODED_BY_NAME) VALUES (:TRAINING_ID, :USER_ID, :PARTICIPANT_NAME, :ENCODED_BY, :ENCODED_BY_NAME)";
                                        cmd.Parameters.Clear();
                                        cmd.CommandText = querySaveParticipants;
                                        cmd.Parameters.Add("TRAINING_ID", trainingId);
                                        cmd.Parameters.Add("USER_ID", tmpParticipantUserID);
                                        cmd.Parameters.Add("PARTICIPANT_NAME", tmpParticipantFullname);
                                        cmd.Parameters.Add("ENCODED_BY", Session["USER_ID"].ToString());
                                        cmd.Parameters.Add("ENCODED_BY_NAME", Session["FULLNAME"].ToString());
                                        cmd.ExecuteNonQuery();
                                    }
                                    else
                                    {
                                        String query1 = "UPDATE TRAINING_PARTICIPANTS SET IS_DELETED='0' WHERE ID = :ID";
                                        cmd.Parameters.Clear();
                                        cmd.CommandText = query1;
                                        cmd.Parameters.Add("ID", tempCheck_Record_Id);
                                        cmd.ExecuteNonQuery();
                                    }

                                    tknValCnt += 1;
                                }
                            }

                            //SAVE ACTION LOGS
                            string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryActTaken;
                            cmd.Parameters.Add("TRAINING_ID", trainingId);
                            cmd.Parameters.Add("ACT_TAKEN", "SAVE NEW PARTICIPANTS");
                            cmd.Parameters.Add("ACT_DETAILS", "Total: " + tokenAddParticipants.Tokens.Count().ToString() + " | Participants: [" + concatNames +"]"); ;
                            cmd.Parameters.Add("REMARKS", "");
                            cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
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

        private void RemoveParticipant()
        {
            if (RemovingParticipant(hidTrainingID.Value, hidSelParticipantId.Value) == true)
            {
                lblMsgAction.Text = "PARTICIPANT [" + hidSelParticipantName.Value + "] SUCCESSFULLY REMOVED";
                actionCallback.Value = "participant_remove_success";
            }
            else
            {
                actionCallback.Value = "participant_remove_error";
            }
        }

        private Boolean RemovingParticipant(string trainingId, string participantId)
        {
            bool tempBool;
            using (var conn = eConn.GetConnectionEL())
            {
                conn.Open();
                using (var transaction = conn.BeginTransaction())
                {
                    using (var cmd = conn.CreateCommand())
                    {
                        try
                        {
                            String query1 = "UPDATE TRAINING_PARTICIPANTS SET IS_DELETED='1' WHERE ID = :ID";
                            cmd.Parameters.Clear();
                            cmd.CommandText = query1;
                            cmd.Parameters.Add("ID", participantId);
                            cmd.ExecuteNonQuery();

                            //SAVE ACTION LOGS
                            string queryActTaken = "INSERT INTO ELEARNING_ACTIONS (TRAINING_ID, ACT_TAKEN_ID, ACT_TAKEN, ACT_DETAILS, REMARKS, ACT_BY, ACT_BY_NAME) VALUES (:TRAINING_ID, :ACT_TAKEN_ID, :ACT_TAKEN, :ACT_DETAILS, :REMARKS, :ACT_BY, :ACT_BY_NAME)";
                            cmd.Parameters.Clear();
                            cmd.CommandText = queryActTaken;
                            cmd.Parameters.Add("TRAINING_ID", trainingId);
                            cmd.Parameters.Add("ACT_TAKEN_ID", participantId);
                            cmd.Parameters.Add("ACT_TAKEN", "REMOVE PARTICIPANT");
                            cmd.Parameters.Add("ACT_DETAILS", "Participant: " + hidSelParticipantName.Value); ;
                            cmd.Parameters.Add("REMARKS", "");
                            cmd.Parameters.Add("ACT_BY", Session["USER_ID"].ToString());
                            cmd.Parameters.Add("ACT_BY_NAME", Session["FULLNAME"].ToString());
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
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Oracle.ManagedDataAccess.Client;
using System.Configuration;
using DevExpress.Web;

namespace BIIS_PORTAL.msrs
{
    public partial class view_pou : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try{
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    string dbCommandString = "SELECT A.*, B.UNIT_NAME FROM UNIT_ASSIGNMENT A INNER JOIN UNIT_TABLE B ON A.UNIT_ID = B.UNIT_ID WHERE A.EMP_ID = :EMP_ID";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("EMP_ID", Session["USER_ID"].ToString());

                        dbConnect.Open();
                        using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                        {
                            if (dbReader.Read())
                            {
                                Session["POU_PORT"] = dbReader[2].ToString();
                                Session["POU_NAME"] = dbReader[3].ToString();
                            }
                        }
                        dbConnect.Close();
                    }
                }
                sql_request_main.SelectParameters["POU_PORT"].DefaultValue = Session["POU_PORT"].ToString();
                sql_unit_table.SelectParameters["UNIT_ID"].DefaultValue = Session["POU_PORT"].ToString();

                if (Session["POU_PORT"].ToString() == "5")
                {
                    Session["NAIA_PORT"] = "NAIA1";
                }
                else if (Session["POU_PORT"].ToString() == "6")
                {
                    Session["NAIA_PORT"] = "NAIA2";
                }
                else if (Session["POU_PORT"].ToString() == "7")
                {
                    Session["NAIA_PORT"] = "NAIA3";
                }
            }
            catch (Exception ee)
            {
                Response.Redirect("~/default.aspx", true);
            }
       
        }
        protected void cb_submit_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO REQUEST_MAIN(REQUEST_ID, RECEIVER_ID, RECEIVER_NAME, DATETIME_RECEIVED, REQUESTER_NAME, REQUESTER_OFFICE, OFFICE_LOCAL_NO, REQUEST_METHOD_ID, CONCERN_TYPE_ID, CONCERN_DETAILS, DATETIME_ASSIGNED_U, ASSISTANT_UNIT, UNIT_NAME, EMP_ID, FULLNAME, TICKET_STATUS_ID) VALUES(:REQUEST_ID, :RECEIVER_ID, :RECEIVER_NAME, :DATETIME_RECEIVED, :REQUESTER_NAME, :REQUESTER_OFFICE, :OFFICE_LOCAL_NO, :REQUEST_METHOD_ID, :CONCERN_TYPE_ID, :CONCERN_DETAILS, :DATETIME_ASSIGNED_U, :ASSISTANT_UNIT, :UNIT_NAME, :EMP_ID, :FULLNAME, :TICKET_STATUS_ID)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("REQUEST_ID", getNewID());
                    dbCommand.Parameters.Add("RECEIVER_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("RECEIVER_NAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("DATETIME_RECEIVED", DateTime.Now);
                    dbCommand.Parameters.Add("REQUESTER_NAME", tb_concerned_name.Text);
                    dbCommand.Parameters.Add("REQUESTER_OFFICE", Session["NAIA_PORT"]);
                    dbCommand.Parameters.Add("OFFICE_LOCAL_NO", tb_local_no.Text);
                    dbCommand.Parameters.Add("REQUEST_METHOD_ID", cmb_contact_type.Value);
                    dbCommand.Parameters.Add("CONCERN_TYPE_ID", cmb_concern_type.Value);
                    dbCommand.Parameters.Add("CONCERN_DETAILS", mm_concern_details.Text);
                    dbCommand.Parameters.Add("DATETIME_ASSIGNED_U", DateTime.Now);
                    dbCommand.Parameters.Add("ASSISTANT_UNIT", Session["POU_PORT"].ToString());
                    dbCommand.Parameters.Add("UNIT_NAME", Session["POU_NAME"].ToString());
                    dbCommand.Parameters.Add("EMP_ID", cmb_unit.Value);
                    dbCommand.Parameters.Add("FULLNAME", cmb_unit.Text);
                    dbCommand.Parameters.Add("TICKET_STATUS_ID", "2");

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        private string getNewID()
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("yyyyMMdd");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT max(REQUEST_ID) FROM REQUEST_MAIN WHERE REQUEST_ID LIKE :REQUEST_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("REQUEST_ID", string.Format("{0}{1}", dateForID, '%'));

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

        protected void gv_request_list_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gv_request_list.VisibleRowCount > 0)
            {
                if (string.Compare(e.GetValue("TICKET_STATUS_ID").ToString(), "5") == 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#f00");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff9f9");
                }
                else if (string.Compare(e.GetValue("TICKET_STATUS_ID").ToString(), "6") == 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#c1c1c1");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9f9f9");
                }
            }
        }

        protected void gv_request_list_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {

            ASPxTextBox tbid = (ASPxTextBox)gv_request_list.FindEditFormTemplateControl("etb_request_id");
            ASPxRoundPanel rpm = (ASPxRoundPanel)gv_request_list.FindEditFormTemplateControl("erp_main");
            ASPxFormLayout flm = (ASPxFormLayout)rpm.FindControl("efl_main");
            ASPxComboBox cmb = (ASPxComboBox)flm.FindControl("ecmb_unit_name");

            ASPxRoundPanel rpc = (ASPxRoundPanel)gv_request_list.FindEditFormTemplateControl("erp_client");
            ASPxFormLayout flc = (ASPxFormLayout)rpc.FindControl("fl_client");

            ASPxRadioButtonList rbl1 = (ASPxRadioButtonList)flc.FindControl("erbl_workmanship");
            ASPxRadioButtonList rbl2 = (ASPxRadioButtonList)flc.FindControl("erbl_cleanliness");
            ASPxRadioButtonList rbl3 = (ASPxRadioButtonList)flc.FindControl("erbl_response_time");
            ASPxRadioButtonList rbl4 = (ASPxRadioButtonList)flc.FindControl("erbl_courtesy");
            ASPxTextBox tb1 = (ASPxTextBox)flc.FindControl("etb_feedback_by");
            ASPxMemo tb2 = (ASPxMemo)flc.FindControl("etb_suggestions");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                if (tb_btn_click.Text == "Close")
                {
                    e.NewValues["DATETIME_ASSIGNED_U"] = e.OldValues["DATETIME_ASSIGNED_U"];
                    e.NewValues["EMP_ID"] = e.OldValues["EMP_ID"];
                    e.NewValues["FULLNAME"] = e.OldValues["FULLNAME"];

                    e.NewValues["DATETIME_CLOSED"] = DateTime.Now;

                    e.NewValues["WORKMANSHIP"] = rbl1.Value;
                    e.NewValues["CLEANLINESS"] = rbl2.Value;
                    e.NewValues["RESPONSE_TIME"] = rbl3.Value;
                    e.NewValues["COURTESY"] = rbl4.Value;
                    e.NewValues["FEEDBACK_BY"] = tb1.Value;
                    e.NewValues["SUGGESTIONS"] = tb2.Value;

                    e.NewValues["TICKET_STATUS_ID"] = "4";
                    e.NewValues["REQUEST_ID"] = tbid.Text;
                }
                else if (tb_btn_click.Text == "Update")
                {
                    if (cmb.SelectedIndex != -1)
                    {
                        e.NewValues["DATETIME_ASSIGNED_U"] = DateTime.Now;
                        e.NewValues["EMP_ID"] = cmb.Value;
                        e.NewValues["FULLNAME"] = cmb.Text;

                        e.NewValues["DATETIME_CLOSED"] = e.OldValues["DATETIME_CLOSED"];

                        e.NewValues["WORKMANSHIP"] = e.OldValues["WORKMANSHIP"];
                        e.NewValues["CLEANLINESS"] = e.OldValues["CLEANLINESS"];
                        e.NewValues["RESPONSE_TIME"] = e.OldValues["RESPONSE_TIME"];
                        e.NewValues["COURTESY"] = e.OldValues["COURTESY"];
                        e.NewValues["FEEDBACK_BY"] = e.OldValues["FEEDBACK_BY"];
                        e.NewValues["SUGGESTIONS"] = e.OldValues["SUGGESTIONS"];

                        e.NewValues["TICKET_STATUS_ID"] = "1";
                        e.NewValues["REQUEST_ID"] = tbid.Text;
                    }
                }
            }
        }

        private void change_emp_stat(string emp_stat, string emp_id)
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "UPDATE UNIT_EMP_LIST SET STATUS = :STATUS WHERE EMP_ID = :EMP_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("STATUS", emp_stat); //1 or 2
                    dbCommand.Parameters.Add("EMP_ID", emp_id);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void gv_employee_main_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (e.NewValues["STATUS"].ToString() == "AVAILABLE")
            {
                e.NewValues["STATUS"] = "1";
            }
            else if (e.NewValues["STATUS"].ToString() == "ON SERVICE")
            {
                e.NewValues["STATUS"] = "2";
            }
        }

        protected void cbp_print_Callback(object sender, CallbackEventArgsBase e)
        {
            ASPxRoundPanel rp = (ASPxRoundPanel)gv_request_list.FindEditFormTemplateControl("erp_main");
            ASPxTextBox tbid = (ASPxTextBox)gv_request_list.FindEditFormTemplateControl("etb_request_id");
            ASPxTextBox tbrecby = (ASPxTextBox)gv_request_list.FindEditFormTemplateControl("etb_receiver_name");

            ASPxFormLayout fl = (ASPxFormLayout)rp.FindControl("efl_main");

            ASPxTextBox tbdate = (ASPxTextBox)fl.FindControl("etb_date_requested");
            ASPxTextBox tboffice = (ASPxTextBox)fl.FindControl("etb_requester_office");
            ASPxTextBox tbreqby = (ASPxTextBox)fl.FindControl("etb_concerned_name");
            ASPxTextBox tbmethod = (ASPxTextBox)fl.FindControl("etb_contact_type");
            ASPxTextBox tbcontype = (ASPxTextBox)fl.FindControl("etb_concern_type");
            ASPxComboBox tbassigned = (ASPxComboBox)fl.FindControl("ecmb_unit_name");
            ASPxMemo mmMemo = (ASPxMemo)fl.FindControl("emm_details");

            Session["MSR_ID"] = tbid.Text;
            Session["MSR_DATEREQUEST"] = tbdate.Text;
            Session["MSR_REQUESTOFF"] = tboffice.Text;
            Session["MSR_REQUESTBY"] = tbreqby.Text;
            Session["MSR_CONTTYPE"] = tbmethod.Text;
            Session["MSR_RECEIVEBY"] = tbrecby.Text;
            Session["MSR_CONCTYPE"] = tbcontype.Text;
            Session["MSR_ASSIGNED"] = tbassigned.Text;
            Session["MSR_DETAILS"] = mmMemo.Text;
        }

        protected void gv_request_logs_BeforePerformDataSelect(object sender, EventArgs e)
        {
            ASPxTextBox tbid = (ASPxTextBox)gv_request_list.FindEditFormTemplateControl("etb_request_id");
            Session["S_REQUEST_ID"] = tbid.Text;
        }
    }
}
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv2
{
    public partial class manage_request_pou : System.Web.UI.Page
    {
        string unitid = null;
        string unitname = null;
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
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
                                unitid = dbReader[2].ToString();
                                unitname = dbReader[3].ToString();
                            }
                        }
                        dbConnect.Close();
                    }
                }

                sqlunitlist.SelectParameters["UNIT_ID"].DefaultValue = unitid;
                sqlrequestlist.SelectParameters["UNIT_ID"].DefaultValue = unitid;
            }
            catch (Exception ee)
            {
                Response.Redirect("~/default.aspx", true);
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

        private string insertip(string ipaddress)
        {
            if (ipaddress == "0.0.0.0")
            {
                return "N/A";
            }
            else
            {
                return ipaddress;
            }
        }



        protected void cbnew_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "INSERT INTO REQUEST_MAIN(REQUEST_ID, RECEIVER_ID, RECEIVER_NAME, DATETIME_RECEIVED, REQUESTER_NAME, REQUESTER_OFFICE, OFFICE_LOCAL_NO, REQUEST_METHOD_ID, CONCERN_TYPE_ID, CONCERN_DETAILS, DATETIME_ASSIGNED_U, ASSISTANT_UNIT, UNIT_NAME, EMP_ID, FULLNAME, DATETIME_ASSIGNED, ASSIGNED_BY_ID, ASSIGNED_BY_NAME, TICKET_STATUS_ID, WORKSTATION_DETAILS) VALUES(:REQUEST_ID, :RECEIVER_ID, :RECEIVER_NAME, :DATETIME_RECEIVED, :REQUESTER_NAME, :REQUESTER_OFFICE, :OFFICE_LOCAL_NO, :REQUEST_METHOD_ID, :CONCERN_TYPE_ID, :CONCERN_DETAILS, :DATETIME_ASSIGNED_U, :ASSISTANT_UNIT, :UNIT_NAME, :EMP_ID, :FULLNAME, :DATETIME_ASSIGNED, :ASSIGNED_BY_ID, :ASSIGNED_BY_NAME, :TICKET_STATUS_ID, :WORKSTATION_DETAILS)";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("REQUEST_ID", getNewID());
                    dbCommand.Parameters.Add("RECEIVER_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("RECEIVER_NAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("DATETIME_RECEIVED", DateTime.Now);
                    dbCommand.Parameters.Add("REQUESTER_NAME", tb_concerned_name.Text);
                    dbCommand.Parameters.Add("REQUESTER_OFFICE", cmb_office.Text);
                    dbCommand.Parameters.Add("OFFICE_LOCAL_NO", tb_local_no.Text);
                    dbCommand.Parameters.Add("REQUEST_METHOD_ID", cmb_contact_type.Value);
                    dbCommand.Parameters.Add("CONCERN_TYPE_ID", cmb_concern_type.Value);
                    dbCommand.Parameters.Add("CONCERN_DETAILS", mm_concern_details.Text);
                    dbCommand.Parameters.Add("DATETIME_ASSIGNED_U", DateTime.Now);
                    dbCommand.Parameters.Add("ASSISTANT_UNIT", unitid);
                    dbCommand.Parameters.Add("UNIT_NAME", unitname);
                    dbCommand.Parameters.Add("EMP_ID", cmb_unit.Value);
                    dbCommand.Parameters.Add("FULLNAME", cmb_unit.Text);
                    dbCommand.Parameters.Add("DATETIME_ASSIGNED", DateTime.Now);
                    dbCommand.Parameters.Add("ASSIGNED_BY_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("ASSIGNED_BY_NAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("TICKET_STATUS_ID", "3");
                    dbCommand.Parameters.Add("WORKSTATION_DETAILS", insertip(tb_ip_address.Text));

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void cbclose_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            if (tbstatus.Text != "7")
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    string dbCommandString = "UPDATE REQUEST_MAIN SET DATETIME_CLOSED = :DATETIME_CLOSED, TICKET_STATUS_ID = :TICKET_STATUS_ID, WORKMANSHIP = :WORKMANSHIP, CLEANLINESS = :CLEANLINESS, RESPONSE_TIME = :RESPONSE_TIME, COURTESY = :COURTESY, FEEDBACK_BY = :FEEDBACK_BY, SUGGESTIONS = :SUGGESTIONS, CLOSED_BY_ID = :CLOSED_BY_ID, CLOSED_BY_NAME = :CLOSED_BY_NAME WHERE REQUEST_ID = :REQUEST_ID";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("DATETIME_CLOSED", DateTime.Now);
                        dbCommand.Parameters.Add("TICKET_STATUS_ID", '4');
                        dbCommand.Parameters.Add("WORKMANSHIP", rblworkmanship.Value);
                        dbCommand.Parameters.Add("CLEANLINESS", rblcleanliness.Value);
                        dbCommand.Parameters.Add("RESPONSE_TIME", rblresponsetime.Value);
                        dbCommand.Parameters.Add("COURTESY", rblcourtesy.Value);
                        dbCommand.Parameters.Add("FEEDBACK_BY", etb_feedback_by.Text);
                        dbCommand.Parameters.Add("SUGGESTIONS", etb_suggestions.Text);
                        dbCommand.Parameters.Add("CLOSED_BY_ID", Session["USER_ID"]);
                        dbCommand.Parameters.Add("CLOSED_BY_NAME", Session["FULLNAME"]);
                        dbCommand.Parameters.Add("REQUEST_ID", tbid.Text);

                        dbConnect.Open();
                        dbCommand.ExecuteNonQuery();
                        dbConnect.Close();
                    }
                }
            }
            else
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    string dbCommandString = "UPDATE REQUEST_MAIN SET TICKET_STATUS_ID = :TICKET_STATUS_ID, WORKMANSHIP = :WORKMANSHIP, CLEANLINESS = :CLEANLINESS, RESPONSE_TIME = :RESPONSE_TIME, COURTESY = :COURTESY, FEEDBACK_BY = :FEEDBACK_BY, SUGGESTIONS = :SUGGESTIONS, CLOSED_BY_ID = :CLOSED_BY_ID, CLOSED_BY_NAME = :CLOSED_BY_NAME WHERE REQUEST_ID = :REQUEST_ID";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("TICKET_STATUS_ID", '4');
                        dbCommand.Parameters.Add("WORKMANSHIP", rblworkmanship.Value);
                        dbCommand.Parameters.Add("CLEANLINESS", rblcleanliness.Value);
                        dbCommand.Parameters.Add("RESPONSE_TIME", rblresponsetime.Value);
                        dbCommand.Parameters.Add("COURTESY", rblcourtesy.Value);
                        dbCommand.Parameters.Add("FEEDBACK_BY", etb_feedback_by.Text);
                        dbCommand.Parameters.Add("SUGGESTIONS", etb_suggestions.Text);
                        dbCommand.Parameters.Add("CLOSED_BY_ID", Session["USER_ID"]);
                        dbCommand.Parameters.Add("CLOSED_BY_NAME", Session["FULLNAME"]);
                        dbCommand.Parameters.Add("REQUEST_ID", tbid.Text);

                        dbConnect.Open();
                        dbCommand.ExecuteNonQuery();
                        dbConnect.Close();
                    }
                }
            }
        }

        protected void cbp_print_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            //Session["msrs_id"] = tbid.Text;
            //Session["MSR_CONTTYPE"] = tbthrough.Text;
            //Session["MSR_DATEREQUEST"] = lbldtreq.Text;
            //Session["MSR_REQUESTOFF"] = lbloffice.Text;
            //Session["MSR_REQUESTBY"] = lblrequester.Text;
            //Session["MSR_RECEIVEBY"] = lblencoder.Text;
            //Session["MSR_CONCTYPE"] = lblconcern.Text;
            //Session["MSR_ASSIGNED"] = lblpersonnel.Text;
            //Session["MSR_DETAILS"] = lbldetails.Text;
        }

        protected void cbcancel_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "UPDATE REQUEST_MAIN SET DATETIME_CLOSED = :DATETIME_CLOSED, TICKET_STATUS_ID = :TICKET_STATUS_ID, CANCEL_REASON = :CANCEL_REASON, CANCELLED_BY_ID = :CANCELLED_BY_ID, CANCELLED_BY_NAME = :CANCELLED_BY_NAME WHERE REQUEST_ID = :REQUEST_ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("DATETIME_CLOSED", DateTime.Now);
                    dbCommand.Parameters.Add("TICKET_STATUS_ID", '6');
                    dbCommand.Parameters.Add("CANCEL_REASON", tbcancel.Text);
                    dbCommand.Parameters.Add("CANCELLED_BY_ID", Session["USER_ID"]);
                    dbCommand.Parameters.Add("CANCELLED_BY_NAME", Session["FULLNAME"]);
                    dbCommand.Parameters.Add("REQUEST_ID", tbid.Text);

                    dbConnect.Open();
                    dbCommand.ExecuteNonQuery();
                    dbConnect.Close();
                }
            }
        }

        protected void gv_request_list_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gv_request_list.VisibleRowCount > 0)
            {
                if (string.Compare(e.GetValue("TICKET_STATUS_ID").ToString(), "2") == 0 || string.Compare(e.GetValue("TICKET_STATUS_ID").ToString(), "3") == 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00a700");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9fff8");
                }
                else if (string.Compare(e.GetValue("TICKET_STATUS_ID").ToString(), "7") == 0)
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#c1c1c1");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9f9f9");
                }
            }
        }
    }
}
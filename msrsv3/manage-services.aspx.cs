using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.msrsv3
{
    public partial class manage_services : System.Web.UI.Page
    {
        string unitid = null;
        string canmanage = null;
        string canclose = null;
        string ismain = null;

        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    string dbCommandString = "SELECT A.UNIT_ID, A.CAN_MANAGE_TICKET, A.CAN_CLOSE_TICKET, B.IS_MAIN_OFFICE FROM N_LKP_EMP_LIST A INNER JOIN N_LKP_UNITS B ON A.UNIT_ID = B.ID WHERE EMP_ID = :EMP_ID AND A.IS_USED = 1";
                    using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                    {
                        dbCommand.Parameters.Add("EMP_ID", Session["USER_ID"]);

                        dbConnect.Open();
                        using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                        {
                            if (dbReader.Read())
                            {
                                unitid = dbReader[0].ToString();
                                hfselectedid["unit"] = dbReader[0].ToString();
                                canmanage = dbReader[1].ToString();
                                canclose = dbReader[2].ToString();
                                ismain = dbReader[3].ToString();
                            }
                        }
                        dbConnect.Close();
                    }
                }

                string mainselectcommand = "SELECT A.ID, B.FULLNAME AS ENCODED_BY, A.REQ_BY_NAME, C.CLUSTER_NAME, D.NAME, A.DATETIME_SERVICED, E.FULLNAME AS PERSONNEL_ASSIGNED, A.DATETIME_ENCODED, E.NAME AS REQ_THRU, A.REQ_BY_NO, F.NAME AS ISSUE, G.NAME AS CONCERN, H.NAME AS SYSTEM, A.WORKSTATION, A.DETAILS, A.STATUS, A.UNIT_ID FROM N_REQUEST_MAIN A INNER JOIN BI_ASIS.EMP_INFO B ON A.ENCODED_BY_ID = B.USER_ID INNER JOIN BI_ASIS.DIVISION_CLUSTER C ON A.REQ_BY_OFFICE_ID = C.ID INNER JOIN N_LKP_UNITS D ON A.UNIT_ID = D.ID INNER JOIN N_LKP_CONTACT_METHOD E ON A.REQ_THRU_ID = E.ID INNER JOIN N_LKP_CONCERN_MAIN F ON A.ISSUE_ID = F.ID INNER JOIN N_LKP_CONCERN_SUB G ON A.CONCERN_ID = G.ID LEFT OUTER JOIN N_LKP_SYSTEMS H ON A.SYSTEM_ID = H.ID LEFT OUTER JOIN (SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO UNION SELECT EMP_ID AS USER_ID, TO_CHAR(EMP_FULLNAME) AS FULLNAME FROM UNIT_EMP_LIST) E ON A.EMP_ID = E.USER_ID WHERE D.IS_MAIN_OFFICE = '4919C4EB1C6F4E1487432D87D1E0ED20' AND A.STATUS < 3";
                string subselectcommand = String.Format("SELECT A.ID, B.FULLNAME AS ENCODED_BY, A.REQ_BY_NAME, C.CLUSTER_NAME, D.NAME, A.DATETIME_SERVICED, E.FULLNAME AS PERSONNEL_ASSIGNED, A.DATETIME_ENCODED, E.NAME AS REQ_THRU, A.REQ_BY_NO, F.NAME AS ISSUE, G.NAME AS CONCERN, H.NAME AS SYSTEM, A.WORKSTATION, A.DETAILS, A.STATUS, A.UNIT_ID FROM N_REQUEST_MAIN A INNER JOIN BI_ASIS.EMP_INFO B ON A.ENCODED_BY_ID = B.USER_ID INNER JOIN BI_ASIS.DIVISION_CLUSTER C ON A.REQ_BY_OFFICE_ID = C.ID INNER JOIN N_LKP_UNITS D ON A.UNIT_ID = D.ID INNER JOIN N_LKP_CONTACT_METHOD E ON A.REQ_THRU_ID = E.ID INNER JOIN N_LKP_CONCERN_MAIN F ON A.ISSUE_ID = F.ID INNER JOIN N_LKP_CONCERN_SUB G ON A.CONCERN_ID = G.ID LEFT OUTER JOIN N_LKP_SYSTEMS H ON A.SYSTEM_ID = H.ID LEFT OUTER JOIN (SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO UNION SELECT EMP_ID AS USER_ID, TO_CHAR(EMP_FULLNAME) AS FULLNAME FROM UNIT_EMP_LIST) E ON A.EMP_ID = E.USER_ID WHERE A.UNIT_ID = '{0}' AND  A.STATUS < 3", unitid);
                string subselectcommand2 = String.Format("SELECT A.ID, B.FULLNAME AS ENCODED_BY, A.REQ_BY_NAME, C.CLUSTER_NAME, D.NAME, A.DATETIME_SERVICED, E.FULLNAME AS PERSONNEL_ASSIGNED, A.DATETIME_ENCODED, E.NAME AS REQ_THRU, A.REQ_BY_NO, F.NAME AS ISSUE, G.NAME AS CONCERN, H.NAME AS SYSTEM, A.WORKSTATION, A.DETAILS, A.STATUS, A.UNIT_ID FROM N_REQUEST_MAIN A INNER JOIN BI_ASIS.EMP_INFO B ON A.ENCODED_BY_ID = B.USER_ID INNER JOIN BI_ASIS.DIVISION_CLUSTER C ON A.REQ_BY_OFFICE_ID = C.ID INNER JOIN N_LKP_UNITS D ON A.UNIT_ID = D.ID INNER JOIN N_LKP_CONTACT_METHOD E ON A.REQ_THRU_ID = E.ID INNER JOIN N_LKP_CONCERN_MAIN F ON A.ISSUE_ID = F.ID INNER JOIN N_LKP_CONCERN_SUB G ON A.CONCERN_ID = G.ID LEFT OUTER JOIN N_LKP_SYSTEMS H ON A.SYSTEM_ID = H.ID LEFT OUTER JOIN (SELECT USER_ID, FULLNAME FROM BI_ASIS.EMP_INFO UNION SELECT EMP_ID AS USER_ID, TO_CHAR(EMP_FULLNAME) AS FULLNAME FROM UNIT_EMP_LIST) E ON A.EMP_ID = E.USER_ID WHERE A.UNIT_ID = '{0}' AND  A.STATUS < 2", unitid);

                string mainunitselectcommand = "SELECT ID, NAME ||(CASE WHEN ABBRE IS NOT NULL THEN ' (' || ABBRE || ')' END) AS NAME FROM N_LKP_UNITS WHERE IS_MAIN_OFFICE = '4919C4EB1C6F4E1487432D87D1E0ED20' AND IS_USED = 1 ORDER BY NAME ASC";
                string subunitselectcommand = String.Format("SELECT ID, NAME ||(CASE WHEN ABBRE IS NOT NULL THEN ' (' || ABBRE || ')' END) AS NAME FROM N_LKP_UNITS WHERE ID = '{0}' AND IS_USED = 1 ORDER BY NAME ASC", unitid);


                (gvmain.Columns["encodercol"] as GridViewColumn).Visible = false;
                (gvmain.Columns["encodercol2"] as GridViewColumn).Visible = false;
                (gvmain.Columns["usercol"] as GridViewColumn).Visible = false;
                if (canmanage == "1")
                {
                    btnencoder.Visible = true;
                    if (ismain == "4919C4EB1C6F4E1487432D87D1E0ED20")
                    {
                        if (canclose == "1")
                        {
                            (gvmain.Columns["encodercol"] as GridViewColumn).Visible = true;
                            sqlgvmain.SelectCommand = mainselectcommand;
                            sqlcmbunits.SelectCommand = mainunitselectcommand;
                        }
                        else
                        {
                            (gvmain.Columns["encodercol2"] as GridViewColumn).Visible = true;
                            sqlgvmain.SelectCommand = subselectcommand2;
                            sqlcmbunits.SelectCommand = mainunitselectcommand;
                        }
                    }
                    else
                    {
                        (gvmain.Columns["encodercol"] as GridViewColumn).Visible = true;
                        sqlgvmain.SelectCommand = subselectcommand;
                        sqlcmbunits.SelectCommand = subunitselectcommand;
                    }
                }
                else
                {
                    btnencoder.Visible = false;
                    (gvmain.Columns["encodercol"] as GridViewColumn).Visible = false;
                    (gvmain.Columns["usercol"] as GridViewColumn).Visible = true;
                    sqlgvmain.SelectCommand = subselectcommand2;
                    sqlcmbunits.SelectCommand = subunitselectcommand;
                }

                sqlcmbpersonnel.SelectParameters["UNIT_ID"].DefaultValue = unitid;
            }
            catch (Exception ex)
            {

            }
        }

        protected void cbpconcern_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (cmbissue.Value != null)
            {
                sqlcmbconcern.SelectParameters["MAIN_ID"].DefaultValue = cmbissue.Value.ToString();
            }
        }
        
        protected void gvmain_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gvmain.VisibleRowCount > 0)
            {
                if (string.Compare(e.GetValue("STATUS").ToString(), "1") == 0) //for printing
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#00a700");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#f9fff8");
                }
                else if (string.Compare(e.GetValue("STATUS").ToString(), "2") == 0) //for closing
                {
                    e.Row.ForeColor = System.Drawing.ColorTranslator.FromHtml("#c37e00");
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff8e4");
                }
            }
        }

        protected void cbnewreq_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            try
            {
                string dbCommandString = null;
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        string systemid = null;
                        string iptxt = null;
                        if (cmbissue.Value.ToString() == "C6B8B1C664EB4AE9AC3DDA96092DF502")
                        {
                            systemid = cmbsystems.Value.ToString();
                            iptxt = tbip.Text;
                        }
                        else
                        {
                            systemid = null;
                            iptxt = null;
                        }

                        dbCommandString = "INSERT INTO N_REQUEST_MAIN(ID, ENCODED_BY_ID, REQ_BY_NAME, REQ_BY_OFFICE_ID, REQ_THRU_ID, REQ_BY_NO, ISSUE_ID, CONCERN_ID, SYSTEM_ID, WORKSTATION, DETAILS, UNIT_ID, DATETIME_ENCODED, STATUS) VALUES (:ID, :ENCODED_BY_ID, :REQ_BY_NAME, :REQ_BY_OFFICE_ID, :REQ_THRU_ID, :REQ_BY_NO, :ISSUE_ID, :CONCERN_ID, :SYSTEM_ID, :WORKSTATION, :DETAILS, :UNIT_ID, :DATETIME_ENCODED, :STATUS)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("ID", getNewID());
                            dbCommand.Parameters.Add("ENCODED_BY_ID", Session["USER_ID"]);
                            dbCommand.Parameters.Add("REQ_BY_NAME", tbconcerned.Text);
                            dbCommand.Parameters.Add("REQ_BY_OFFICE_ID", cmboffice.Value);
                            dbCommand.Parameters.Add("REQ_THRU_ID", cmbcontact.Value);
                            dbCommand.Parameters.Add("REQ_BY_NO", tbcontactno.Text);
                            dbCommand.Parameters.Add("ISSUE_ID", cmbissue.Value);
                            dbCommand.Parameters.Add("CONCERN_ID", cmbconcern.Value);
                            dbCommand.Parameters.Add("SYSTEM_ID", systemid);
                            dbCommand.Parameters.Add("WORKSTATION", iptxt);
                            dbCommand.Parameters.Add("DETAILS", mmdetails.Text);
                            dbCommand.Parameters.Add("UNIT_ID", cmbunits.Value);
                            dbCommand.Parameters.Add("DATETIME_ENCODED", DateTime.Now);
                            dbCommand.Parameters.Add("STATUS", '0');

                            dbCommand.ExecuteNonQuery();
                        }

                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
            }
            catch (Exception exex)
            {

            }
        }

        private string getNewID()
        {
            string newID = "";
            string dateForID = DateTime.Now.ToString("yyyyMMdd");

            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
            {
                string dbCommandString = "SELECT MAX(ID) FROM N_REQUEST_MAIN WHERE ID LIKE :ID";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("ID", string.Format("{0}{1}", dateForID, '%'));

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

        protected void cbeditreq_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            try
            {
                string test = hfselectedid["id"].ToString();
                string dbCommandString = null;
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        dbCommandString = "UPDATE N_REQUEST_MAIN SET EMP_ID = :EMP_ID, ASSIGNED_BY_ID = :ASSIGNED_BY_ID, DATETIME_SERVICED = :DATETIME_SERVICED, STATUS = :STATUS WHERE ID = :ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("EMP_ID", ecmbpersonnel.Value.ToString());
                            dbCommand.Parameters.Add("ASSIGNED_BY_ID", Session["USER_ID"]);
                            dbCommand.Parameters.Add("DATETIME_SERVICED", DateTime.Now);
                            dbCommand.Parameters.Add("STATUS", '1');
                            dbCommand.Parameters.Add("ID", hfselectedid["id"].ToString());

                            dbCommand.ExecuteNonQuery();
                        }

                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
            }
            catch (Exception exex)
            {

            }
        }

        protected void cbclosereq_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            try
            {
                string test = hfselectedid["id"].ToString();
                string hasreso = hfselectedid["has_reso"].ToString();
                string dbCommandString = null;
                if(hasreso == "no")
                {
                    dbCommandString = "UPDATE N_REQUEST_MAIN SET WORKMANSHIP = :WORKMANSHIP, CLEANLINESS = :CLEANLINESS, RESPONSE_TIME = :RESPONSE_TIME, COURTESY = :COURTESY, FEEDBACK_BY = :FEEDBACK_BY, COMMENTS = :COMMENTS, RESOLUTION = :RESOLUTION, DATETIME_CLOSED = :DATETIME_CLOSED, CLOSED_BY_ID = :CLOSED_BY_ID, STATUS = :STATUS WHERE ID = :ID";
                }
                else
                {
                    dbCommandString = "UPDATE N_REQUEST_MAIN SET WORKMANSHIP = :WORKMANSHIP, CLEANLINESS = :CLEANLINESS, RESPONSE_TIME = :RESPONSE_TIME, COURTESY = :COURTESY, FEEDBACK_BY = :FEEDBACK_BY, COMMENTS = :COMMENTS, DATETIME_CLOSED = :DATETIME_CLOSED, CLOSED_BY_ID = :CLOSED_BY_ID, STATUS = :STATUS WHERE ID = :ID";
                }
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("WORKMANSHIP", rblworkmanship.Value);
                            dbCommand.Parameters.Add("CLEANLINESS", rblcleanliness.Value);
                            dbCommand.Parameters.Add("RESPONSE_TIME", rblresponse.Value);
                            dbCommand.Parameters.Add("COURTESY", rblcourtesy.Value);
                            dbCommand.Parameters.Add("FEEDBACK_BY", etbfeedback.Text);
                            dbCommand.Parameters.Add("COMMENTS", mmfeedback.Text);
                            if (hasreso == "no")
                            {
                                dbCommand.Parameters.Add("RESOLUTION", mmresolution.Text);
                            }
                            dbCommand.Parameters.Add("DATETIME_CLOSED", DateTime.Now);
                            dbCommand.Parameters.Add("CLOSED_BY_ID", Session["USER_ID"]);
                            dbCommand.Parameters.Add("STATUS", '3');
                            dbCommand.Parameters.Add("ID", hfselectedid["id"].ToString());

                            dbCommand.ExecuteNonQuery();
                        }

                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
            }
            catch (Exception exex)
            {

            }
        }

        protected void cbcancelreq_Callback(object source, CallbackEventArgs e)
        {
            try
            {
                string test = hfselectedid["id"].ToString();
                string dbCommandString = null;
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        dbCommandString = "UPDATE N_REQUEST_MAIN SET DATETIME_CANCELLED = :DATETIME_CANCELLED, REASON_FOR_CANCELLING = :REASON_FOR_CANCELLING, CANCELLED_BY_ID = :CANCELLED_BY_ID, STATUS = :STATUS WHERE ID = :ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("DATETIME_CANCELLED", DateTime.Now);
                            dbCommand.Parameters.Add("REASON_FOR_CANCELLING", mmcancel.Text);
                            dbCommand.Parameters.Add("CANCELLED_BY_ID", Session["USER_ID"]);
                            dbCommand.Parameters.Add("STATUS", '4');
                            dbCommand.Parameters.Add("ID", hfselectedid["id"].ToString());

                            dbCommand.ExecuteNonQuery();
                        }

                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
            }
            catch (Exception exex)
            {

            }
        }

        protected void cbcloseservicereq_Callback(object source, CallbackEventArgs e)
        {
            try
            {
                string test = hfselectedid["id"].ToString();
                string dbCommandString = null;
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_MSRS_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        dbCommandString = "UPDATE N_REQUEST_MAIN SET RESOLUTION = :RESOLUTION, DATETIME_CLOSED_REQ = :DATETIME_CLOSED_REQ, STATUS = :STATUS WHERE ID = :ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("RESOLUTION", mmresolution2.Text);
                            dbCommand.Parameters.Add("DATETIME_CLOSED_REQ", DateTime.Now);
                            dbCommand.Parameters.Add("STATUS", '2');
                            dbCommand.Parameters.Add("ID", hfselectedid["id"].ToString());

                            dbCommand.ExecuteNonQuery();
                        }

                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
        }
            catch (Exception exex)
            {

            }
}
    }
}
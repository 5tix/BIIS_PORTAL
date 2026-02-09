using Oracle.ManagedDataAccess.Client;
using RestSharp;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Globalization;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.conversion
{

    //additionals, if disapprove; for motion for reconsideration (MR)
    public partial class assessment_boc : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                sqldepmain.SelectParameters["AEP"].DefaultValue = hfmain["param3"].ToString();
                gvdepmain.DataBind();
            }
            catch (Exception E)
            {

            }
        }



        protected void cbpfiles_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                if (hfmain["fileid"].ToString() != "")
                {
                    String dbCommandString = "";
                    using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
                    {

                        dbConnect.Open();
                        dbCommandString = String.Format("SELECT FILE_BLOB FROM EFORMS_VC_DOCUMENTS WHERE ID = '{0}'", hfmain["fileid"].ToString());
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                            {
                                if (dbReader.Read())
                                {
                                    viewer.PdfData = (byte[])dbReader[0];
                                }
                            }
                        }
                        dbConnect.Close();
                    }
                }
            }
            catch (Exception E)
            {

            }
        }



        protected void cbpdepfiles_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                if (hfmain["fileiddep"].ToString() != "")
                {
                    String dbCommandString = "";
                    using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
                    {

                        dbConnect.Open();
                        dbCommandString = String.Format("SELECT FILE_BLOB FROM EFORMS_VC_DOCUMENTS WHERE ID = '{0}'", hfmain["fileiddep"].ToString());
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                            {
                                if (dbReader.Read())
                                {
                                    viewerdep.PdfData = (byte[])dbReader[0];
                                }
                            }
                        }
                        dbConnect.Close();
                    }
                }
            }
            catch (Exception E)
            {

            }
        }

        protected void Unnamed_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                string test = hfmain["param1"].ToString();
                string test2 = hfmain["param2"].ToString();
                string test3 = hfmain["param3"].ToString();
                sqlprincipaldetails.SelectParameters["PARAM"].DefaultValue = hfmain["param1"].ToString();
                sqldepdetails.SelectParameters["PARAM"].DefaultValue = hfmain["param2"].ToString();
                sqldepmain.SelectParameters["AEP"].DefaultValue = hfmain["param3"].ToString();
                sqlprincipalfiles.SelectParameters["REFNO"].DefaultValue = hfmain["param1"].ToString();
                sqldependentfiles.SelectParameters["REFNO"].DefaultValue = hfmain["param2"].ToString();

                fldependent1.DataBind();
                fldependent2.DataBind();

                flprincipal1.DataBind();
                flprincipal2.DataBind();
                flprincipal3.DataBind();
                flprincipal4.DataBind();
                flprincipal5.DataBind();
                flprincipal6.DataBind();

                lbfiles.DataBind();
                lbdepfiles.DataBind();

                gvdepmain.DataBind();
            }
            catch (Exception E)
            {

            }
        }

        protected void cbpapproveapplication_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string refNo = hfmain["param2"].ToString();
            string aep = hfmain["param3"].ToString();
            string apptype = hfmain["apptype"].ToString();
            string statupdate = "";

            if(apptype == "PRINCIPAL APPLICATION")
            {
                if (checkDependents(aep))
                {
                    principalApproval(refNo, aep);
                }
                else
                {
                    hfapproval["text"] = "Please Process Other Dependents First";
                    return;
                }
            }
            else if (apptype == "DEPENDENT APPLICATION")
            {
                //create check principal function
                dependentApproval(refNo);
            }

            
        }

        protected void cbpcomplyapplication_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string dbCommandString;
            string refNo = hfmain["param2"].ToString();
            string aep = hfmain["param3"].ToString();
            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {

                        //UPDATE BI-VAIS USER TABLES
                        dbCommandString = "UPDATE BI_VAIS_2.AEP_MAIN SET IS_COMPLIANCE = :IS_COMPLIANCE WHERE APP_ID = :APP_ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("IS_COMPLIANCE", "1");
                            dbCommand.Parameters.Add("APP_ID", refNo);
                            dbCommand.ExecuteNonQuery();
                        }

                        //INSERT BI-VAIS USER TABLES
                        dbCommandString = "INSERT INTO BI_VAIS_2.APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APP_ID", refNo);
                            dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                            dbCommand.Parameters.Add("USER_FULLNAME", Session["FULLNAME"].ToString());
                            dbCommand.Parameters.Add("ACT_TAKEN", String.Format("FOR COMPLIANCE (9G) VISA CONVERSION APPLICAITON: PRINCIPAL REF NO - {0};AEP NO - {1};", refNo, aep));
                            dbCommand.Parameters.Add("REMARKS", mmcompliance.Text);
                            dbCommand.Parameters.Add("CREATED_BY", Session["FULLNAME"].ToString());
                            dbCommand.ExecuteNonQuery();
                        }
                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
                hfcompliance["text"] = "Application Has Been Updated Successfully.";
            }
            catch (Exception ex)
            {

                hfcompliance["text"] = "System Error Please Try Again. If The Problem Persists, Please Contact MISD.";
            }
        }

        protected void cbprejectapplication_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            string dbCommandString;
            string refno = hfmain["param2"].ToString();
            string aep = hfmain["param3"].ToString();
            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        //UPDATE E-SERVICES USER TABLES
                        dbCommandString = "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO IN (SELECT APP_ID FROM BI_VAIS_2.AEP_MAIN WHERE AEP_NUMBER = :AEP)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS_ID", "99");
                            dbCommand.Parameters.Add("AEP", aep);
                            dbCommand.ExecuteNonQuery();
                        }

                        //UPDATE BI-VAIS USER TABLES
                        dbCommandString = "UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS WHERE REF_NO IN (SELECT APP_ID FROM BI_VAIS_2.AEP_MAIN WHERE AEP_NUMBER = :AEP)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS", "99");
                            dbCommand.Parameters.Add("AEP", aep);
                            dbCommand.ExecuteNonQuery();
                        }

                        //INSERT BI-VAIS USER TABLES
                        dbCommandString = "INSERT INTO BI_VAIS_2.APP_ACTIONS (APP_ID, USER_ID, USER_FULLNAME, ACT_TAKEN, REMARKS, CREATED_BY) VALUES (:APP_ID, :USER_ID, :USER_FULLNAME, :ACT_TAKEN, :REMARKS, :CREATED_BY)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APP_ID", refno);
                            dbCommand.Parameters.Add("USER_ID", Session["USER_ID"].ToString());
                            dbCommand.Parameters.Add("USER_FULLNAME", Session["FULLNAME"].ToString());
                            dbCommand.Parameters.Add("ACT_TAKEN", String.Format("CANCELLED (9G) VISA CONVERSION APPLICAITON: PRINCIPAL REF NO - {0};AEP NO - {1};", refno, aep));
                            dbCommand.Parameters.Add("REMARKS", mmdenial.Text);
                            dbCommand.Parameters.Add("CREATED_BY", Session["FULLNAME"].ToString());
                            dbCommand.ExecuteNonQuery();
                        }

                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
                hfdenial["text"] = "Application Has Been Updated Successfully.";
            }
            catch (Exception ex)
            {
                hfdenial["text"] = "System Error Please Try Again. If The Problem Persists, Please Contact MISD.";
            }
        }

        private bool principalApproval(string refNo, string aep)
        {
            bool returnValue = false;
            string dbCommandString;
            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        dbCommandString = "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO IN (SELECT APP_ID FROM BI_VAIS_2.AEP_MAIN WHERE AEP_NUMBER = :AEP)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS_ID", "8");
                            dbCommand.Parameters.Add("AEP", aep);
                            dbCommand.ExecuteNonQuery();
                        }

                        //UPDATE BI-VAIS USER TABLES
                        dbCommandString = "UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS WHERE REF_NO IN (SELECT APP_ID FROM BI_VAIS_2.AEP_MAIN WHERE AEP_NUMBER = :AEP)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS", "8");
                            dbCommand.Parameters.Add("AEP", aep);
                            dbCommand.ExecuteNonQuery();
                        }

                        dbCommandString = "UPDATE BI_VAIS_2.AEP_MAIN SET IS_COMPLIANCE = '0' WHERE AEP_NUMBER = :AEP";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("AEP", aep);
                            dbCommand.ExecuteNonQuery();
                        }

                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
                hfapproval["text"] = "Application Has Been Updated Successfully.";
            }
            catch (Exception ex)
            {
                hfapproval["text"] = "System Error Please Try Again. If The Problem Persists, Please Contact MISD.";
            }
            return returnValue;
        }

        private bool dependentApproval(string refNo)
        {
            bool returnValue = false;

            string dbCommandString;
            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        //UPDATE E-SERVICES USER TABLES
                        dbCommandString = "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFNO";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS_ID", "7A");
                            dbCommand.Parameters.Add("REFNO", refNo);
                            dbCommand.ExecuteNonQuery();
                        }

                        //UPDATE BI-VAIS USER TABLES
                        dbCommandString = "UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS WHERE REF_NO = :REFNO";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS", "7A");
                            dbCommand.Parameters.Add("REFNO", refNo);
                            dbCommand.ExecuteNonQuery();
                        }

                        dbCommandString = "UPDATE BI_VAIS_2.AEP_MAIN SET IS_COMPLIANCE = '0' WHERE APP_ID = :APP_ID";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("APP_ID", refNo);
                            dbCommand.ExecuteNonQuery();
                        }
                        transQuery.Commit();
                    }
                    dbConnect.Close();
                }
                hfapproval["text"] = "Application Has Been Updated Successfully.";
            }
            catch (Exception ex)
            {
                hfapproval["text"] = "System Error Please Try Again. If The Problem Persists, Please Contact MISD.";
            }
            return returnValue;
        }

        private bool checkDependents(string aepnum)
        {
            bool returnValue = false;
            String dbCommandString = "";
            using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
            {
                dbConnect.Open();
                dbCommandString = "SELECT COUNT(0) FROM BI_VAIS_2.APPS WHERE ID IN (SELECT APP_ID FROM BI_VAIS_2.AEP_MAIN WHERE AEP_NUMBER = :AEP AND PARENT_ID IS NOT NULL) AND STATUS != '7A'";
                using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                {
                    dbCommand.Parameters.Add("AEP", aepnum);
                    using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                    {
                        if (dbReader.Read())
                        {
                            if (dbReader[0].ToString() == "0")
                            {
                                dbConnect.Close();
                                return true;
                            }
                        }
                    }
                }
                dbConnect.Close();
            }
            return returnValue;
        }

        protected void gvmain_HtmlRowPrepared(object sender, DevExpress.Web.ASPxGridViewTableRowEventArgs e)
        {
            if (gvmain.VisibleRowCount > 0)
            {
                if (string.Compare(e.GetValue("IS_COMPLIANCE").ToString(), "1") == 0) //for printing
                {
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#d3c28c");
                }
                else
                {
                    if (string.Compare(e.GetValue("STATUS").ToString(), "7A") == 0) //for printing
                    {
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#acf3a0");
                    }
                }
            }
        }
    }
}
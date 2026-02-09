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
    public partial class assessment : System.Web.UI.Page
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
            string opsTemplateId = "";
            DataTable dt = new DataTable();
            DateTime dtoday = DateTime.Today;
            //DateTime dbdate = DateTime.ParseExact("01/03/2021", "dd/MM/yyyy", CultureInfo.InvariantCulture);

            try
            {
                using (OracleConnection dbConnect = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_ESERVICES_OracleDataAccessClient"].ConnectionString))
                {
                    dbConnect.Open();
                    using (var transQuery = dbConnect.BeginTransaction())
                    {
                        //SELECT ALL APPLICATIONS OF SAME AEP
                        dbCommandString = "SELECT A.APP_ID, A.PARENT_ID, A.PETITIONER_RELATION, TRUNC(DOB) AS BDATE FROM BI_VAIS_2.AEP_MAIN A INNER JOIN BI_VAIS_2.APPS B ON A.APP_ID = B.ID WHERE A.AEP_NUMBER = :AEP AND B.STATUS IN ('3', '3A')";

                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("AEP", aep);
                            using (OracleDataReader dbReader = dbCommand.ExecuteReader())
                            {
                                dt.Load(dbReader);
                            }
                        }

                        foreach (DataRow item in dt.Rows)
                        {
                            string samp1 = item["PARENT_ID"].ToString();
                            string samp2 = item["PETITIONER_RELATION"].ToString();
                            string samp3 = item["BDATE"].ToString();
                            if (item["PARENT_ID"].ToString() == "")
                            {
                                if (cmbnoyears.Value.ToString() == "1")
                                {
                                    opsTemplateId = "B19881F5E2814D0189480943A726D69F";
                                }
                                else if (cmbnoyears.Value.ToString() == "2")
                                {
                                    opsTemplateId = "03E94E57E71C4B5FA8825F3E21DB02E3";
                                }
                                else if (cmbnoyears.Value.ToString() == "3")
                                {
                                    opsTemplateId = "EE9BE0419EF14C46B23A19A5B22B8DED";
                                }
                            }
                            else
                            {
                                if (item["PETITIONER_RELATION"].ToString() == "SPOUSE")
                                {
                                    if (cmbnoyears.Value.ToString() == "1")
                                    {
                                        opsTemplateId = "A67155A242DA4AB990F31AB740133491";
                                    }
                                    else if (cmbnoyears.Value.ToString() == "2")
                                    {
                                        opsTemplateId = "12C7F9EC53E54CC28A18A2C4023B96F9";
                                    }
                                    else if (cmbnoyears.Value.ToString() == "3")
                                    {
                                        opsTemplateId = "2BE7A0CA65D2478A9142B2E09E200A9B";
                                    }
                                }
                                else if (item["PETITIONER_RELATION"].ToString() == "CHILD")
                                {
                                    var x = DateTime.Parse(item["BDATE"].ToString());
                                    var a = (dtoday.Year * 100 + dtoday.Month) * 100 + dtoday.Day;
                                    var b = (x.Year * 100 + x.Month) * 100 + x.Day;
                                    var c = (a - b) / 10000;
                                    if (c > 15)
                                    {
                                        if (cmbnoyears.Value.ToString() == "1")
                                        {
                                            opsTemplateId = "57C7007CEF4246BBB3430B050E450EA1";
                                        }
                                        else if (cmbnoyears.Value.ToString() == "2")
                                        {
                                            opsTemplateId = "E48170096A7E42BDA373D5DC81A9FA7B";
                                        }
                                        else if (cmbnoyears.Value.ToString() == "3")
                                        {
                                            opsTemplateId = "E1210F7405524FF393B81953D4AD3F1E";
                                        }
                                    }
                                    else if (c <= 15 && c >= 14)
                                    {
                                        if (cmbnoyears.Value.ToString() == "1")
                                        {
                                            opsTemplateId = "DE5ACF74A26A4E2EB183923CDAB03D63";
                                        }
                                        else if (cmbnoyears.Value.ToString() == "2")
                                        {
                                            opsTemplateId = "B96F9F6B27A14DDAAFF8E11A09DE73EE";
                                        }
                                        else if (cmbnoyears.Value.ToString() == "3")
                                        {
                                            opsTemplateId = "077FE6E7261B4893ACF45A34B1FBA6C9";
                                        }
                                    }
                                    else if (c < 14)
                                    {
                                        if (cmbnoyears.Value.ToString() == "1")
                                        {
                                            opsTemplateId = "F93636715676425BBFE58F71153EF640";
                                        }
                                        else if (cmbnoyears.Value.ToString() == "2")
                                        {
                                            opsTemplateId = "F1FB3E88F0CF413EA4EE9CF9F5B1E5DE";
                                        }
                                        else if (cmbnoyears.Value.ToString() == "3")
                                        {
                                            opsTemplateId = "C63C5A1A609C4D7CA8CF915C39AB0CE5";
                                        }
                                    }
                                }
                            }

                            //INSERT BI-VAIS USER TABLES
                            dbCommandString = "INSERT INTO BI_VAIS_2.APP_FEES (APP_ID, ITMFEE_ID, QTY, ITEM_FEE, CREATED_BY) SELECT :APP_ID, A.ITMFEE_ID, A.QTY, B.PRICE AS ITEM_FEE, :CREATED_BY FROM BI_VAIS_2.FEES_ITM_TMP A INNER JOIN (SELECT DISTINCT ID, NAME, PRICE, ACCT_CODE FROM BI_VAIS_2.ITM_FEES WHERE ID != '0028' UNION ALL SELECT '0028' AS ID, 'ACR I-CARD FEE' AS NAME, EXCHANGE_RATE_AMT AS PRICE, NULL AS ACCT_CODE FROM BI_VAIS_2.EXCHANGE_RATE) B ON A.ITMFEE_ID = B.ID WHERE A.FEETMP_ID = :OPSTEMPLATE";
                            using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                            {
                                dbCommand.Parameters.Add("APP_ID", item["APP_ID"].ToString());
                                dbCommand.Parameters.Add("CREATED_BY", "01010101");
                                dbCommand.Parameters.Add("OPSTEMPLATE", opsTemplateId);

                                dbCommand.ExecuteNonQuery();
                            }
                        }

                        dbCommandString = "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO IN (SELECT APP_ID FROM BI_VAIS_2.AEP_MAIN WHERE AEP_NUMBER = :AEP)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS_ID", "5");
                            dbCommand.Parameters.Add("AEP", aep);
                            dbCommand.ExecuteNonQuery();
                        }
                        dbCommandString = "UPDATE EFORMS_VISA_CONVERSION SET NUMBER_YEARS_APPLIED = :NUMBER_YEARS_APPLIED WHERE REFERENCE_NO = :REFNO";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("NUMBER_YEARS_APPLIED", cmbnoyears.Value.ToString());
                            dbCommand.Parameters.Add("REFNO", refNo);
                            dbCommand.ExecuteNonQuery();
                        }

                        //UPDATE BI-VAIS USER TABLES
                        dbCommandString = "UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS WHERE REF_NO IN (SELECT APP_ID FROM BI_VAIS_2.AEP_MAIN WHERE AEP_NUMBER = :AEP)";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS", "5");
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
                        //dbCommandString = "INSERT INTO BI_VAIS_2.APP_FEES (APP_ID, ITMFEE_ID, QTY, ITEM_FEE, STATUS, CREATED_BY) SELECT :APP_ID, A.ITMFEE_ID, A.QTY, B.PRICE AS ITEM_FEE, 'PRINCIPAL  PENDING', :CREATED_BY FROM BI_VAIS_2.FEES_ITM_TMP A INNER JOIN (SELECT ID, NAME, PRICE, ACCT_CODE FROM BI_VAIS_2.ITM_FEES WHERE ID != '0028' UNION ALL SELECT '0028' AS ID, 'ACR I-CARD FEE' AS NAME, EXCHANGE_RATE_AMT AS PRICE, NULL AS ACCT_CODE FROM BI_VAIS_2.EXCHANGE_RATE) B ON A.ITMFEE_ID = B.ID WHERE A.FEETMP_ID = 'DE5ACF74A26A4E2EB183923CDAB03D63'";
                        //using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        //{
                        //    dbCommand.Parameters.Add("APP_ID", refNo);
                        //    dbCommand.Parameters.Add("CREATED_BY", "01010101");

                        //    dbCommand.ExecuteNonQuery();
                        //}

                        //UPDATE E-SERVICES USER TABLES
                        dbCommandString = "UPDATE TRANSACTIONS SET STATUS_ID = :STATUS_ID WHERE REFERENCE_NO = :REFNO";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS_ID", "3A");
                            dbCommand.Parameters.Add("REFNO", refNo);
                            dbCommand.ExecuteNonQuery();
                        }

                        //UPDATE BI-VAIS USER TABLES
                        dbCommandString = "UPDATE BI_VAIS_2.APPS SET STATUS = :STATUS WHERE REF_NO = :REFNO";
                        using (OracleCommand dbCommand = new OracleCommand(dbCommandString, dbConnect))
                        {
                            dbCommand.Parameters.Add("STATUS", "3A");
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
                dbCommandString = "SELECT COUNT(0) FROM BI_VAIS_2.APPS WHERE ID IN (SELECT APP_ID FROM BI_VAIS_2.AEP_MAIN WHERE AEP_NUMBER = :AEP AND PARENT_ID IS NOT NULL) AND STATUS != '5A'";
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
                    if (string.Compare(e.GetValue("STATUS").ToString(), "3A") == 0) //for printing
                    {
                        e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#acf3a0");
                    }
                }
            }
        }
    }
}
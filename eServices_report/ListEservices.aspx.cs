using BIIS_PORTAL.cqss.data;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.eServices_report
{
    public partial class ListEservices : System.Web.UI.Page
    {

        OracleConnection ConnRpsrc = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString);
        OracleConnection ConnVisaMain = new OracleConnection(ConfigurationManager.ConnectionStrings["BI_VAIS_2_OracleDataAccessClient"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void ASPxGridViewRpsrcreport_Load(object sender, EventArgs e)
        {
            var sw = Stopwatch.StartNew();
            ASPxGridViewRpsrcreport.DataSource = null;
            ASPxGridViewRpsrcreport.DataBind();
            ASPxGridViewRpsrcreport.JSProperties["cpError"] = null;
            var results = new List<RpsrcSearchResponse>();
            try
            {
                if (ConnRpsrc.State != ConnectionState.Open)
                {
                    ConnRpsrc.Open();
                }
                using (var cmd = ConnRpsrc.CreateCommand())
                {
                    cmd.CommandText = "SELECT APPS.REF_NO, APPS.STATUS, APPS.OR_ID,APPS.EOR_ID, APPS.OPS_ID, APPS.APP_NAME,APPS.OFFLOC_ID,APPS.APPTYPE_ID,APPS.ID,RPSRC.SSRN,RPSRC.LASTNAME,RPSRC.FIRSTNAME, RPSRC.BIRTHDATE, RPSRC.CITIZENSHIP, RPSRC.SEX,RPSRC.PASSPORT_NO,RPSRC.ISSUE_DATE,RPSRC.RPSRCNO,RPSRC.RPSRC_EXPIRY,RPSRC.ECCCENO,RPSRC.ECCCE_EXPIRY,APPS.CREATED,RPSRC.ICARD_NO FROM APPS INNER JOIN RPSRC ON APPS.ID = RPSRC.APP_ID ORDER BY APPS.CREATED DESC";
                    using (var dr = cmd.ExecuteReader())
                    {
                        cmd.FetchSize = cmd.RowSize * 1000;
                        if (cmd.RowSize > 10000)
                        {
                            cmd.FetchSize = cmd.RowSize * 10000;
                        }
                        while (dr.Read())
                        {
                            var data = new RpsrcSearchResponse()
                            {
                                ID = dr["ID"],
                                REF_NO = dr["REF_NO"],
                                SSRN = dr["SSRN"],
                                ICARD_NO = dr["ICARD_NO"],
                                ISSUE_DATE = dr["ISSUE_DATE"],
                                RPSRCNO = dr["RPSRCNO"],
                                ECCCENO = dr["ECCCENO"],
                                RPSRC_EXPIRY = dr["RPSRC_EXPIRY"],
                                ECCCE_EXPIRY = dr["ECCCE_EXPIRY"],
                                LASTNAME = dr["LASTNAME"],
                                FIRSTNAME = dr["FIRSTNAME"],
                                BIRTHDATE = dr["BIRTHDATE"],
                                CITIZENSHIP = dr["CITIZENSHIP"],
                                SEX = dr["SEX"],
                                PASSPORT_NO = dr["PASSPORT_NO"],
                                CREATED = (DateTime)dr["CREATED"],
                                STATUS = dr["STATUS"].ToString(),
                            };
                            results.Add(data);
                        }
                    }
                }
                ASPxGridViewRpsrcreport.JSProperties["cpRecordCount"] = results.Count;
                ASPxGridViewRpsrcreport.DataSource = results;
                ASPxGridViewRpsrcreport.PageIndex = 0;

                ASPxGridViewRpsrcreport.DataBind();
                Session["DS_rpsrc"] = results;
                //CreateLogs("ANNUAL", new { Request = txtSearchBox.Text, Response = results.Count }, "OK", sw.ElapsedMilliseconds, "CQSS_ANNUAL_LOGS", results.Select(s => s.ID.ToString()));
            }
            catch (Exception ex)
            {
                ASPxGridViewRpsrcreport.JSProperties["cpError"] = ex.Message;
                try
                {
                    //CreateLogs("RPSRC", new { Request = txtSearchBox.Text, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_ANNUAL_LOGS");
                }
                catch (Exception ex1)
                {

                }

            }
        }
        protected void ASPxGridViewVisaMainreport_Load(object sender, EventArgs e)
        {
            var sw = Stopwatch.StartNew();
            ASPxGridViewVisaMainreport.DataSource = null;
            ASPxGridViewVisaMainreport.DataBind();
            ASPxGridViewVisaMainreport.JSProperties["cpError"] = null;
            var results = new List<VisaMainSearchResponse>();
            try
            {
                if (ConnVisaMain.State != ConnectionState.Open)
                {
                    ConnVisaMain.Open();
                }
                using (var cmd = ConnVisaMain.CreateCommand())
                {
                    cmd.CommandText = "SELECT * FROM APPS INNER JOIN VISA_MAIN  ON APPS.ID = VISA_MAIN.APP_ID ORDER BY APPS.CREATED DESC";
                    using (var dr = cmd.ExecuteReader())
                    {
                        cmd.FetchSize = cmd.RowSize * 1000;
                        if (cmd.RowSize > 10000)
                        {
                            cmd.FetchSize = cmd.RowSize * 10000;
                        }
                        while (dr.Read())
                        {
                            var data = new VisaMainSearchResponse()
                            {
                                ID = dr["ID"],
                                REF_NO = dr["REF_NO"],
                                ISSUE_DATE = dr["ISSUE_DATE"],
                                VISA_TYPE = dr["VISA_TYPE"],
                                VISA_CATEGORY = dr["VISA_CATEGORY"],
                                VISA_VALIDITY = dr["VISA_VALIDITY"],
                                PASSPORT_NO = dr["PASSPORT_NO"],
                                PASSPORT_EXP = dr["PASSPORT_EXP"],
                                LASTNAME = dr["LASTNAME"],
                                FIRSTNAME = dr["FIRSTNAME"],
                                MIDDLENAME = dr["MIDDLENAME"],
                                DOB = dr["DOB"],
                                GENDER = dr["GENDER"],
                                CITIZENSHIP = dr["CITIZENSHIP"],
                                CREATED = dr["CREATED"],
                                STATUS = dr["STATUS"].ToString(),
                            };
                            results.Add(data);
                        }
                    }
                }
                ASPxGridViewVisaMainreport.JSProperties["cpRecordCount"] = results.Count;
                ASPxGridViewVisaMainreport.DataSource = results;
                ASPxGridViewVisaMainreport.PageIndex = 0;

                ASPxGridViewVisaMainreport.DataBind();
                Session["DS_visamain"] = results;
                //CreateLogs("ANNUAL", new { Request = txtSearchBox.Text, Response = results.Count }, "OK", sw.ElapsedMilliseconds, "CQSS_ANNUAL_LOGS", results.Select(s => s.ID.ToString()));
            }
            catch (Exception ex)
            {
                ASPxGridViewVisaMainreport.JSProperties["cpError"] = ex.Message;
                try
                {
                    //CreateLogs("RPSRC", new { Request = txtSearchBox.Text, Response = ex.Message }, "ERROR", sw.ElapsedMilliseconds, "CQSS_ANNUAL_LOGS");
                }
                catch (Exception ex1)
                {

                }

            }
        }

        protected void ASPxGridViewRpsrcreport_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    Export_ASPxGridViewRpsrcreport.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    Export_ASPxGridViewRpsrcreport.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    Export_ASPxGridViewRpsrcreport.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }

        protected void ASPxGridViewVisaMainreport_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    Export_ASPxGridViewVisaMainreport.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    Export_ASPxGridViewVisaMainreport.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    Export_ASPxGridViewVisaMainreport.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }
    }
}
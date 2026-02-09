using BIIS_PORTAL.Helper;
using BIIS_PORTAL.IntelDivision.Table;
using Dapper;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision.OutOnBail
{
    public partial class Transfer_Location : System.Web.UI.Page
    {
        IEnumerable<BISystemCentralHelper.Usergroup> _UserGroups;

        string _UserId;

        readonly string AccessGroup = "085ADF1494F67E22E06328021FAC6F7D"; // INTEL DIVISION TRANSFER ON BAIL LOCATION

        INTEL_REPORTING report;

        protected void Page_Load(object sender, EventArgs e)
        {
            var reportId = Request.QueryString["ID"];
            var profileId = Request.QueryString["ProfileId"];

            _UserId = Convert.ToString(Session["USER_ID"]);

            if (string.IsNullOrWhiteSpace(_UserId))
            {
                divAccessDenied.Visible = true;
                divMain.Visible = false;
                return;
            }



            if (Session["USER_GROUPS"] != null)
            {
                _UserGroups = Session["USER_GROUPS"] as IEnumerable<BISystemCentralHelper.Usergroup>;
            }


            if (_UserGroups != null)
            {
                var g = _UserGroups.FirstOrDefault(fe => fe.GroupId == AccessGroup);

                if (g == null)
                {
                    divAccessDenied.Visible = true;
                    divMain.Visible = false;
                }

            }

       

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {

                var ds = GetReportDetails(conn, reportId, profileId);


                gridIntelReporting.DataSource = ds;
                gridIntelReporting.DataBind();


                report = ds.FirstOrDefault();

            }

            if (report == null || report.STATUS != "ACTIVE")
            {
                divAccessDenied.Visible = true;
                divMain.Visible = false;
            }

        }


        IEnumerable<INTEL_REPORTING> GetReportDetails(OracleConnection conn, string reportId, string profileId)
        {
            var sql = "SELECT * FROM INTEL_REPORTING WHERE ID = :ID AND PROFILE_ID = :PROFILE_ID";

            return conn.Query<INTEL_REPORTING>(sql, new { ID = reportId, PROFILE_ID = profileId });
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {


            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {

                conn.Open();

                var reportId = Request.QueryString["ID"];
                var profileId = Request.QueryString["ProfileId"];

                var ds = GetReportDetails(conn, reportId, profileId);

                var report = ds.FirstOrDefault();


                if (report == null)
                {
                    return;
                }


                using (var trans = conn.BeginTransaction())
                {
                    try
                    {

                        var sql = "INSERT INTO REPORTING_LOC_HISTORY (ID, REPORT_ID, PROFILE_ID, LOC_CODE, REMARKS, FILENAME, FILE_BLOB, CREATED, CREATED_BY) VALUES (:ID, :REPORT_ID, :PROFILE_ID, :LOC_CODE, :REMARKS, :FILENAME, :FILE_BLOB, :CREATED, :CREATED_BY)";


                        var file = Request.Files[1];
                        var fileBytes = Modules.Module1.ConvertHttpPostedFileToByteArray(file);

                        var data = new
                        {

                            ID = Guid.NewGuid().ToString("N").ToUpper(),
                            REPORT_ID = report.ID,
                            PROFILE_ID = report.PROFILE_ID,
                            LOC_CODE = cboLocation.Value,
                            REMARKS = txtRemarks.Text,
                            FILENAME = file.FileName,
                            FILE_BLOB = fileBytes,
                            CREATED = DateTime.Now,
                            CREATED_BY = Session["USER_ID"]
                        };

                        var i = conn.Execute(sql, data, transaction: trans);


                        var sqlUpdateReporting = "UPDATE INTEL_REPORTING SET LOC_CODE = :LOC_CODE  WHERE ID = :ID";

                        report.LOC_CODE = Convert.ToString(cboLocation.Value);

                        i = conn.Execute(sqlUpdateReporting, report, transaction: trans);



                        trans.Commit();


                        string script = "window.onload = function(){  SuccessTransfer() };";

                        ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);


                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();
                    }

                }



            }

        }
    }
}
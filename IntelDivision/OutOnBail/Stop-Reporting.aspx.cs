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
    public partial class Stop_Reporting : System.Web.UI.Page
    {

        IEnumerable<BISystemCentralHelper.Usergroup> _UserGroups;

        string _UserId;

        readonly string AccessGroup = "07E1C4497E8B5D37E06328021FAC9747"; // INTEL DIVISION STOP ON BAIL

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
                    return;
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

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {

                try
                {
                    var sqlStopReporting = "UPDATE INTEL_REPORTING SET STATUS = :STATUS, END_REASON = :END_REASON, END_REMARKS = :END_REMARKS, END_BY = :END_BY, END_FILE_BLOB = :END_FILE_BLOB, END_FILENAME = :END_FILENAME, END_DATE = :END_DATE, MODIFIED = :MODIFIED, MODIFIED_BY = :MODIFIED_BY WHERE ID = :ID AND PROFILE_ID = :PROFILE_ID";

                    var reportId = Request.QueryString["ID"];
                    var profileId = Request.QueryString["ProfileId"];


                    var file = Request.Files[1];
                    var fileBytes = Modules.Module1.ConvertHttpPostedFileToByteArray(file);

                    report.STATUS = "END";
                    report.END_REASON = cboEndReason.Text;
                    report.END_REMARKS = txtEndRemarks.Text.ToUpper();
                    report.END_BY = _UserId;


                    report.END_FILE_BLOB = fileBytes;
                    report.END_FILENAME = file.FileName;

                    report.END_DATE = DateTime.Now;
                    report.MODIFIED = DateTime.Now;
                    report.MODIFIED_BY = _UserId;


                  

                    connection.Execute(sqlStopReporting, report);

                    string script = "window.onload = function(){  SuccessStopReport() };";

                    ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                }
                catch (Exception ex)
                {
                    string script = "window.onload = function(){  alert('" + ex.Message + "');  }";
                    ClientScript.RegisterStartupScript(this.GetType(), "ErrorMessageStop", script, true);
                }

            }

        }

        IEnumerable<INTEL_REPORTING> GetReportDetails(OracleConnection conn, string reportId, string profileId)
        {
            var sql = "SELECT * FROM INTEL_REPORTING WHERE ID = :ID AND PROFILE_ID = :PROFILE_ID";

            return conn.Query<INTEL_REPORTING>(sql, new { ID = reportId, PROFILE_ID = profileId });
        }
    }
}
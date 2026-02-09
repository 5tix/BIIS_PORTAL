using Dapper;
using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision
{
    public partial class Release_on_bail_form : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            var profileId = Request.QueryString["ProfileId"];

            if (!IsPostBack)
            {
                if (HasActiveReporting(profileId))
                {
                    div1.Visible = false;
                    divExistingReporting.Visible = true;
                }

            }
            else
            {

                if (string.IsNullOrEmpty(profileId))
                {
                    var script = "window.onload = function(){  alert('Profile not found!'); popupLoading1.Hide(); };";
                    ClientScript.RegisterStartupScript(this.GetType(), "ProfileNotFound.", script, true);
                    return;
                }



                var now = DateTime.Now;

                using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
                {
                    connection.Open();


                    using (var trans = connection.BeginTransaction())
                    {

                        try
                        {


                            if (HasActiveReporting(profileId, connection))
                            {
                                var s = "window.onload = function(){  alert('There is an active reporting, disable it first before you continue!'); popupLoading1.Hide(); };";
                                ClientScript.RegisterStartupScript(this.GetType(), "ERRORMessage", s, true);
                                return;
                            }


                            var sql = "INSERT INTO INTEL_REPORTING (ID, PROFILE_ID, LOC_CODE, STATUS, DOCKET_NO, RELEASED_SIGNBY, RELEASED_SIGNDATE, RELEASED_DATE, REPORTING_SCHED, REPORTING_START, CONTACT_PER_NAME, CONTACT_PER_RELATION, CONTACT_PER_NO, CONTACT_PER_EMAIL, CONTACT_PER_ADDR, REMARKS, MODIFIED, MODIFIED_BY, CREATED_BY, CREATED) VALUES (:ID, :PROFILE_ID, :LOC_CODE, :STATUS, :DOCKET_NO, :RELEASED_SIGNBY, :RELEASED_SIGNDATE, :RELEASED_DATE, :REPORTING_SCHED, :REPORTING_START, :CONTACT_PER_NAME, :CONTACT_PER_RELATION, :CONTACT_PER_NO, :CONTACT_PER_EMAIL, :CONTACT_PER_ADDR, :REMARKS, :MODIFIED, :MODIFIED_BY, :CREATED_BY, :CREATED)";


                            var id = Guid.NewGuid().ToString("N");

                            var data = new
                            {

                                ID = id,
                                PROFILE_ID = profileId,
                                LOC_CODE = cboLocation.Value,
                                STATUS = "ACTIVE",
                                DOCKET_NO = txtDocketNumber.Value,
                                RELEASED_SIGNBY = txtSignedBy.Value,
                                RELEASED_SIGNDATE = dateSignedDate.Value,
                                RELEASED_DATE = dateReleasedDate.Value,
                                REPORTING_SCHED = cboReportingDate.Value,
                                REPORTING_START = dateReportingStart.Value,
                                CONTACT_PER_NAME = txtContactName.Value,
                                CONTACT_PER_RELATION = txtContactRelation.Value,
                                CONTACT_PER_NO = txtContactNumber.Value,
                                CONTACT_PER_EMAIL = txtContactEmail.Value,
                                CONTACT_PER_ADDR = txtContactAddress.Value,
                                REMARKS = txtRemarks.Value,
                                MODIFIED = now,
                                MODIFIED_BY = Session["USER_ID"],
                                CREATED_BY = Session["USER_ID"],
                                CREATED = now


                            };


                            connection.Execute(sql, data, transaction: trans);



                            var sqlLocationHistory = "INSERT INTO REPORTING_LOC_HISTORY (ID, REPORT_ID, PROFILE_ID, LOC_CODE, CREATED, CREATED_BY) VALUES (:ID, :REPORT_ID, :PROFILE_ID, :LOC_CODE, :CREATED, :CREATED_BY)";

                            var locHistory = new
                            {
                                ID = Guid.NewGuid().ToString(),
                                REPORT_ID = data.ID,
                                PROFILE_ID = data.PROFILE_ID,
                                LOC_CODE = cboLocation.Value,
                                CREATED = DateTime.Now,
                                CREATED_BY = Session["USER_ID"]
                            };


                            connection.Execute(sqlLocationHistory, locHistory, transaction: trans);



                            // HttpPostedFile file = Request.Files[0];

                            // HttpPostedFile file2 = Request.Files[2];


                            var sqlFile = "INSERT INTO INTEL_REPORTING_FILE (REPORT_ID, FILE_BLOB, FILE_NAME, FILE_TYPE, CREATED_BY, MODIFIED_BY) VALUES (:REPORT_ID, :FILE_BLOB, :FILE_NAME, :FILE_TYPE, :CREATED_BY, :MODIFIED_BY)";

                            HttpPostedFile fileLegalOrder = Request.Files[1]; //
                            var bytesLegalOrder = Modules.Module1.ConvertHttpPostedFileToByteArray(fileLegalOrder);

                            if (bytesLegalOrder != null)
                            {
                                var file1 = new
                                {
                                    REPORT_ID = id,
                                    PROFILE_ID = profileId,
                                    FILE_BLOB = bytesLegalOrder,
                                    FILE_TYPE = "LEGAL_ORDER",
                                    FILE_NAME = fileLegalOrder.FileName,
                                    MODIFIED_BY = Session["USER_ID"],
                                    CREATED_BY = Session["USER_ID"],
                                };

                                connection.Execute(sqlFile, file1, transaction: trans);
                            }



                            HttpPostedFile fileBarangayClearance = Request.Files[3]; //
                            var bytesBrgyClearance = Modules.Module1.ConvertHttpPostedFileToByteArray(fileBarangayClearance);

                            if (bytesBrgyClearance != null)
                            {
                                var file2 = new
                                {
                                    REPORT_ID = id,
                                    PROFILE_ID = profileId,
                                    FILE_BLOB = bytesBrgyClearance,
                                    FILE_TYPE = "BRGY_CLEARANCE",
                                    FILE_NAME = fileLegalOrder.FileName,
                                    MODIFIED_BY = Session["USER_ID"],
                                    CREATED_BY = Session["USER_ID"],
                                };

                                connection.Execute(sqlFile, file2, transaction: trans);
                            }






                            trans.Commit();

                            string script = "window.onload = function(){ SuccessSubmit();  };";

                            ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);
                        }
                        catch (Exception ex)
                        {
                            trans.Rollback();

                            string script = "window.onload = function(){  alert('" + ex.Message + "');  }";

                            ClientScript.RegisterStartupScript(this.GetType(), "ErrorMessage", script, true);
                        }



                    }
                }



            }



        }




        bool HasActiveReporting(string profileId, OracleConnection conn = null)
        {
            if (conn == null)
            {
                using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
                {
                    var sql = "SELECT COUNT(*) FROM INTEL_REPORTING WHERE PROFILE_ID = :PROFILE_ID AND STATUS = :STATUS";

                    var i = connection.QueryFirstOrDefault<int>(sql, new { PROFILE_ID = profileId, STATUS = "ACTIVE" });

                    if (i > 0)
                    {
                        return true;
                    }
                    else
                    {
                        return false;
                    }
                }
            }
            else
            {
                var sql = "SELECT COUNT(*) FROM INTEL_REPORTING WHERE PROFILE_ID = :PROFILE_ID AND STATUS = :STATUS";

                var i = conn.QueryFirstOrDefault<int>(sql, new { PROFILE_ID = profileId, STATUS = "ACTIVE" });

                if (i > 0)
                {
                    return true;
                }
                else
                {
                    return false;
                }
            }
        }



    }

}

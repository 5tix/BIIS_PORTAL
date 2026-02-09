using BIIS_PORTAL.Biometrics;
using BIIS_PORTAL.Helper;
using BIIS_PORTAL.IntelDivision.OutOnBail;
using BIIS_PORTAL.IntelDivision.Table;
using BIIS_PORTAL.IntelDivision.UserControl;
using Dapper;
using DevExpress.Web;
using DPUruNet;
using ImageMagick;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision
{
    public partial class Profile_Reporting : System.Web.UI.Page
    {
        string _UserLocationCode = "";
        string _UserId = "";
        string _UserName = "";
        IEnumerable<BISystemCentralHelper.Usergroup> _UserGroups;


        readonly string StopReportAccess = "07E1C4497E8B5D37E06328021FAC9747"; // INTEL DIVISION STOP ON BAIL

        readonly string TransferLocationAccess = "07E1C4497E8B5D37E06328021FAC9747"; // INTEL DIVISION STOP ON BAIL

        readonly string ReportingOfficerAccess = "088077E9C6A949C8E06328021FAC1A48"; // INTEL DIVISION REPORTING OFFICER

        readonly string ReportingOfficerAnyOffice = "0A1669CDC830DDD3E06328021FAC0F3F"; // INTEL DIVISION REPORTING OFFICER - ALL OFFICE

     //   public bool CanStopReporting { get; set; }
      //  public bool CanTransferLocation { get; set; }
        public bool CanReportToUser { get; set; }
        public bool IsUserAllowOnReportingLocation { get; set; }
        public bool IsReportingActive { get; set; }
        public bool IsReportingFound { get; set; }
        public bool HasNoSchedule { get; set; }

        public bool HasFingerprintMatched { get; set; }

        ProfileFingerprint SubjectFingerprints;

        protected void Page_Load(object sender, EventArgs e)
        {

            Session["PCNAME"] = "RDU-CABANG"; // TEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEEESSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSSTTTTTTTTTTTTTTTTTTTTTTTTTTT

            var reportId = Request.QueryString["ID"];
            var profileId = Request.QueryString["ProfileId"];


            _UserId = Convert.ToString(Session["USER_ID"]);
            _UserName = Convert.ToString(Session["FULLNAME"]);
            _UserLocationCode = Convert.ToString(Session["USER_LOC_CODE"]);


            if (Session["USER_GROUPS"] != null)
            {
                _UserGroups = Session["USER_GROUPS"] as IEnumerable<BISystemCentralHelper.Usergroup>;
             }


            if (_UserGroups != null)
            {

                //if (_UserGroups.FirstOrDefault(fe => fe.GroupId == StopReportAccess) != null)
                //{
                //    CanStopReporting = true;
                //}

                //if (_UserGroups.FirstOrDefault(fe => fe.GroupId == TransferLocationAccess) != null)
                //{
                //    CanTransferLocation = true;
                //}

                if (_UserGroups.FirstOrDefault(fe => fe.GroupId == ReportingOfficerAccess) != null)
                {
                    CanReportToUser = true;
                }


            }





            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {

                var ds = GetReportDetails(conn, reportId, profileId);

                // gridIntelReporting.DataSourceID = null;
                gridIntelReporting.DataSource = ds;
                gridIntelReporting.DataBind();
                var report = ds.FirstOrDefault();


                if (report != null)
                {
                    IsReportingFound = true;

                    if (_UserLocationCode == report.LOC_CODE || _UserGroups.FirstOrDefault(fe => fe.GroupId == ReportingOfficerAnyOffice) != null)
                    {
                        IsUserAllowOnReportingLocation = true;
                    }


                    if (report.STATUS == "ACTIVE")
                    {
                        IsReportingActive = true;

                        // IF ACTIVE ONLY
                        Modules.Module1.GenerateReporting(report, ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString, Session["USER_ID"]);

                        var activeReporting = GetActiveReporting(conn, reportId, profileId);

                        if (activeReporting.Count() > 0)
                        {


                            FingerprintMatching(conn, profileId, Request.QueryString["finger"]);


                            if (SubjectFingerprints.IsAnyMatched) // fingerprint matched
                            {
                                HasFingerprintMatched = true;


                                if (activeReporting.Where(w => w.REPORTING_SCHED < DateTime.Now.Date).Count() > 0)
                                {
                                    divLateReporting.Visible = true;

                                    foreach (var r in activeReporting.Where(w => w.IsLate).OrderBy(o => o.REPORTING_SCHED))
                                    {
                                        var uc = LoadControl("~/IntelDivision/UserControl/UploadAffidavitOfExplanation.ascx") as UploadAffidavitOfExplanation;

                                        uc.ReportingSchedule = r.REPORTING_SCHED;
                                        divLateReporting.Controls.Add(uc);
                                    }

                                }

                               
                            }

                         
                        }
                        else
                        {
                            HasNoSchedule = true;
                        }
                    }

                    labelReportStatus.InnerText = report.STATUS;
                }


                var b = GetBrgyClearance(reportId, conn);
                if (b == null || b.FILE_BLOB == null)
                {
                    divBrgyClearance.Visible = true;
                }

            }

        }

        void FingerprintMatching(OracleConnection conn, string profileId, string fingerQueryString)
        {


            var sql = "SELECT * FROM \"ProfileFingerprint\" WHERE \"ProfileFingerprint\".\"ProfileId\" = :PROFILE_ID";


            var fingers = conn.QueryFirstOrDefault<ProfileFingerprint>(sql, new { PROFILE_ID = profileId });


            fingers.Identify(fingerQueryString, Constants.Formats.Fmd.ISO, Constants.Formats.Fmd.ISO);

            if (fingers.IsAnyMatched)
            {
                var f = fingers.HitFingersResult.FirstOrDefault();

                imgFingerprint.Value = ConvertToJpeg(f.Image);
                spinFingerScore.Value = f.Score;
                txtFingerRemarks.Text = f.Remarks;
            }


            SubjectFingerprints = fingers;

           
        }

        void Submit(string reportId, string profileId)
        {
            object fingerTmp;





            using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {

                connection.Open();

                var today = DateTime.Now.Date;
                var now = DateTime.Now;
                using (var trans = connection.BeginTransaction())
                {
                    try
                    {

                        var todayPlus1Day = today.AddDays(1);
                        var sql = "SELECT * FROM REPORTING_HISTORY WHERE REPORT_ID = :REPORT_ID AND PROFILE_ID = :PROFILE_ID AND REPORTING_DATE IS NULL AND REPORTING_SCHED < :TODAYPLUSONE";

                        var history = connection.Query<REPORTING_HISTORY>(sql, new { REPORT_ID = reportId, PROFILE_ID = profileId, TODAYPLUSONE = todayPlus1Day });



                        var sqlUpdateReportHistory = "UPDATE REPORTING_HISTORY SET ID = :ID, REPORT_ID = :REPORT_ID, PROFILE_ID = :PROFILE_ID, LOC_CODE = :LOC_CODE, REPORTING_ORDER = :REPORTING_ORDER, REPORTING_SCHED = :REPORTING_SCHED, REPORTING_DATE = :REPORTING_DATE, REPORT_TO_USERID = :REPORT_TO_USERID, REPORT_USERNAME = :REPORT_USERNAME, PHOTO = :PHOTO, PHOTO_SCORE = :PHOTO_SCORE, PHOTO_REMARKS = :PHOTO_REMARKS, FINGERPRINT = :FINGERPRINT, FINGERPRINT_TMP = :FINGERPRINT_TMP, FINGER_SCORE = :FINGER_SCORE, FINGER_REMARKS = :FINGER_REMARKS, SIGNATURE = :SIGNATURE, REMARKS = :REMARKS, AFFEXPLAIN_FILENAME = :AFFEXPLAIN_FILENAME, AFFEXPLAIN_FILEBLOB = :AFFEXPLAIN_FILEBLOB,  CREATED_BY = :CREATED_BY, MODIFIED = :MODIFIED, MODIFIED_BY = :MODIFIED_BY, CREATED = :CREATED WHERE ID = :ID";

                       
                        byte[] photo = ResizeJpeg(720, 1366, ConvertToJpeg(GetBiometricsOnSubmit(txtSubjectPhotoBase64.Text)));
                       // byte[] finger = ConvertToJpeg(GetBiometricsOnSubmit(txtSubjectFingerprintBase64.Text));
                      //  byte[] signature = ConvertToJpeg(GetBiometricsOnSubmit(txtSubjectSignatureBase64.Text));
                       // byte[] fingerTemp = ConvertToJpeg(GetBiometricsOnSubmit(txtSubjectFingerprintTemplateBase64.Text));

                        List<REPORTING_HISTORY> historyToUpdate = new List<REPORTING_HISTORY>();

                        foreach (var his in history)
                        {

                            if (his.IsLate)
                            {
                                var fileNames = Request.Files.AllKeys.Where(w => w.Contains(his.REPORTING_SCHED.ToString("yyyyMMdd"))).ToList();
                                if (fileNames.Count > 0)
                                {
                                    // this will dynamically detect the upload control for each late reporting schedule
                                    var postedFile1 = Request.Files[fileNames[0]];
                                    var postedFile = Request.Files[fileNames[1]];

                                    if (postedFile.ContentLength == 0 || string.IsNullOrEmpty(postedFile.FileName))
                                    {
                                        continue;
                                    }

                                    his.AFFEXPLAIN_FILENAME = postedFile.FileName;
                                    his.AFFEXPLAIN_FILEBLOB = Modules.Module1.ConvertHttpPostedFileToByteArray(postedFile);
                                }
                                else
                                {
                                    // if no files detected do not update the schedule reporting
                                    continue;
                                }
                            }



                            his.LOC_CODE = _UserLocationCode;
                            his.REPORTING_DATE = now;
                            his.REMARKS = txtRemarks.Text;
                            his.REPORT_TO_USERID = _UserId;
                            his.REPORT_USERNAME = _UserName;
                            his.MODIFIED = now;
                            his.MODIFIED_BY = _UserId;


                             his.PHOTO = photo;
                            // his.PHOTO_SCORE = Convert.ToDecimal(spinPhotoScore.Value);
                            // his.PHOTO_REMARKS = txtPhotoRemarks.Text;
                            //  his.SIGNATURE = signature;

                            if (SubjectFingerprints.IsAnyMatched)
                            {
                                var hit = SubjectFingerprints.HitFingersResult.FirstOrDefault();

                               // his.FINGERPRINT = finger;
                               // his.FINGER_SCORE = Convert.ToDecimal(spinFingerScore.Value);
                               // his.FINGER_REMARKS = txtFingerRemarks.Text;
                               // his.FINGERPRINT_TMP = fingerTemp;

                                his.FINGERPRINT = hit.Image;
                                his.FINGER_SCORE = hit.Score;
                                his.FINGER_REMARKS = hit.Remarks;
                                his.FINGERPRINT_TMP = hit.MatchedTemplate;

                            }


                            historyToUpdate.Add(his);
                        }

                        connection.Execute(sqlUpdateReportHistory, historyToUpdate, transaction: trans);


                        var filebrgy = Request.Files.AllKeys.Where(w => w.Contains("uploadBrgy")).ToList();

                        if (filebrgy.Count > 0)
                        {
                            var postedFile = Request.Files[filebrgy[1]];

                            if (postedFile.ContentLength > 0 || !string.IsNullOrEmpty(postedFile.FileName))
                            {
                                var fileBrgyBytes = Modules.Module1.ConvertHttpPostedFileToByteArray(postedFile);
                                // THIS IS THE ADDENDUM FOR BRGY CLEARANCE

                                var brgy = GetBrgyClearance(reportId, connection);

                                if (brgy != null && brgy.FILE_BLOB == null)
                                {
                                    var sqlBrgy = "UPDATE INTEL_REPORTING_FILE SET FILE_BLOB = :FILE_BLOB, FILE_NAME = :FILE_NAME, MODIFIED = :MODIFIED, MODIFIED_BY = :MODIFIED_BY WHERE ID = :ID";

                                    brgy.FILE_BLOB = fileBrgyBytes;
                                    brgy.FILE_NAME = postedFile.FileName;
                                    brgy.MODIFIED = now;
                                    brgy.MODIFIED_BY = _UserId;

                                    connection.Execute(sqlBrgy, brgy, transaction: trans);

                                }

                            }



                        }



                        trans.Commit();

                        string script = "window.onload = function(){  SuccessReport() };";

                        ClientScript.RegisterStartupScript(this.GetType(), "SuccessMessage", script, true);


                    }
                    catch (Exception ex)
                    {
                        trans.Rollback();

                        string script = "window.onload = function(){  alert('" + ex.Message + "');  }";
                        ClientScript.RegisterStartupScript(this.GetType(), "ErrorMessage", script, true);
                    }


                }




                //var rowsAffected = connection.Execute(sql, data);
            }





        }


        byte[] GetBiometricsOnSubmit(string base64)
        {
            var r = base64.Replace("data:image/png;base64,", "");

            try
            {
                return Convert.FromBase64String(r);
            }
            catch (Exception)
            {
                return null;
            }
        }

        byte[] ConvertToJpeg(byte[] img)
        {
            try
            {
                using (MagickImage image = new MagickImage(img))
                {
                    image.Format = MagickFormat.Jpg;
                    return image.ToByteArray();
                }
            }
            catch (Exception ex)
            {
                return null;
            }

        }

        byte[] ResizeJpeg(int width, int height, byte[] img)
        {
            try
            {
                using (MagickImage image = new MagickImage(img))
                {
                    image.Resize(width, height);
                    image.Format = MagickFormat.Jpg;
                    return image.ToByteArray();
                }
            }
            catch (Exception ex)
            {
                return null;
            }

        }

        IEnumerable<REPORTING_HISTORY> GetActiveReporting(OracleConnection connection, string reportId, string profileId)
        {
            var today = DateTime.Now.Date;
            var todayPlus1Day = today.AddDays(1);
            var sql = "SELECT * FROM REPORTING_HISTORY WHERE REPORT_ID = :REPORT_ID AND PROFILE_ID = :PROFILE_ID AND REPORTING_DATE IS NULL AND REPORTING_SCHED < :TODAYPLUSONE";

            return connection.Query<REPORTING_HISTORY>(sql, new { REPORT_ID = reportId, PROFILE_ID = profileId, TODAYPLUSONE = todayPlus1Day });


        }

        IEnumerable<INTEL_REPORTING> GetReportDetails(OracleConnection conn, string reportId, string profileId)
        {
            var sql = "SELECT * FROM INTEL_REPORTING WHERE ID = :ID AND PROFILE_ID = :PROFILE_ID";

            return conn.Query<INTEL_REPORTING>(sql, new { ID = reportId, PROFILE_ID = profileId });
        }

        //int RequiredUpload(string reportId, string profileId)
        //{
        //    //
        //    using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
        //    {
        //        var sql = "SELECT COUNT(*) FROM REPORTING_HISTORY WHERE REPORTING_SCHED < SYSDATE  AND REPORT_ID = :REPORT_ID AND PROFILE_ID = :PROFILE_ID";


        //        return connection.QueryFirstOrDefault<int>(sql, new { REPORT_ID = reportId, PROFILE_ID = profileId });
        //    }
        //}


        void InsertReport(string reportId, string profileId, int order, DateTime sched, OracleConnection conn)
        {


            var sql = "INSERT INTO REPORTING_HISTORY (ID, REPORT_ID, PROFILE_ID, REPORTING_ORDER, REPORTING_SCHED, CREATED_BY, MODIFIED, MODIFIED_BY, CREATED) VALUES (:ID, :REPORT_ID, :PROFILE_ID, :REPORTING_ORDER, :REPORTING_SCHED, :CREATED_BY, :MODIFIED, :MODIFIED_BY, :CREATED)";


            var id = Guid.NewGuid().ToString("N");


            var data = new
            {

                ID = id,
                REPORT_ID = reportId,
                PROFILE_ID = profileId,
                REPORTING_ORDER = order,
                REPORTING_SCHED = sched,
                CREATED_BY = Session["USER_ID"],
                MODIFIED = DateTime.Now,
                MODIFIED_BY = Session["USER_ID"],
                CREATED = DateTime.Now,
            };


            conn.Execute(sql, data);

        }


        protected void cbPanelGetCapturedData_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            var pcname = Session["PCNAME"];

            if (pcname == null)
            {
                return;
            }

            var reportId = Request.QueryString["ID"];
            var profileId = Request.QueryString["ProfileId"];

            using (var conn = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {
                // ID, PCNAME, IPADDRESS, PHOTO, FINGERPRINT, TO_CLOB(FINGERPRINT_TMP), SIGNATURE, CREATED, MODIFIED
                var capturedData = conn.QueryFirstOrDefault<REPORTING_CAPTURED_DATA>("SELECT ID, PCNAME, IPADDRESS, PHOTO, FINGERPRINT, FINGERPRINT_TMP, SIGNATURE, CREATED, MODIFIED FROM REPORTING_CAPTURED_DATA WHERE PCNAME = :PCNAME", new { PCNAME = pcname });

                var subjectPhoto = conn.QueryFirstOrDefault<byte[]>("SELECT \"Photo\" FROM \"ProfilePhoto\" WHERE \"ProfileId\" = :PROFILEID ", new { PROFILEID = profileId });

                var subjectFingers = conn.QueryFirstOrDefault<ProfileFingerprint>("SELECT * FROM \"ProfileFingerprint\" WHERE \"ProfileId\" = :PROFILEID ", new { PROFILEID = profileId });


                var res = LuxandModules.DetectFace(LuxandModules.ConvertToBitmap(capturedData.PHOTO));

                imgPhoto.Value = res.FirstOrDefault().Image;
                imgFingerprint.Value = ConvertToJpeg(capturedData.FINGERPRINT);
                imgSignature.Value = ConvertToJpeg(capturedData.SIGNATURE);

                try
                {
                    var subjectFaces = Biometrics.LuxandModules.DetectFace(Biometrics.LuxandModules.ConvertToBitmap(Biometrics.LuxandModules.ConvertToJpeg(subjectPhoto)));

                    var capturedFaces = Biometrics.LuxandModules.DetectFace(Biometrics.LuxandModules.ConvertToBitmap(Biometrics.LuxandModules.ConvertToJpeg(capturedData.PHOTO)));

                    if (subjectFaces.Count() == 1 && capturedFaces.Count() == 1)
                    {
                        var face1 = subjectFaces.FirstOrDefault();
                        var face2 = capturedFaces.FirstOrDefault();

                        var score = Biometrics.LuxandModules.MatchFace(face1.Template, face2.Template);

                        spinPhotoScore.Value = score;
                        txtPhotoRemarks.Text = $"Matched:{score}";
                    }
                    else
                    {
                        txtPhotoRemarks.Text = $"No Face Detected";
                    }
                }
                catch (Exception ex)
                {

                }

                try
                {
                    var capturedFingerDataResult = Biometrics.DigitalPersonaModules.ImportRawFmd(capturedData.FINGERPRINT_TMP, Constants.Formats.Fmd.ISO, Constants.Formats.Fmd.ISO);

                    if (capturedFingerDataResult.ResultCode == Constants.ResultCode.DP_SUCCESS)
                    {
                        //var result = subjectFingers.Compare(capturedFingerDataResult.Data);

                        //foreach (var r in result)
                        //{
                        //    System.Diagnostics.Debug.WriteLine(r.FingerIndex + " | " + r.Score + " | " + r.IsMatch);
                        //}

                        //var matched = result.Where(w => w.IsMatch);

                        //if (matched.Count() > 0)
                        //{
                        //    var nearest = matched.OrderBy(o => o.Score).FirstOrDefault();

                        //    spinFingerScore.Value = nearest.Score;
                        //    txtFingerRemarks.Text = $"Matched:index[{nearest.FingerIndex}]";

                        //}
                        //else
                        //{
                        //    spinFingerScore.Value = -1;
                        //    txtFingerRemarks.Text = $"No Match Found";
                        //}

                    }
                }
                catch (Exception ex)
                {

                }











                txtSubjectPhotoBase64.Text = Convert.ToBase64String(capturedData.PHOTO);
                txtSubjectFingerprintBase64.Text = Convert.ToBase64String(capturedData.FINGERPRINT);
                txtSubjectSignatureBase64.Text = Convert.ToBase64String(capturedData.SIGNATURE);
                txtSubjectFingerprintTemplateBase64.Text = Convert.ToBase64String(capturedData.FINGERPRINT_TMP);




            }
        }

        protected void gridReportHistory_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "REPORTING_SCHED")
            {
                var grid = (ASPxGridView)sender;

                var sched = (DateTime)e.CellValue;

                var today = DateTime.Now.Date;

                var reportingDate = grid.GetRowValues(e.VisibleIndex, "REPORTING_DATE") as DateTime?;

                if (reportingDate == null)
                {
                    if (sched == today)
                    {
                        e.Cell.ForeColor = System.Drawing.Color.Green;
                        e.Cell.Font.Bold = true;
                    }
                    else if (sched < today)
                    {
                        e.Cell.ForeColor = System.Drawing.Color.Red;
                        e.Cell.Font.Bold = true;
                    }
                }
            }
        }


        INTEL_REPORTING_FILE GetBrgyClearance(string reportId, OracleConnection conn)
        {
            var sql = "SELECT * FROM INTEL_REPORTING_FILE WHERE REPORT_ID = :REPORT_ID AND FILE_TYPE = :FILE_TYPE";
            var data = new
            {
                REPORT_ID = reportId,
                FILE_TYPE = "BRGY_CLEARANCE",
            };

            var res = conn.QueryFirstOrDefault<INTEL_REPORTING_FILE>(sql, data);

            return res;



        }

   

        protected void btnSubmit_Click1(object sender, EventArgs e)
        {
            var reportId = Request.QueryString["ID"];
            var profileId = Request.QueryString["ProfileId"];
            Submit(reportId, profileId);
        }
    }
}
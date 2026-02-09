using BIIS_PORTAL.Biometrics;
using Dapper;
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
    public partial class Biometric_Identification : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (Session["DS_FACE_SOURCE"] != null)
            {
                gridFaceSource.DataSource = Session["DS_FACE_SOURCE"];
            }

        }



        protected void gridFaceSource_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            var values = e.Parameters.Split(' ');

            if (values[0] == "biomatch")
            {
                Session["DS_FACE_SOURCE"] = null;

                var imgBase64 = values[1].Remove(0, 22);

                byte[] bytes = Convert.FromBase64String(imgBase64);
                var image = (System.Drawing.Bitmap)((new System.Drawing.ImageConverter()).ConvertFrom(bytes));

                var res = LuxandModules.DetectFace(image);



                gridFaceSource.DataSource = res;
                gridFaceSource.DataBind();
                Session["DS_FACE_SOURCE"] = res;

                if (res.Count() < 1)
                {
                    gridFaceSource.JSProperties["cpNoFaceDetected"] = "No Face Detected";
                }



            }
        }

        protected void upload1_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            var bm = LuxandModules.ConvertToBitmap(e.UploadedFile.FileBytes);

            var res = LuxandModules.DetectFace(bm);

            Session["DS_FACE_SOURCE"] = null;

            gridFaceSource.DataSource = res;
            gridFaceSource.DataBind();
            Session["DS_FACE_SOURCE"] = res;

            if (res.Count() < 1)
            {
                gridFaceSource.JSProperties["cpNoFaceDetected"] = "No Face Detected";
            }
        }

        protected void gridFaceResult_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            
            var faceSource = gridFaceSource.GetRowValues(gridFaceSource.FocusedRowIndex, "Image") as byte[];

            if (faceSource == null)
            {
                return;
            }

            var bm = LuxandModules.ConvertToBitmap(faceSource);
            var res = LuxandModules.DetectFace(bm);

            var srcTmp = res.FirstOrDefault();

            if (srcTmp == null)
            {
                return;
            }

            using (var connection = new OracleConnection(ConfigurationManager.ConnectionStrings["CONN_INTEL_DIV"].ConnectionString))
            {

                string sql = "";

                // ALL PHOTO

                if (Convert.ToString(cboIsReportee.Value) == "1")
                {
                    // with Reporting Only
                    sql = "SELECT \"Profile\".\"ProfileId\",  \"Profile\".\"FullName\", \"Profile\".\"Alias\",   \"ProfilePhoto\".\"Photo\" FROM \"ProfilePhoto\"  INNER JOIN \"Profile\"  ON \"ProfilePhoto\".\"ProfileId\" = \"Profile\".\"ProfileId\"  INNER JOIN INTEL_REPORTING ON \"Profile\".\"ProfileId\" = INTEL_REPORTING.PROFILE_ID WHERE INTEL_REPORTING.STATUS = 'ACTIVE'";
                }
                else if(Convert.ToString(cboIsReportee.Value) == "0")
                {
                    sql = "SELECT  \"Profile\".\"ProfileId\", \"Profile\".\"FullName\",  \"Profile\".\"Alias\", \"ProfilePhoto\".\"Photo\" FROM \"Profile\", \"ProfilePhoto\" INNER JOIN \"Profile\" ON \"ProfilePhoto\".\"ProfileId\" = \"Profile\".\"ProfileId\"";
                }
                else
                {
                    return;
                }





                var dr = connection.ExecuteReader(sql);
                List<FaceResult> ds = new List<FaceResult>();

                while (dr.Read())
                {
                    var f = new FaceResult();
                    f.ProfileId = Convert.ToString( dr.GetValue(0));
                    f.FullName = Convert.ToString(dr.GetValue(1));
                    f.Alias = Convert.ToString(dr.GetValue(2));
                    f.Photo = dr.GetValue(3) as byte[];

                    f.Match(srcTmp.Template);

                    if (f.Score >= Convert.ToInt32(spinScore.Value))
                    {
                        ds.Add(f);
                    }
                }

                gridFaceResult.DataSource = ds.OrderByDescending(o => o.Score);
                gridFaceResult.DataBind();

            }





        }
    }


    public class FaceResult
    {


        public void Match(byte[] faceTemplate)
        {
            if (faceTemplate == null)
            {
                return;
            }

            if (Photo == null)
            {
                return;
            }

            try
            {
                var dbBitmap = LuxandModules.ConvertToBitmap(Photo);

                if (dbBitmap == null)
                {
                    return;
                }

                var res = LuxandModules.DetectFace(dbBitmap);

                var dbTmp = res.FirstOrDefault();

                if (dbTmp == null)
                {
                    return;
                }

                Score = LuxandModules.MatchFace(faceTemplate, dbTmp.Template) * 100;




            }
            catch (Exception ex)
            {
            }




        }

        public string ProfileId { get; set; }
        public string FullName { get; set; }
        public string Alias { get; set; }
        public byte[] Photo { get; set; }
        public float Score { get; set; }



    }
}
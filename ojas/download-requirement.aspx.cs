using BI_Ojas.Models.Models;
using BIIS_PORTAL.ojas.Repositories;
using Ionic.Zip;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ojas
{
    public partial class download_requirement : System.Web.UI.Page
    {
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_ID"] == null)
                return;

            string action = Request.QueryString["action"];
            try
            {
                switch (action)
                {
                    case "download_file":
                        {
                            string ojaFileId = Convert.ToString(Request.QueryString["ojaFileId"]);
                            OjaFile ojaFile = await OjaFileRepository.GetAsync(ojaFileId);

                            if (ojaFile == null) throw new HttpException(404, "Page not found");

                            BIIS_PORTAL.ojas.Models.OjaMstr ojaMstr = await OjaMstrRepository.GetAsync(ojaFile.APPLIC_ID);

                            if (ojaMstr == null) throw new HttpException(404, "Page not found");

                            int periodIndex = ojaFile.FILENAME.LastIndexOf('.');
                            string fileExt = ojaFile.FILENAME.Substring(periodIndex);
                            Response.Clear();
                            Response.ContentType = ojaFile.FILE_TYPE;
                            Response.AddHeader("content-disposition", $"attachment; filename={ojaFile.NAME}_{ojaMstr.LAST_NAME}_{ojaMstr.FIRST_NAME}_{ojaMstr.MIDDLE_NAME}{fileExt}");
                            Response.AddHeader("content-length", ojaFile.FILE_BLOB.Length.ToString());
                            Response.BinaryWrite(ojaFile.FILE_BLOB);
                            await Response.FlushAsync();
                            Response.Close();
                            return;
                        }
                    case "download_zip":
                        {
                            string applicId = Convert.ToString(Request.QueryString["applicId"]);
                            BIIS_PORTAL.ojas.Models.OjaMstr ojaMstr = await OjaMstrRepository.GetAsync(applicId);

                            if (ojaMstr == null) throw new HttpException(404, "Page not found");

                            List<OjaFile> ojaFileList = await OjaFileRepository.GetAllByApplicIdAsync(applicId);
                            if (ojaFileList == null) throw new HttpException(404, "Page not found");

                            var zip = new ZipFile();
                            foreach (var ojaFile in ojaFileList)
                            {
                                int periodIndex = ojaFile.FILENAME.LastIndexOf('.');
                                string fileExt = ojaFile.FILENAME.Substring(periodIndex);
                                zip.AddEntry($"{ojaFile.NAME}{fileExt}", ojaFile.FILE_BLOB);
                            }

                            using (var output = new MemoryStream())
                            {
                                zip.Save(output);
                                byte[] zipBytes = output.ToArray();
                                Response.Clear();
                                Response.ContentType = "application/zip";
                                Response.AddHeader("content-disposition", $"attachment; filename={ojaMstr.LAST_NAME}_{ojaMstr.FIRST_NAME}_{ojaMstr.MIDDLE_NAME}.zip");
                                Response.AddHeader("content-length", zipBytes.Length.ToString());
                                Response.BinaryWrite(zipBytes);
                                await Response.FlushAsync();
                                Response.Close();
                                return;
                            }
                        }
                    case "download_bulk":
                        {
                            string requirement = Convert.ToString(Request.QueryString["requirement"]);
                            string[] applicIds = Session["OJAS_APPLIC_IDS"] as string[];

                            if (applicIds == null || applicIds.Length == 0) return;

                            List<BIIS_PORTAL.ojas.Models.OjaMstr> ojaMasterList = await OjaMstrRepository.GetAllByWhereInApplicIdsAndRequirementAsync(applicIds, requirement);

                            var zip = new ZipFile();
                            foreach (var ojaMstr in ojaMasterList)
                            {

                                int periodIndex = ojaMstr.OjaFile.FILENAME.LastIndexOf('.');
                                string fileExt = ojaMstr.OjaFile.FILENAME.Substring(periodIndex);
                                zip.AddEntry($"{ojaMstr.LAST_NAME}_{ojaMstr.FIRST_NAME}_{ojaMstr.MIDDLE_NAME}{fileExt}", ojaMstr.OjaFile.FILE_BLOB);
                            }

                            using (var output = new MemoryStream())
                            {
                                zip.Save(output);
                                byte[] zipBytes = output.ToArray();
                                Response.Clear();
                                Response.ContentType = "application/zip";
                                Response.AddHeader("content-disposition", $"attachment; filename={requirement}.zip");
                                Response.AddHeader("content-length", zipBytes.Length.ToString());
                                Response.BinaryWrite(zipBytes);
                                await Response.FlushAsync();
                                Response.Close();
                            }
                            return;
                        }
                }
            }
            catch (Exception exception)
            {
                var errorLogsException = new ErrorExceptionLogs
                {
                    EXCEPTION_STRING = Convert.ToString(exception),
                    EXCEPTION_MESSAGE = exception.Message,
                    CREATED_BY = Convert.ToString(Session["USER_ID"]),
                    CREATED_AT = DateTime.Now
                };
                await ErrorExceptionLogsRepository.InsertAsync(errorLogsException);
            }
        }
    }
}
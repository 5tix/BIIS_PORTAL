using BI_Ojas.Models.Models;
using BIIS_PORTAL.ojas.Models;
using BIIS_PORTAL.ojas.Repositories;
using DevExpress.Data.Filtering;
using DevExpress.Web;
using Ionic.Zip;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ojas
{
    public partial class manage_applicants_v2 : System.Web.UI.Page
    {
       
        protected async void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (gvApplicants.Columns["DATE_CREATED"] is GridViewDataColumn colDateCreated)
                {
                    var dateCreatedOperandProperty = new OperandProperty(colDateCreated.FieldName);
                    var criteriaOperator = dateCreatedOperandProperty >= DateTime.Now.Date & dateCreatedOperandProperty < DateTime.Now.Date.AddDays(1);
                    gvApplicants.FilterExpression = Convert.ToString(criteriaOperator);
                }
            }

            List<BIIS_PORTAL.ojas.Models.OjaMstr> applicants = await OjaMstrRepository.GetAllAsync();

            foreach (var applicant in applicants)
            {
                applicant.POB_PROVINCE_LABEL = applicant.LkPhProvince.PROVDESC;
                applicant.POB_MUNICIPALITY_LABEL = applicant.LkPhCityMun.CITYMUNDESC;
            }

            gvApplicants.DataSource = applicants;
            gvApplicants.DataBind();
        }

        protected async void cpDownloadBulk_Callback(object sender, CallbackEventArgsBase e)
        {
            try
            {
                List<object> applicIdsList = gvApplicants.GetSelectedFieldValues("APPLIC_ID");
                string[] applicIdsArr = new string[applicIdsList.Count];
                for (int i = 0; i < applicIdsList.Count; i++)
                {
                    applicIdsArr[i] = Convert.ToString(applicIdsList[i]);
                }

                Session["OJAS_APPLIC_IDS"] = applicIdsArr;
                // ASPxWebControl.RedirectOnCallback($"manage-applicants-v2.aspx?action=download_bulk&requirement={cmbListOfRequirements.Value}");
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

        protected void gvApplicants_CustomUnboundColumnData(object sender, ASPxGridViewColumnDataEventArgs e)
        {
            if (e.Column.FieldName != "FULL_NAME") return;
            string firstName = Convert.ToString((e.GetListSourceFieldValue("FIRST_NAME")));
            string middleName = Convert.ToString((e.GetListSourceFieldValue("MIDDLE_NAME")));
            string lastName = Convert.ToString((e.GetListSourceFieldValue("LAST_NAME")));
            e.Value = $"{lastName}, {firstName} {middleName}";
        }

        protected void gvDocumentRequirements_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var gvMasterDetail = (ASPxGridView)sender;
            string id = gvMasterDetail.GetMasterRowKeyValue().ToString();
            gvMasterDetail.DataSource = Task.Run(async () => await OjaFileRepository.GetAllByApplicIdAsync(id)).Result;
        }
    }
}
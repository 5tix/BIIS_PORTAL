using DevExpress.Export;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using System;
using System.Collections.Generic;

namespace BIIS_PORTAL.oja
{
    public partial class manage_applicants : System.Web.UI.Page
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            dateFrom.Date = DateTime.Today.AddDays(-15);
            dateTo.Date = DateTime.Today;
        }
        protected void Page_Load(object sender, EventArgs e)
        {

            //datasrcApplicants.SelectCommand = String.Format("SELECT OJA_MSTR.APPLIC_ID, OJA_MSTR.APPLIC_DATE, OJA_MSTR.JOB_GROUP_NAME, OJA_MSTR.JOB_ITEM_NAME, OJA_MSTR.APPLIC_TYPE, OJA_MSTR.APPLIC_EXAM_LOC, OJA_MSTR.USER_ID, OJA_MSTR.FULLNAME, PDS_PERSONAL.EMAIL, PDS_PERSONAL.MOBILE_NO, EDUC_COURSES.LEVELS, EDUC_COURSES.COURSES, ELIG_NAMES.LGBTS FROM OJA_MSTR INNER JOIN PDS_PERSONAL ON PDS_PERSONAL.USER_ID = OJA_MSTR.USER_ID INNER JOIN EDUC_COURSES ON EDUC_COURSES.USER_ID = OJA_MSTR.USER_ID INNER JOIN ELIG_NAMES ON ELIG_NAMES.USER_ID = OJA_MSTR.USER_ID WHERE TRUNC(APPLIC_DATE) BETWEEN TRUNC(TO_DATE('{0}','DD-MM-YYYY')) AND TRUNC(TO_DATE('{1}','DD-MM-YYYY')) ORDER BY OJA_MSTR.APPLIC_DATE DESC", dateFrom.Text, dateTo.Text);

            datasrcApplicants.SelectCommand = String.Format("SELECT OJA_MSTR.APPLIC_ID, OJA_MSTR.APPLIC_STATUS, OJA_MSTR.APPLIC_DATE, OJA_MSTR.JOB_GROUP_NAME, OJA_MSTR.JOB_ITEM_NAME, OJA_MSTR.APPLIC_TYPE, OJA_MSTR.APPLIC_EXAM_LOC, OJA_MSTR.USER_ID, OJA_MSTR.FULLNAME, OJA_MSTR.UP_BY_USER_ID, OJA_MSTR.UP_BY_FULLNAME, OJA_MSTR.UP_DATE, PDS_PERSONAL.EMAIL, PDS_PERSONAL.MOBILE_NO FROM PDS_PERSONAL INNER JOIN OJA_MSTR ON PDS_PERSONAL.USER_ID = OJA_MSTR.USER_ID WHERE TRUNC(APPLIC_DATE) BETWEEN TRUNC(TO_DATE('{0}','DD-MM-YYYY')) AND TRUNC(TO_DATE('{1}','DD-MM-YYYY')) ORDER BY OJA_MSTR.APPLIC_DATE DESC", dateFrom.Text, dateTo.Text);
        }
        protected void gridviewApplicants_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
        {
            if (Session["USER_ID"] == null)
            {
                e.Cancel = true;
                return;
            }
            e.NewValues["UP_BY_USER_ID"] = Session["USER_ID"];
            e.NewValues["UP_BY_FULLNAME"] = Session["FULLNAME"];
            e.NewValues["UP_DATE"] = DateTime.Now;
        }
        protected void gridviewEligibility_BeforePerformDataSelect(object sender, EventArgs e)
        {
            Session["OJA_APPLICANT_USER_ID"] = (sender as ASPxGridView).GetMasterRowFieldValues("USER_ID");
        }
        //protected void cbDetailReport_Callback(object source, CallbackEventArgs e)
        //{
        //    List<object> fieldValues = gridviewApplicants.GetSelectedFieldValues("USER_ID");
        //    if (fieldValues.Count < 1)
        //    {
        //        e.Result = "0";
        //        return;
        //    }

        //    Session["OJA_DETAIL_REPORT_PARAM_USER_ID"] = fieldValues.ToArray();
        //    e.Result = "1";
        //}
        protected void cbPDS_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            List<object> fieldValues = gridviewApplicants.GetSelectedFieldValues("USER_ID");
            if (fieldValues.Count < 1)
            {
                e.Result = "0";
                return;
            }
            Session["OJA_PDS_PARAM_USER_ID"] = fieldValues.ToArray();
            e.Result = "1";
        }

        //protected void gridviewApplicants_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        //{
        //    xportr.GridViewID = "gridviewApplicants";
        //    xportr.FileName = "Applicant_List_" + DateTime.Now.ToString("yyyyMMdd");
        //    switch (e.Item.Name)
        //    {
        //        case "ExportToPDF":
        //            xportr.WritePdfToResponse();
        //            break;
        //        case "ExportToXLS":
        //            xportr.WriteXlsToResponse();
        //            break;
        //        case "ExportToXLSX":
        //            xportr.WriteXlsxToResponse();
        //            break;
        //        default:
        //            break;
        //    }
        //}
    }
}
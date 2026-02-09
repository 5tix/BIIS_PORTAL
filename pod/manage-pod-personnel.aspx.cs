using DevExpress.Export;
using DevExpress.XtraPrinting;
using System;
using System.Collections.Generic;

namespace BIIS_PORTAL.pod
{
    public partial class manage_pod_personnel : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            xportr.FileName = "POD_Personnel_List" + DateTime.Now.ToString("yyyyMMdd");
        }

        protected void ExportXlsx_Click(object sender, EventArgs e)
        {
            xportr.WriteXlsxToResponse(new XlsxExportOptionsEx() { ExportType = ExportType.WYSIWYG });
        }

        protected void cbPDS_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            List<object> fieldValues = gridviewEmployee.GetSelectedFieldValues("USER_ID");

            if (fieldValues.Count < 1)
            {
                e.Result = "0";
                return;
            }

            Session["PERSONNEL_PDS_PARAM_USER_ID"] = fieldValues.ToArray();
            e.Result = "1";
        }

        protected void gridviewEmployee_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "gridviewEmployee";
            xportr.FileName = "POD_Personnel_List" + DateTime.Now.ToString("yyyyMMdd");
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }

        protected void gridviewEmployeeCourses_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            xportr.GridViewID = "gridviewEmployeeCourses";
            xportr.FileName = "Employee_List_Educ_Elig" + DateTime.Now.ToString("yyyyMMdd");
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    xportr.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    xportr.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    xportr.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }
        }
    }
}
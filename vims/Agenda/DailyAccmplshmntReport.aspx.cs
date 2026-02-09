using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using BIIS_PORTAL.vims.Agenda.Model;
using BIIS_PORTAL.vims.Agenda.Helper;
using BIIS_PORTAL.vims.Agenda.DataAccessLib;

using System.Configuration;
using DevExpress.Web;
using System.Data;
using DevExpress.XtraPrinting.Localization;

namespace BIIS_PORTAL.vims.Agenda
{
    public partial class DailyAccmplshmntReport : System.Web.UI.Page
    {
        string startDate = string.Empty;
        string endDate = string.Empty;
        protected void Page_Load(object sender, EventArgs e)
        {
            GridViewFeaturesHelper.SetupGlobalGridViewBehavior(grdVwApprovedTransmittal);

            dteToImput.DateRangeSettings.MinDayCount = Convert.ToInt32(seMinDayCount.Value);
            int maxDayCount = Convert.ToInt32(seMaxDayCount.Value);

            if (maxDayCount > 0 && maxDayCount < dteToImput.DateRangeSettings.MinDayCount)
                maxDayCount = dteToImput.DateRangeSettings.MinDayCount;

            dteToImput.DateRangeSettings.MaxDayCount = maxDayCount;
            seMaxDayCount.Value = dteToImput.DateRangeSettings.MaxDayCount;

            if (IsPostBack || IsCallback)
            {
                startDate = dteFromImput.Text;
                endDate = dteToImput.Text;

                SQL_GRID_VIEW_DAILYACCOMP.SelectCommand = string.Format("SELECT DISTINCT APPLIC_ID, APPLICANT_NAME, BDATE, NATIONALITY, VISA_TYPE, AGENDA_DATE, MORNO, MORAMT, EORNO, EORAMT, usrMstr.USERNAME as IMPLEMENTOR " +
                    " FROM BIVIMSDB.AGENDA_LIST angdLst INNER JOIN BIVIMSDB.VISA_ISSUED vsIssd ON angdLst.APPLIC_ID = vsIssd.APPLIC_ID " +
                    " INNER JOIN BIVIMSDB.APPLIC_MSTR applcMstr ON angdLst.APPLIC_ID = applcMstr.APPLIC_ID  INNER JOIN BIVIMSDB.USER_MSTR usrMstr ON usrMstr.USER_ID = vsIssd.ISSUEDBY " +
                    " INNER JOIN BIVIMSDB.OREXPR ore ON angdLst.APPLIC_ID = ore.APPLIC_ID INNER JOIN BIVIMSDB.ORMISC orm ON angdLst.APPLIC_ID = orm.APPLIC_ID " +
                    " WHERE AGENDA_DATE BETWEEN TO_DATE('{0}', 'MM/dd/yyyy') AND TO_DATE('{1}', 'MM/dd/yyyy')", startDate, endDate);
                grdVwIODailyAccompReport.DataBind();

                SQL_GRID_VIEW_TRANSMITTAL.SelectCommand = string.Format("SELECT DISTINCT FOLDER_NO, APPLIC_ID, APPLICANT_NAME, BDATE, NATIONALITY, PETITIONER, VISA_TYPE, apprvl.DATEACTION AS DATEACTION , vsIssd.ISSUEDATE as ISSUEDATE "+
                    " FROM BIVIMSDB.AGENDA_LIST angdLst INNER JOIN BIVIMSDB.VISA_ISSUED vsIssd ON angdLst.APPLIC_ID = vsIssd.APPLIC_ID INNER JOIN BIVIMSDB.APPROVAL apprvl ON angdLst.APPLIC_ID = apprvl.APPLIC_ID "+
                    " WHERE AGENDA_DATE BETWEEN TO_DATE('{0}', 'MM/dd/yyyy') AND TO_DATE('{1}', 'MM/dd/yyyy') AND apprvl.ACTION = 'APPROVED VISA'", startDate, endDate);
                grdVwApprovedTransmittal.DataBind();
            }
        }

        protected void agenda_Grid_Callback_Panel_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (e.Parameter.Equals("Search"))
            {
                startDate = dteFromImput.Text;
                endDate = dteToImput.Text;

                SQL_GRID_VIEW_DAILYACCOMP.SelectCommand = string.Format("SELECT DISTINCT APPLIC_ID, APPLICANT_NAME, BDATE, NATIONALITY, VISA_TYPE, AGENDA_DATE, MORNO, MORAMT, EORNO, EORAMT, usrMstr.USERNAME as IMPLEMENTOR " +
                    " FROM BIVIMSDB.AGENDA_LIST angdLst INNER JOIN BIVIMSDB.VISA_ISSUED vsIssd ON angdLst.APPLIC_ID = vsIssd.APPLIC_ID "+
                    " INNER JOIN BIVIMSDB.APPLIC_MSTR applcMstr ON angdLst.APPLIC_ID = applcMstr.APPLIC_ID  "+
                    " INNER JOIN BIVIMSDB.USER_MSTR usrMstr ON usrMstr.USER_ID = vsIssd.ISSUEDBY "+
                    " INNER JOIN BIVIMSDB.OREXPR ore ON angdLst.APPLIC_ID = ore.APPLIC_ID "+
                    " INNER JOIN BIVIMSDB.ORMISC orm ON angdLst.APPLIC_ID = orm.APPLIC_ID "+
                    " WHERE AGENDA_DATE BETWEEN TO_DATE('{0}', 'MM/dd/yyyy') AND TO_DATE('{1}', 'MM/dd/yyyy')", startDate, endDate);
                grdVwIODailyAccompReport.DataBind();
            }
        }

        protected void grdVwIODailyAccompReport_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            export_IOReport.GridViewID = "grdVwIODailyAccompReport";
            export_IOReport.FileName = "IO_Daily_Accomplisnment_Report" + DateTime.Now.ToString("yyyyMMdd");
            export_IOReport.PageFooter.Center = PreviewLocalizer.GetString(PreviewStringId.PageInfo_PageNumberOfTotal);

            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    export_IOReport.WritePdfToResponse();
                    break;
                case "ExportToXLS":
                    export_IOReport.WriteXlsToResponse();
                    break;
                case "ExportToXLSX":
                    export_IOReport.WriteXlsxToResponse();
                    break;
                default:
                    break;
            }            
        }
        protected void grdVwApprovedTransmittal_CustomCallback(object sender, ASPxGridViewCustomCallbackEventArgs e)
        {
            string connections = ConfigurationManager.ConnectionStrings["BOC_Agenda"].ConnectionString;
            AggendaTransaction transaction = new AggendaTransaction();
            List<AggendaList> aggndLst = new List<AggendaList>();
            var startDate = dteFromImput.Text;
            var endDate = dteToImput.Text;

            if (e.Parameters.Equals("Search"))
            {
                SQL_GRID_VIEW_TRANSMITTAL.SelectCommand = string.Format("SELECT DISTINCT FOLDER_NO, APPLIC_ID, APPLICANT_NAME, BDATE, NATIONALITY, PETITIONER, VISA_TYPE, apprvl.DATEACTION AS DATEACTION, vsIssd.ISSUEDATE as ISSUEDATE "+
                    " FROM BIVIMSDB.AGENDA_LIST angdLst INNER JOIN BIVIMSDB.VISA_ISSUED vsIssd ON angdLst.APPLIC_ID = vsIssd.APPLIC_ID INNER JOIN BIVIMSDB.APPROVAL apprvl ON angdLst.APPLIC_ID = apprvl.APPLIC_ID "+
                    " WHERE AGENDA_DATE BETWEEN TO_DATE('{0}', 'MM/dd/yyyy') AND TO_DATE('{1}', 'MM/dd/yyyy') AND apprvl.ACTION = 'APPROVED VISA'", startDate, endDate);
                grdVwApprovedTransmittal.DataBind();
                grdVwApprovedTransmittal.SettingsBehavior.AllowSelectByRowClick = true;

                aggndLst = transaction.Get_All_AggendaList_Current(startDate, endDate, connections);

                Session["SlctdListAggenda"] = aggndLst;
            }            
        }


        protected void grdVwIODailyAccompReport_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (e.Column.Caption == "NO")
            {
                e.DisplayText = e.VisibleIndex.ToString();
            }
        }

        protected void ASPxCallbackPanel_ResultDailyRprt_Callback(object sender, CallbackEventArgsBase e)
        {
            string sType = string.Empty;
            if (e.Parameter.Equals("Print"))
            {
                xrDailyAccomplishmentReport report = new xrDailyAccomplishmentReport();
                List<AggendaList> aggndList = new List<AggendaList>();
                List<AggendaList> selAggndList = new List<AggendaList>();
                List<AggendaList> selectedLst = new List<AggendaList>();
                int count = 1;
                string ssnType = string.Empty;
                aggndList = (List<AggendaList>)Session["SlctdListAggenda"];

                // Get Selected row via checked value
                List<Object> applcIdList = grdVwApprovedTransmittal.GetSelectedFieldValues(new string[] { "APPLIC_ID" });
                List<Object> Type = grdVwApprovedTransmittal.GetSelectedFieldValues(new string[] { "VISA_TYPE" });

                foreach (var tp in Type)
                {
                    sType = tp.ToString();
                }

                if (sType.Contains("9D"))
                {
                    ssnType = "APPROVED 9(G) COMMERCIAL VISA";
                }

                if (sType.Contains("9G"))
                {
                    ssnType = "APPROVED 9(D) COMMERCIAL VISA";
                }

                if (sType.Contains("13A"))
                {
                    ssnType = "APPROVED 13(A) COMMERCIAL VISA";
                }

                if (sType.Contains("13C"))
                {
                    ssnType = "APPROVED 13(C) COMMERCIAL VISA";
                }

                if (sType.Contains("13G"))
                {
                    ssnType = "APPROVED 13(G) COMMERCIAL VISA";
                }

                foreach (var applcIdsel in applcIdList)
                {
                    var aggndRec = aggndList.Where(x => x.APPLIC_ID.Equals(applcIdsel)).ToList();

                    

                    foreach (AggendaList list in aggndRec)
                    {
                        list.RNUMBER = count++;
                        list.SessionType = ssnType;
                        selAggndList.Add(list);
                    }
                }

                Session["DailyAccomplishmentList"] = selAggndList;
                Popup_spltrResultDailyRprt.ContentUrl = "~/vims/Agenda/DailyAccomplishmentViewReport.aspx";
                Popup_spltrResultDailyRprt.ShowOnPageLoad = true;
            }
        }
    }
}
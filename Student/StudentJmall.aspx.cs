using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using System.Drawing;
using DevExpress.XtraReports.UI;

namespace BIIS_PORTAL.Student
{
    public partial class StudentJmall : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                generate();
            }
            else
            {
                
            }
            
        }

        public void generate()
        {
            string tempquery;

            tempquery = "SELECT B.LASTNAME AS LASTNAME, B.FIRSTNAME AS FIRSTNAME, B.MIDDLENAME AS MIDDLENAME, '' AS PASSPORT, TO_CHAR(B.BDATE,'DD MON YYYY') AS BIRTHDATE, D.CTRY_NAME AS CITIZENSHIP, A.APPLIC_ID AS APPLIC_ID, E.VALID_UNTIL AS VALIDITY, E.SSP_NO AS SSP_NO, E.COURSE AS COURSE, G.NAME AS SCHOOL, H.MORNO AS MISC, I.EORNO AS EXPRESS, TO_CHAR(H.MORDATE,'DD MON YYYY') AS ORDATE ";
            //tempquery += " FROM APPLIC_MSTR A, PROFILE_MSTR B, CITIZENSHIP D, PERMIT E, SCHOOL_DETAILS G, ORMISC H, OREXPR I, SSP_MSTR J ";
            tempquery += " FROM CEBU_JCM_APPLIC_MSTR A, CEBU_JCM_PROFILE_MSTR B, CITIZENSHIP D, CEBU_JCM_PERMIT E, SCHOOL_DETAILS G, CEBU_JCM_ORMISC H, CEBU_JCM_OREXPR I, CEBU_JCM_SSP_MSTR J ";
            tempquery += " WHERE A.APPLIC_ID = E.APPLIC_ID AND A.APPLIC_ID = H.APPLIC_ID AND A.APPLIC_ID = I.APPLIC_ID AND A.APPLIC_ID = J.APPLIC_ID AND E.APPLIC_ID = H.APPLIC_ID AND E.APPLIC_ID = I.APPLIC_ID AND E.APPLIC_ID = J.APPLIC_ID AND H.APPLIC_ID = I.APPLIC_ID AND H.APPLIC_ID = J.APPLIC_ID AND J.APPLIC_ID = I.APPLIC_ID AND A.PROFILE_ID = B.PROFILE_ID AND B.CTRY_CITZ = D.CTRY_CODE3 AND J.SCHOOL_ID = G.SCHOOL_ID ";
            tempquery += string.Format(" AND (TRUNC(H.MORDATE) BETWEEN TRUNC(TO_DATE('{0}', 'MM/dd/yyyy')) AND TRUNC(TO_DATE('{1}', 'MM/dd/yyyy'))) ORDER BY H.MORDATE, G.NAME", txtDateFrom.Text, txtDateUntil.Text);
            SqlDataSource1.SelectCommand = tempquery;
            gridjmall.DataBind();
        }

        protected void jmall_callbackpanel_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            generate();
        }

        protected void callbackExport_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
           
            gridexporter.WriteXlsToResponse();
        }

        protected void gridjmall_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    gridexporter.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    gridexporter.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    gridexporter.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }
    }
}
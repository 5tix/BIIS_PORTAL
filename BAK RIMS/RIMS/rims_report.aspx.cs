using DevExpress.Data.Filtering;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.RIMS
{
    public partial class rims_report : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
            var a = date_from.Text;
            var b = date_to.Text;
           
            Session["DATE_FROMD"] = a;
            Session["DATE_TOD"] = b;


        

            if (IsPostBack)
              {
                SQL_VIMS_data.SelectCommand = string.Format("SELECT APPLIC_MSTR.APPLIC_ID, APPLIC_TYPE.APPLIC_DESC, PROFILE_MSTR.LASTNAME || ','|| PROFILE_MSTR.FIRSTNAME || '' || PROFILE_MSTR.MIDDLENAME AS FULLNAME, PROFILE_MSTR.BDATE, PROFILE_MSTR.GENDER, PROFILE_MSTR.CTRY_CITZ, PAYMENT_TYPE.TRANS_DESC, APPROVAL.VALIDUNTIL FROM  BIVIMSDBA.APPLIC_MSTR FULL OUTER JOIN BIVIMSDBA.APPROVAL ON APPLIC_MSTR.APPLIC_ID = APPROVAL.APPLIC_ID  INNER JOIN BIVIMSDBA.PROFILE_MSTR ON APPLIC_MSTR.PROFILE_ID = PROFILE_MSTR.PROFILE_ID INNER JOIN BIVIMSDBA.APPLIC_TYPE ON APPLIC_MSTR.APPLIC_CODE = APPLIC_TYPE.APPLIC_CODE FULL OUTER JOIN BIVIMSDBA.PAYMENT_TYPE ON APPLIC_MSTR.TRANS_CODE = PAYMENT_TYPE.TRANS_ID WHERE APPLIC_MSTR.STATUS_CODE = '051' AND APPLIC_MSTR.APPLIC_CODE IN ('076','077','099','066','047','048','049','031','003','004','022','023','027','028','057','058','061','063','067','069','068','073','095','096','097','098','074','075') AND APPLIC_MSTR.DATERCVD BETWEEN TO_DATE('{0}', 'MM/DD/YYYY') AND TO_DATE('{1}', 'MM/DD/YYYY')", a , b);
                grid_PROFILE_info.DataSourceID = "SQL_VIMS_data";
                grid_PROFILE_info.DataBind();
            }
        }
        protected void grid_PROFILE_info_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            switch (e.Item.Name)
            {
                case "ExportToPDF":
                    expo_records.WritePdfToResponse();

                    break;
                case "ExportToXLS":
                    expo_records.WriteXlsToResponse();

                    break;
                case "ExportToXLSX":
                    expo_records.WriteXlsxToResponse();

                    break;
                default:
                    break;
            }
        }

        protected void cb_printrecords_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {
            List<object> value_remarks = grid_PROFILE_info.GetSelectedFieldValues(new string[] { "APPLIC_ID" , "FULLNAME", "BDATE" , "CTRY_CITZ" , "VALIDUNTIL"});

          
            Session["transmit_data"] = value_remarks;


            //get application_desc


            GridViewDataColumn col = grid_PROFILE_info.Columns["APPLIC_DESC"] as GridViewDataColumn;
            string filter = col.FilterExpression;

            string filterValue = string.Empty;
            CriteriaOperator criteria = CriteriaOperator.Parse(filter);

            if (criteria is BinaryOperator)
            {
                filterValue = ((criteria as BinaryOperator).RightOperand as OperandValue).Value.ToString();
            }
            Session["application_desc"] = filterValue;

            Session["text_desc"] = txt_desc.Text;
            Session["note_fullname"] = notename.Text;






        }



       
    }
}
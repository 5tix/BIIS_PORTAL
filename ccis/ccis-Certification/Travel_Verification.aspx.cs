using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ccis.ccis_Certification
{
    public partial class Travel_Verification : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) {

                travel_verification();
            }
           
        }

        protected void cb_travel_searc_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            travel_verification();
        }

        public void travel_verification()
        {
            // string BDATE = Convert.ToDateTime(txt_bdate.Text).ToString("dd-MMM-yy").ToUpper();
            string passport_no = "";
            string condition_name = "";
            string birthdate1 = "";
            condition_name = string.Format(" (FULLNAME LIKE '{0}%'", txt_lastname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_firstname.Text.ToString().Replace(" ", "").ToUpper());
            condition_name = condition_name + string.Format(" OR FULLNAME LIKE '{0}%'", txt_firstname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_lastname.Text.ToString().Replace(" ", "").ToUpper());

          
            if (txt_middlename.Value != null)
            {
                condition_name = condition_name + String.Format(" OR FULLNAME LIKE '{0}%'", txt_lastname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_firstname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_middlename.Text.ToString().Replace(" ", "").ToUpper());
                condition_name = condition_name + String.Format(" OR FULLNAME LIKE '{0}%')", txt_firstname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_lastname.Text.ToString().Replace(" ", "").ToUpper() + "%" + txt_middlename.Text.ToString().Replace(" ", "").ToUpper());
            }
            else
            {
                condition_name = condition_name + string.Format(")");
            }
            if (txt_bdate.Value != null)
            {
                birthdate1 = String.Format(" AND BDATE = '{0}'", Convert.ToDateTime(txt_bdate.Text).ToString("dd-MMM-yy").ToUpper());
            }
            if (txt_passport_no.Text != "")
            {
                passport_no = string.Format(" AND TRAVEL_DOC_NUM = '{0}'", txt_passport_no.Text);
            }
           
            Sql_travel_verification.SelectCommand = string.Format("SELECT  TRAVEL_ID, TRAVEL_DOC_NUM, LASTNAME, GIVENNAME, MIDDLENAME, CTRY_CITZ, BDATE, GENDER, TRAVEL_DATE, FLIGHT_NO, PRIMARY_OFFICER,  SUBSTR(ORIGIN, 1, INSTR(ORIGIN, ',' , 1,1)) || SUBSTR(DESTINATION, 1, INSTR(DESTINATION, ',' , 1,1)) AS TRAVEL_PORT , TRAVEL_TYPE, PRIMARY_ACTION_TYPE FROM TRAVEL_MSTR WHERE {0} {1} {2}  ORDER BY TRAVEL_DATE DESC", condition_name, passport_no, birthdate1);
            grid_travel_result.DataSourceID = "Sql_travel_verification";
            grid_travel_result.DataBind();
        }

    }
}
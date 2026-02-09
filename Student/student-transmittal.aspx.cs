using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.Student
{
    public partial class student_transmittal : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void student_callbackpanel1_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                string visatype;
                Session["APPLICID"] = "2017-1010";
                if (cmb_studvisatype.Value == "EXTENSION") { visatype = "E"; }
                else { visatype = "C"; }
                sql_studentdb_student.SelectCommand = "select DISTINCT(ICNO), SURNAME || ', ' || FIRSTNAME || ' ' || MIDDLENAME as FULLNAME, TO_CHAR(BIRTHDATE,'DD MON YYYY') AS BIRTHDATE, CITIZENSHIP, TYPESTUD, TO_CHAR(DATE_ENCODE,'DD MON YYYY') AS DATE_ENCODE,  SCHOOL  FROM STUDENT WHERE DATE_ISSD='" + Convert.ToDateTime(txtstud_dateissd.Text).ToString("dd-MMM-yyyy") + "' AND TYPESTUD='" + visatype + "' ";
            
            }
            catch { }
        }

        protected void callbackPrint_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

            List<object> serial_itemType = grid_studentransmittal.GetSelectedFieldValues(new string[] { "ICNO", "FULLNAME", "BIRTHDATE", "CITIZENSHIP", "TYPESTUD", "DATE_ENCODE", "SCHOOL" });
            Session["student_transmittalprint"] = serial_itemType;
        }




    }
}
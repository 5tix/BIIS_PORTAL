using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cash
{
    public partial class admin_view : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (IsPostBack)
            {
                var date_from = admin_date_from.Text;
                var date_to = admin_date_to.Text;


                SQL_adminview.SelectCommand = string.Format("SELECT  * FROM CASH_DEPOSITE WHERE ( DEP_DATE BETWEEN TO_DATE('{0}', 'MM/dd/yyyy') AND TO_DATE('{1}', 'MM/dd/yyyy'))", date_from, date_to);
                adminview.DataSourceID = "SQL_adminview";
                adminview.DataBind();

            }




           // kailangan naka date range ang pag view ng deposite

        }
    }
}
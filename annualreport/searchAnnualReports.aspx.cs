using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.annualreport
{
    public partial class searchAnnualReports : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(tbSearchParam.Text != "")
            {
                sqlmainlist.SelectParameters["SEARCHPARAM"].DefaultValue = tbSearchParam.Text;
                gvmain.DataBind();
            }
        }

        protected void gvmain_CustomColumnDisplayText(object sender, DevExpress.Web.ASPxGridViewColumnDisplayTextEventArgs e)
        {
            if (gvmain.VisibleRowCount > 0)
            {
                if (e.Column.FieldName == "STATUS")
                {
                    if (e.Value.ToString() == "3")//for evaluation
                    {
                        e.DisplayText = "FOR EVALUATION";
                    }
                    else if (e.Value.ToString() == "5")//for payment
                    {
                        e.DisplayText = "FOR PAYMENT";
                    }
                    else if (e.Value.ToString() == "9")//released
                    {
                        e.DisplayText = "RELEASED";
                    }
                }
            }
        }

        protected void detail_prof_BeforePerformDataSelect(object sender, EventArgs e)
        {
           
            var temp1 = (sender as ASPxGridView).GetMasterRowKeyValue();
            sql_detailrow_expr.SelectParameters["APP_ID"].DefaultValue = temp1.ToString();
            //Session["EXPAND"] = temp1;
        }
    }
}
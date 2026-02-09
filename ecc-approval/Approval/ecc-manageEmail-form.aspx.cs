using System;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.IO;
using DevExpress.XtraReports.UI;
using System.Net.Mail;
using DevExpress.XtraPrinting;
using DevExpress.XtraReports.Parameters;
using DevExpress.XtraReports.Expressions;
using System.Threading.Tasks;
using BIIS_PORTAL.ecc_approval.Helper;

namespace BIIS_PORTAL.ecc_approval.Approval
{
    public partial class ecc_releasing_form : System.Web.UI.Page
    {
        EmailProvider EmailProvider = new EmailProvider();
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void releasing_grid_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues["ID"] = System.Guid.NewGuid().ToString();
            e.NewValues["STATUS"] = "0";
            e.NewValues["EMAIL_SENT"] = "0";
            e.NewValues["BY_USER"] = Session["FULLNAME"].ToString();
            e.NewValues["BY_USERID"] = Session["USER_ID"].ToString();
            e.NewValues["BY_DATE"] = DateTime.Now;
        }

        protected void releasing_grid_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                if (e.GetValue("STATUS").ToString() == "1")
                    e.Cell.Text = "ACTIVE";
                else
                    e.Cell.Text = "INACTIVE";
            }
        }

        protected void ChangeEmail_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            EmailProvider.StatusUpdate(e.Parameter.ToString());
        }
    }
}
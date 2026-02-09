using BIIS_PORTAL.bi_bsi.RequestCommand;
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_bsi.Admin.NewFolder1
{
    public partial class application_reprinting : System.Web.UI.Page
    {
        static BaseModel _BaseModel = new BaseModel();
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected string getApplicationID(object sender, EventArgs e)
        {
            string applicID = "";
            return applicID;
        }
        //print cert codes
        protected void DocumentPrintCallbackPanel1_Callback(object sender, CallbackEventArgsBase e)
        {
            PrintDependentDocuments.DataBind();
            PrintPrincipalDocuments.DataBind();
        }
        protected void PrintPrincipalDocuments_DataBinding(object sender, EventArgs e)
        {
            PrintPrincipalDocuments.DataSource = Task.Run(async () => await _BaseModel.GetPrincipalInformation(hfselectedid["applicid"].ToString())).GetAwaiter().GetResult();
        }
        protected void PrintDependentDocuments_DataBinding(object sender, EventArgs e)
        {
            PrintDependentDocuments.DataSource = Task.Run(async () => await _BaseModel.GetDependentInformation(hfselectedid["principalid"].ToString())).GetAwaiter().GetResult();
        }
        //print cert codes
    }
}
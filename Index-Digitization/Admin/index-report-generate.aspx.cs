using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Threading.Tasks;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using RestSharp;
using Dapper;
using Dapper.Oracle;
using BIIS_PORTAL.Index_Digitization.IRepository;
using BIIS_PORTAL.Index_Digitization.Helper;
using BIIS_PORTAL.Index_Digitization.Control;

namespace BIIS_PORTAL.Index_Digitization.Admin
{
    public partial class index_report_generate : System.Web.UI.Page
    {
        IControl control = new IControl();

        protected async void Page_Load(object sender, EventArgs e)
        {
            MainGrid.DataSource = await control.GetIndexInformationReport();
            MainGrid.DataBind();
        }
        protected async void PersonalInformation_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["PROFILEID"] = e.Parameter.ToString();
            Personal_Information_Page.DataSource = await control.GetProfileInformationPage(e.Parameter.ToString());
            Personal_Information_Page.DataBind();
            Document_Information_Page.DataSource = await control.GetDocumentInformationPage(e.Parameter.ToString());
            Document_Information_Page.DataBind();
            FileDocumentGrid.DataBind();
        }

        protected async void FileDocumentGrid_DataBinding(object sender, EventArgs e)
        {
            FileDocumentGrid.DataSource = await control.GetFileInformation(Session["PROFILEID"].ToString());
        }
    }
}
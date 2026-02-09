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
using BI_INDEX.CL.Interface;
using BI_INDEX.CL.Repository;

namespace BIIS_PORTAL.Index_Digitization.User
{
    public partial class index_user : System.Web.UI.Page
    {
        IControl control = new IControl();
        private readonly IProfileInformation _ProfileInformation;
        private readonly IReport _Report;

        public index_user()
        {
            control = new IControl();
            _ProfileInformation = new ProfileInformation();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            MainGrid.DataSource = await _ProfileInformation.GetIndexInformation();
            MainGrid.DataBind();
        }
        protected async void PersonInformation_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            Session["PROFILEID"] = e.Parameter.ToString();
            var ProfileTask = control.GetProfileInformationPage(e.Parameter.ToString());
            var DocumentTask = control.GetDocumentInformationPage(e.Parameter.ToString());
            var result = await Task.WhenAll(ProfileTask, DocumentTask);




            Personal_Information_Page.DataSource = result[0];
            Personal_Information_Page.DataBind();
            Document_Information_Page.DataSource = result[1];
            Document_Information_Page.DataBind();
            FileDocumentGrid.DataBind();
        }
        protected async void FileDocumentGrid_DataBinding(object sender, EventArgs e)
        {
            FileDocumentGrid.DataSource = await control.GetFileInformation(Session["PROFILEID"].ToString());
        }
    }
}
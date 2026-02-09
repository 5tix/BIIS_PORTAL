using Biau.Infrastructure.Repositories;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_au
{
    public partial class Forms : System.Web.UI.Page
    {
        private readonly FormsRepository _formsRepository;
        public Forms()
        {
            _formsRepository = new FormsRepository();
        }
        protected async void Page_Load(object sender, EventArgs e)
        {
            gvForms.DataSource = await _formsRepository.GetAllAsync();
            gvForms.DataBind();
        }

        protected void ucFile_FileUploadComplete(object sender, DevExpress.Web.FileUploadCompleteEventArgs e)
        {
            if (!e.IsValid) return;
            var form = new Biau.Domain.Models.Forms
            {
                FILE_BLOB = e.UploadedFile.FileBytes,
                FILE_NAME = e.UploadedFile.FileName,
                FILE_TYPE = e.UploadedFile.ContentType
            };

            Session["FORM"] = form;

            e.CallbackData = e.UploadedFile.FileName;
        }

        protected async void cpAddForm_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            try
            {
                switch (e.Parameter)
                {
                    case "Save":
                        if (Session["FORM"] is Biau.Domain.Models.Forms model)
                        {
                            model.NAME = txtFormName.Text;
                            await _formsRepository.InsertAsync(model);
                            lblMessage.CssClass = "green-text";
                            lblMessage.Text = @"Record successfully inserted!";
                            lblMessage.Visible = true;
                        }
                        break;
                    case "Clear":
                        Session.Remove("FORM");
                        break;
                }
            }
            catch (Exception)
            {
                lblMessage.CssClass = "red-text";
                lblMessage.Text = @"Error occurred, please contact system administrator";
                lblMessage.Visible = true;
            }
        }

        protected async void gvForms_CustomCallback(object sender, DevExpress.Web.ASPxGridViewCustomCallbackEventArgs e)
        {
            try
            {
                var val = e.Parameters.Split(';');
                var action = val[0];
                var id = val[1];
                switch (action)
                {
                    case "Delete":
                        await _formsRepository.DeleteByIdAsync(id);
                        gvForms.JSProperties["cpGvFormsMessage"] = "Record successfully deleted!";
                        break;
                }
            }
            catch (Exception exception)
            {
                gvForms.JSProperties["cpGvFormsMessage"] = "Error occurred, please contact system administrator.";
            }
        }
    }
}
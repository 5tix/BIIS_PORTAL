using Biau.Infrastructure.Repositories;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_au
{
    public partial class DownloadForm : System.Web.UI.Page
    {
        private readonly FormsRepository _formsRepository;

        public DownloadForm()
        {
            _formsRepository = new FormsRepository();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            try
            {
                var id = Request.QueryString["Id"];
                var form = await _formsRepository.GetByIdAsync(id);
                if (Session["USER_ID"] == null || form == null) return;
                Response.Clear();
                Response.ContentType = "application/pdf";
                Response.AddHeader("content-disposition", $"attachment; filename={DateTime.Now:yyyyMMdd}_{form.FILE_NAME.Replace(',', '_').Replace(' ', '_')}");
                Response.AddHeader("content-length", form.FILE_BLOB.Length.ToString());
                Response.BinaryWrite(form.FILE_BLOB);
                await Response.FlushAsync();
                Response.Close();
            }
            catch (Exception exception)
            {
                // ignore
            }
        }
    }
}
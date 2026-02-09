using Biau.Infrastructure.Repositories;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_au
{
    public partial class Download_Applicant_Requirement : System.Web.UI.Page
    {
        private readonly ApplicantRequirementsRepository _applicantRequirementsRepository;

        public Download_Applicant_Requirement()
        {
            _applicantRequirementsRepository = new ApplicantRequirementsRepository();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            string id = Request.QueryString["Id"];
            if (id != null && Session["USER_ID"] != null)
            {
                var applicantRequirement = await _applicantRequirementsRepository.GetByIdAsync(id);
                if (applicantRequirement != null)
                {
                    Response.Clear();
                    Response.ContentType = "application/pdf";
                    Response.AddHeader("content-disposition", $"attachment; filename={DateTime.Now:yyyyMMdd}_{applicantRequirement.ATTACHMENT_FILENAME.Replace(',', '_').Replace(' ', '_')}");
                    Response.AddHeader("content-length", applicantRequirement.ATTACHMENT.Length.ToString());
                    Response.BinaryWrite(applicantRequirement.ATTACHMENT);
                    await Response.FlushAsync();
                    Response.Close();
                }
            }
        }
    }
}
using Biau.Infrastructure.Repositories;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_au
{
    public partial class RequirementPreview : System.Web.UI.Page
    {
        private readonly ApplicantRequirementsRepository _applicantRequirementsRepository;

        public RequirementPreview()
        {
            _applicantRequirementsRepository = new ApplicantRequirementsRepository();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            if (Session["USER_ID"] == null) return;

            var requirementId = Request["Id"];
            var requirement = await _applicantRequirementsRepository.GetByIdAsync(requirementId);
            if (requirement != null)
            {
                pdfViewer.PdfData = requirement.ATTACHMENT;
            }
        }
    }
}
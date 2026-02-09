using Biau.Infrastructure.Repositories;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_au
{
    public partial class Accreditations : System.Web.UI.Page
    {
        private readonly AccreditationsRepository _accreditationRepository;

        public Accreditations()
        {
            _accreditationRepository = new AccreditationsRepository();
        }

        protected async void Page_Load(object sender, EventArgs e)
        {
            gvAccreditation.DataSource = await _accreditationRepository.GetAllAsync();
            gvAccreditation.DataBind();
        }

        protected void gvAccreditation_ToolbarItemClick(object source, DevExpress.Web.Data.ASPxGridViewToolbarItemClickEventArgs e)
        {
            if (e.Item.Name != "ExportToXLS" && e.Item.Name != "ExportToXLSX") return;

            gvAccreditation.DataColumns["ADDRESS"].Visible = true;
            gvAccreditation.DataColumns["ROUTING"].Visible = true;
            gvAccreditation.DataColumns["NBI"].Visible = true;
            gvAccreditation.DataColumns["RECEIPT_NO"].Visible = true;
            gvAccreditation.DataColumns["REMARKS"].Visible = true;
            if (e.Item.Name == "ExportToXLS")
            {
                gvAccreditation.ExportXlsToResponse();
                return;
            }

            gvAccreditation.ExportXlsxToResponse();
        }
    }
}
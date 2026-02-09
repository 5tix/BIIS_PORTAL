using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.IntelDivision.UserControl
{
    public partial class UploadAffidavitOfExplanation : System.Web.UI.UserControl
    {
        public DateTime ReportingSchedule { get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {
            txtExplanation.ID = "txtExplanation" + ReportingSchedule.ToString("yyyyMMdd");
            txtExplanation.ClientInstanceName = "txtExplanation" + ReportingSchedule.ToString("yyyyMMdd");

            uploadExplanation.ID = "uploadExplanation" + ReportingSchedule.ToString("yyyyMMdd");
            uploadExplanation.ClientInstanceName = "uploadExplanation" + ReportingSchedule.ToString("yyyyMMdd");
            uploadExplanation.ClientSideEvents.TextChanged = $"function(s,e) {{ {txtExplanation.ClientInstanceName}.SetText(s.GetText()); }}";

          

          

           
        }
    }
}
using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.E_Learning
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ctrtrainingdocgrdview2_BeforePerformDataSelect(object sender, EventArgs e)
        {
            var tempStepId = (sender as ASPxGridView).GetMasterRowKeyValue();

            TrainingAttachmentDatasource.SelectParameters["TRAINING_ID"].DefaultValue = tempStepId.ToString();
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_stats
{
    public partial class PlantilleTemplate1 : System.Web.UI.UserControl
    {

        public IEnumerable<Query1> DS { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {
            BootstrapChartPlantilla.DataSource = DS.OrderBy(o => o.PLANTILLA);
            BootstrapChartPlantilla.DataBind();
        }
    }
}
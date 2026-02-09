using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.bi_stats
{
    public partial class PersonnelTemplate1 : System.Web.UI.UserControl
    {

        
        public string OfficeName { get; set; }

        public IEnumerable<Query1> ds { get; set; }

        protected void Page_Load(object sender, EventArgs e)
        {

            var dsPlantilla = ds.GroupBy(g => g.PLANTILLA).Select(s => new
            {
                PLANTILLA = s.Key,
                TOTAL = s.Sum(x => x.TOTAL)
            });



            BootstrapChartPlantilla.DataSource = dsPlantilla.OrderBy(o => o.PLANTILLA);
            BootstrapChartPlantilla.DataBind();
        }
    }
}
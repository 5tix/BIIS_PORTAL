using DevExpress.XtraReports.UI;
using System;
using System.Collections;
using System.ComponentModel;
using System.Drawing;

namespace BIIS_PORTAL.bi_bsi.Report
{
    public partial class OPSreport : DevExpress.XtraReports.UI.XtraReport
    {
        public OPSreport()
        {
            InitializeComponent();
        }

        private void Detail_BeforePrint(object sender, CancelEventArgs e)
        {

        }
    }
}

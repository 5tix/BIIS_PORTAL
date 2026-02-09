using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.swp
{
    public partial class swpstats : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ListBoxColumn location = new ListBoxColumn("LOCATION_NAME");
            ListBoxColumn ipaddress = new ListBoxColumn("IP_ADDRESS");
            ListBoxColumn username = new ListBoxColumn("USERNAME");
            ListBoxColumn password = new ListBoxColumn("PASSWORD");

            ipaddress.Visible = false;
            username.Visible = false;
            password.Visible = false;

            cmbports.Columns.Add(location);
            cmbports.Columns.Add(ipaddress);
            cmbports.Columns.Add(username);
            cmbports.Columns.Add(password);
        }

        protected void cbpmain_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }

        protected void cbpprint_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {

        }
    }
}
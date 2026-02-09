using DevExpress.XtraPrinting;
using DevExpress.XtraReports.UI;
using System;
using System.Collections.Generic;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.swp.transmittal
{
    public partial class transmittalpopup : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            forswpapproval approvallist = new forswpapproval();
            List<object> selectedvalues = (List<object>)Session["swpapproval"];

            approvallist.xrpreparedby.Text = Session["FULLNAME"].ToString();

            if(Session["swpapproval"] != null)
            {
                foreach (object[] selectedrow in selectedvalues)
                {
                    XRTableRow newrow = new XRTableRow();

                    XRTableCell newcell1 = new XRTableCell();
                    newcell1.Text = selectedrow[0].ToString();
                    newcell1.Width = 100;
                    newrow.Cells.Add(newcell1);

                    XRTableCell newcell2 = new XRTableCell();
                    newcell2.Text = String.Format("{0}, {1}", selectedrow[1].ToString(), selectedrow[2].ToString());
                    newcell2.Width = 135;
                    newrow.Cells.Add(newcell2);

                    XRTableCell newcell3 = new XRTableCell();
                    newcell3.Text = DateTime.Parse(selectedrow[3].ToString()).ToString("MM/dd/yyyy");
                    newcell3.Width = 82;
                    newrow.Cells.Add(newcell3);

                    XRTableCell newcell4 = new XRTableCell();
                    newcell4.Text = selectedrow[4].ToString();
                    newcell4.Width = 60;
                    newrow.Cells.Add(newcell4);

                    XRTableCell newcell5 = new XRTableCell();
                    newcell5.Text = selectedrow[5].ToString();
                    newcell5.Width = 113;
                    newrow.Cells.Add(newcell5);

                    XRTableCell newcell6 = new XRTableCell();
                    newcell6.Text = "";
                    newcell6.Width = 160;
                    newrow.Cells.Add(newcell6);

                    approvallist.xrTable1.Rows.Add(newrow);
                }
            }
            approvallist.CreateDocument();
            dvtrasmittal.OpenReport(approvallist);
        }
    }
}
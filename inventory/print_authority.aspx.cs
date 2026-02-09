using DevExpress.XtraReports.UI;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.item_reports
{
    public partial class print_authority : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            var _atbo = new autorityToBringOut();
            try
            {
            _atbo.body1.Text = string.Format("Permission is granted to {0} to bring out the equipment describe as follows:", Session["BRING_NAME"]);
            _atbo.txt_date.Text = DateTime.Now.ToString("dd MMMM yyyy");
            _atbo.txt_office.Text = Session["item_location"].ToString();
            _atbo.txt_purpose.Text = Session["_txtpurpose"].ToString();


            List<object> dc_similar_details = (List<object>)Session["serial&type"];
            foreach (object itemlist in dc_similar_details)
            {
                IList item = itemlist as IList;

                XRTableRow xrrow = new XRTableRow();
                XRTableCell xrcell = new XRTableCell();
                xrcell.Text = item[0].ToString();
                xrrow.Cells.Add(xrcell);


                xrcell = new XRTableCell();
                xrcell.Text = item[1].ToString();
                xrrow.Cells.Add(xrcell);


                 
                _atbo.xrTable1.Rows.Add(xrrow);
            }
            }
            catch (Exception)
            {
            } 
            _atbo.CreateDocument();
            ASPxDocumentViewer1.Report = _atbo;
        }
    }
}
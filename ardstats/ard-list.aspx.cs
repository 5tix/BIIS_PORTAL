using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ardstats
{
    public partial class ard_list : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //SET COMBO BOX
            ListBoxColumn location = new ListBoxColumn("LOCATION_NAME");
            ListBoxColumn ipaddress = new ListBoxColumn("IP_ADDRESS");
            ListBoxColumn username = new ListBoxColumn("USERNAME");
            ListBoxColumn password = new ListBoxColumn("PASSWORD");

            ipaddress.Visible = false;
            username.Visible = false;
            password.Visible = false;

            comboboxportselect.Columns.Add(location);
            comboboxportselect.Columns.Add(ipaddress);
            comboboxportselect.Columns.Add(username);
            comboboxportselect.Columns.Add(password);
            DateTime todate = DateTime.Now;

            if (comboboxportselect.SelectedItem is null)
            {
                //SET DATE
                dateeditmain.Date = todate.AddDays(-1);
            }
            else
            {
                string newconn = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", comboboxportselect.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), comboboxportselect.SelectedItem.GetFieldValue("PASSWORD").ToString(), comboboxportselect.SelectedItem.GetFieldValue("USERNAME").ToString());

                sqlall.ConnectionString = newconn;
                gridall.DataSourceID = "sqlall";

                //sqlannual.ConnectionString = newconn;
                //gridannual.DataSourceID = "sqlannual";

                //sqlecc.ConnectionString = newconn;
                //gridecc.DataSourceID = "sqlecc";

                //sqlrenewal.ConnectionString = newconn;
                //gridrenewal.DataSourceID = "sqlrenewal";

                //sqlcancellation.ConnectionString = newconn;
                //gridcancellation.DataSourceID = "sqlcancellation";

                //sqlreentry.ConnectionString = newconn;
                //gridreentry.DataSourceID = "sqlreentry";
            }

            Session["DATE1"] = dateeditmain.Date.ToString();
            Session["DATE2"] = dateeditmain2.Date.ToString();

            gridall.DataBind();
            //gridannual.DataBind();
            //gridecc.DataBind();
            //gridrenewal.DataBind();
            //gridcancellation.DataBind();
            //gridreentry.DataBind();
        }

        protected void gridall_CustomColumnDisplayText(object sender, ASPxGridViewColumnDisplayTextEventArgs e)
        {
            try
            {
                if (e.Column.FieldName == "TRANS_TYPE" && e.Value.ToString() == "ANNUAL")
                {
                    e.DisplayText = "Annual Report";
                }
                else if (e.Column.FieldName == "TRANS_TYPE" && e.Value.ToString() == "ECC")
                {
                    e.DisplayText = "Emigration Clearance Certificate (ECC)";
                }
                else if (e.Column.FieldName == "TRANS_TYPE" && e.Value.ToString() == "RENEWAL")
                {
                    e.DisplayText = "ACR I-Card Renewal";
                }
                else if (e.Column.FieldName == "TRANS_TYPE" && e.Value.ToString() == "CANCELLATION")
                {
                    e.DisplayText = "Cancellation of ACR";
                }
                else if (e.Column.FieldName == "TRANS_TYPE" && e.Value.ToString() == "REENTRY")
                {
                    e.DisplayText = "Re-Entry Permit/ Special Return Certificate";
                }
                else if (e.Column.FieldName == "TRANS_TYPE" && e.Value.ToString() == "DOWNGRADING")
                {
                    e.DisplayText = "Visa Downgrading";
                }
                else if (e.Column.FieldName == "TRANS_TYPE" && e.Value.ToString() == "TVS")
                {
                    e.DisplayText = "Tourist Visa Extension";
                }
            }
            catch (Exception ex)
            {

            }
        }
    }
}
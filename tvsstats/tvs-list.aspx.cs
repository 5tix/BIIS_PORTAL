using DevExpress.Web;
using Oracle.ManagedDataAccess.Client;
using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.tvsstats
{
    public partial class tvs_list : System.Web.UI.Page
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
                sqlmain.ConnectionString = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", comboboxportselect.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), comboboxportselect.SelectedItem.GetFieldValue("PASSWORD").ToString(), comboboxportselect.SelectedItem.GetFieldValue("USERNAME").ToString());
                gridmain.DataSourceID = "sqlmain";

                sqlassessor.ConnectionString = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", comboboxportselect.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), comboboxportselect.SelectedItem.GetFieldValue("PASSWORD").ToString(), comboboxportselect.SelectedItem.GetFieldValue("USERNAME").ToString());
                gridassessor.DataSourceID = "sqlassessor";
                sqlapproval.ConnectionString = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", comboboxportselect.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), comboboxportselect.SelectedItem.GetFieldValue("PASSWORD").ToString(), comboboxportselect.SelectedItem.GetFieldValue("USERNAME").ToString());
                gridapproval.DataSourceID = "sqlapproval";
                sqlimplementor.ConnectionString = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", comboboxportselect.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), comboboxportselect.SelectedItem.GetFieldValue("PASSWORD").ToString(), comboboxportselect.SelectedItem.GetFieldValue("USERNAME").ToString());
                gridimplementor.DataSourceID = "sqlimplementor";
                sqlreleased.ConnectionString = String.Format(@"DATA SOURCE={0};PASSWORD={1};USER ID={2}", comboboxportselect.SelectedItem.GetFieldValue("IP_ADDRESS").ToString(), comboboxportselect.SelectedItem.GetFieldValue("PASSWORD").ToString(), comboboxportselect.SelectedItem.GetFieldValue("USERNAME").ToString());
                gridreleased.DataSourceID = "sqlreleased";
            }

            Session["TVS_IMPLEM_DATE"] = dateeditmain.Date.ToString();
            Session["TVS_IMPLEM_DATE2"] = dateeditmain2.Date.ToString();

            gridmain.DataBind();

            gridassessor.DataBind();
            gridapproval.DataBind();
            gridimplementor.DataBind();
            gridreleased.DataBind();
        }
    }
}
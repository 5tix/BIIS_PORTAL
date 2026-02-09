using System;
using System.Web.UI;

namespace BIIS_PORTAL.arp
{
    public partial class records : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ASPxFormLayout1.DataSourceID = null;
            }
            ASPxGridView1.Toolbars[0].Items[1].Visible = false;
        }
        protected void cbpanelDetails_Callback(object sender, DevExpress.Web.CallbackEventArgsBase e)
        {
            if (string.IsNullOrEmpty(e.Parameter))
            {
                ASPxFormLayout1.DataSource = null;
                ASPxFormLayout1.DataBind();
                return;
            }
            SqlDataSource2.SelectParameters[0].DefaultValue = e.Parameter;
            ASPxFormLayout1.DataSource = SqlDataSource2;
            ASPxFormLayout1.DataBind();
        }
        protected void ASPxFormLayout1_DataBound(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(lblSSRN.Text))
                return;
            var id = lblSSRN.Text;
            biFace.ContentBytes = GetImage(id, "1");
            biThumbLeft.ContentBytes = GetImage(id, "31");
            biThumbRight.ContentBytes = GetImage(id, "40");
        }
        byte[] GetImage(string ssrn, string img)
        {
            byte[] x = null;
            try
            {
                SqlDataSourceIMG.SelectParameters[0].DefaultValue = ssrn;
                SqlDataSourceIMG.SelectParameters[1].DefaultValue = img;

                using (var dr = (System.Data.OleDb.OleDbDataReader)SqlDataSourceIMG.Select(DataSourceSelectArguments.Empty))
                {
                    if (DBNull.Value.Equals(dr))
                    {
                        while (dr.Read())
                        {
                            x = dr[0] as byte[];
                        }
                    }
                }
            }
            catch (Exception)
            {

            }
            return x;
        }
    }
}
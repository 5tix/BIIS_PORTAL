using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DevExpress.Web;
using DevExpress.XtraPrinting;
using Oracle.ManagedDataAccess.Client;

namespace BIIS_PORTAL.cmar
{
    public partial class cmar_main : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {

            //Session["USER_ID"] = "20129382837828";
            //Session["FULLNAME"] = "RAFAEL S. LORENZO";
            //Session["EMP_NATURE_OF_APPOINTMENT"] = "Permanent";
            //Session["EMP_DESIGNATION"] = "Computer Programmer";
            //Session["EMP_PRESENT_DIV_CODE"] = "C99B0A6AC8744B849B2D62AE2643A718";
            //Session["EMP_PRESENT_DIV_CLUSTER"] = "Information System Development Section";

            EMP_PRESENT_DIV_CLUSTER.Text = Session["EMP_PRESENT_DIV_CLUSTER_NAME"].ToString();


            if (!IsPostBack)
            {
                deStart.Value = DateTime.Now;
            }
            var DATE_INPUT = Convert.ToDateTime(deStart.Value);

            Session["DATE_INPUT"] = DATE_INPUT.ToString("MM/yyyy");


            //GridViewFeaturesHelper.SetupGlobalGridViewBehavior(Grid);
            Grid.DataBind();
            var toolbar = Grid.Toolbars.FindByName("toolbar");
            var toolbarSearchItem = toolbar.Items.FindByName("toolbarItemSearch");
            var searchButtonEdit = (ASPxButtonEdit)toolbarSearchItem.FindControl("tbToolbarSearch");
            searchButtonEdit.Buttons[0].Image.IconID = ASPxWebControl.GlobalTheme != "Office365Dark" ? "dashboards_zoom_svg_gray_16x16" : "dashboards_zoom_svg_white_16x16";
        }
        protected void Grid_ToolbarItemClick(object source, ASPxGridToolbarItemClickEventArgs e)
        {
            ASPxGridView grid = (ASPxGridView)source;
            switch (e.Item.Name)
            {
                case "Print":
                    break;
            }
        }

     
        protected void cmarDataSource_Selecting(object sender, SqlDataSourceSelectingEventArgs e)
        {
            e.Command.Parameters["DATE_INPUT"].Value = Convert.ToString(Session["DATE_INPUT"]);

            e.Command.Parameters["EMP_PRESENT_DIV_CLUSTER"].Value = Convert.ToString(Session["EMP_PRESENT_DIV_CLUSTER"]);
        }

        
    }

}
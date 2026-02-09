using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ecompliance
{
    public partial class bio_capturing : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            ////TEST
            //Session["USER_LOC_CODE"] = "500";
            //Session["USER_LOC_NAME"] = "TEST";
            //Session["USER_ID"] = "1234567";
            //Session["USERNAME"] = "cd";
            //Session["FULLNAME"] = "Datinguinoo, Ken";

            string user_loc_code = null;
            if (Session["USER_LOC_CODE"] != null) user_loc_code = Session["USER_LOC_CODE"].ToString();

            if (string.IsNullOrEmpty(user_loc_code) == false)
            {
                MainGrid.DataBind();
                lblUserLocation.Text = Session["USER_LOC_NAME"].ToString();
              
            }
            else lblUserLocation.Text = "LOCATION NOT FOUND";
        }
    }
}
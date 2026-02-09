using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.cqss.DRVSS
{
    public partial class ImageSlider : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            reference_no.Text = Session["REFERENCE_NO"].ToString();
            string b = Session["DOC_PATH"].ToString();

            string[] temp = Directory.GetFiles(Session["DOC_PATH"].ToString());

            string virtualpath_temp = b.Replace("\\\\172.15.0.100\\rmss\\", "http://172.15.0.122:8333/RMSS%20VD/");

            virtualpath_temp = virtualpath_temp.ToString().Replace("\\", "/");

            foreach (string item1 in temp)
            {
                if ((System.IO.Path.GetFileName(item1) != "Thumbs.db"))
                {
                    if (!System.IO.Path.GetFileName(item1).Contains(".tif"))
                    {
                        imageSliderDero.Items.Add(string.Format((virtualpath_temp + ("/" + System.IO.Path.GetFileName(item1)))).Replace(" ", "%20").Replace("./", "/").Replace("%20/", "/"));
                    }

                }

            }
        }

        protected void cb_print_Callback(object source, DevExpress.Web.CallbackEventArgs e)
        {

            Session["imagepath"] = imageSliderDero.Items[imageSliderDero.ActiveItemIndex].ImageUrl;
            
        }
    }
}
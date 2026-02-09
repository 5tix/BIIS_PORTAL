using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.ELearning
{
    public partial class TrainingList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (userTodoListpopup.IsCallback)
                DocumentViewing();

        }
        protected void courselist_HtmlDataCellPrepared(object sender, DevExpress.Web.ASPxGridViewTableDataCellEventArgs e)
        {
            if (e.DataColumn.FieldName == "STATUS")
            {
                DateTime DateFrom = Convert.ToDateTime(e.GetValue("COURSE_DATE"));
                DateTime DateTo = Convert.ToDateTime(e.GetValue("COURSE_DATE_TO"));

                if ((DateFrom <= DateTime.Now) && (DateTo >= DateTime.Now))
                {
                    e.Cell.Text = "ONGOING";
                }
                else if ((e.GetValue("STATUS").ToString() == "1"))
                {
                    e.Cell.Text = "COMPLETED";

                }
                else if ((DateTo < DateTime.Now) && ((e.GetValue("STATUS").ToString() == "0")))
                {
                    e.Cell.Text = "ENDED";
                }

            }
        }
        private void DocumentViewing()
        {
            var id = "usermanual";
            string embed = "<object data=\"{0}{1}\" type=\"application/pdf\" width=\"100%\" height=\"650px\">";
            embed += "If you are unable to view file, you can download from <a href = \"{0}{1}&download=1\">here</a>";
            embed += " or download <a target = \"_blank\" href = \"http://get.adobe.com/reader/\">Adobe PDF Reader</a> to view the file.";
            embed += "</object>";
            ltEmbed.Text = string.Format(embed, ResolveUrl("HTTPHandler/UserManual.ashx?Id="), id);
        }


    }
}
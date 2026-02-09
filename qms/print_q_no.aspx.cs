using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.qms
{
    public partial class print_q_no : System.Web.UI.Page
    {
       
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                var print_no = new Print_No();
                print_no.lbl_no.Text = Session["Q_no"].ToString();
                print_no.lbl_name.Text = Session["Q_name"].ToString();
                print_no.CreateDocument();
                ASPxDocumentViewer1.Report = print_no;
               // Boolean RD = false;
                //if (RD == true) {
                   // print_no.Print();
               // }
               // RD = true;
            }
        }
      
    }

}
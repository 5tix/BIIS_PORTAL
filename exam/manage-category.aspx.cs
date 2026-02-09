using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class ManageCategory : System.Web.UI.Page
    {
        DevExpress.Xpo.Session session1;

        protected override void Render(HtmlTextWriter writer)
        {
            base.Render(writer);
            if (session1 != null)
                session1.Dispose();
        }
        protected void Page_Init(object sender, EventArgs e)
        {
            SetSession();
        }

        void SetSession()
        {
            if (session1 == null)
                session1 = BI_EXAM.Models.XpoHelper.GetNewSession();

            XpoDataSource1.Session = session1;
        }




        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void ASPxGridView1_CustomErrorText(object sender, DevExpress.Web.ASPxGridViewCustomErrorTextEventArgs e)
        {
            if (e.ErrorText == "Cannot persist the object. It was modified or deleted (purged) by another application.")
                e.ErrorText = "Changes Cannot Be Saved. The record you were editing was modified by another User. Please Refresh or Try again later.";
            
        }

    
    }
}
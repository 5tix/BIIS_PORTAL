using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class manage_mc_answer : System.Web.UI.Page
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

       

        protected void ASPxGridView2_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues.Add("QUESTION_ID!Key", Request.QueryString["questionId"]);
        }
    }
}
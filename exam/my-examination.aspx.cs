using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class my_examination : System.Web.UI.Page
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
            XpoDataSource2.Session = session1;
        }

        protected void Page_Load(object sender, EventArgs e)
        {

        }



        protected void ASPxGridView1_CustomButtonInitialize(object sender, DevExpress.Web.ASPxGridViewCustomButtonEventArgs e)
        {

            if (e.ButtonID == "btnTakeExam")
            {
                var row = ASPxGridView1.GetRowValues(e.VisibleIndex, "ID", "TIME_REMAINING") as object[];

                if (double.Parse(row[1].ToString()) <= 0)
                    e.Visible = DevExpress.Utils.DefaultBoolean.False;

                var exam = session1.GetObjectByKey<BI_EXAM.Models.EXAM_EXAMINATION>(row[0]);
                var result = exam.EXAM_ACTUAL_RESULTSs.Where(w => w.EXAM_ID.ID == exam.ID && w.EMP_ID == Session["USER_ID"].ToString()).FirstOrDefault();
                if (result != null && result.STATUS == "SUBMITTED")
                    e.Visible = DevExpress.Utils.DefaultBoolean.False;
            }
            else if(e.ButtonID == "btnViewResult")
            {
                if (ASPxGridView1.GetRowValues(e.VisibleIndex, "STATUS") == null)
                    e.Visible = DevExpress.Utils.DefaultBoolean.False;
            }

        }
    }
}
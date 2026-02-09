using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class manage_mc_question : System.Web.UI.Page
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
            XpoDataSource3.Session = session1;
        }

        protected void ASPxGridView1_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if (e.Column.FieldName == "ANSWER_ID!Key")
            {
                var comboModule = e.Editor as DevExpress.Web.ASPxComboBox;

                if (ASPxGridView1.IsNewRowEditing)
                {
                    comboModule.DataSource = null;
                    comboModule.DataSourceID = null;
                    comboModule.Items.Clear();
                    comboModule.DataBind();
                    return;
                }
                    


                var x = ASPxGridView1.GetRowValues(e.VisibleIndex, "ID") ?? "XXX";
                XpoDataSource3.Criteria = "QUESTION_ID = ?param1";
                XpoDataSource3.CriteriaParameters.Add("param1", x.ToString());
                comboModule.DataBind();
                
            }
        }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace BIIS_PORTAL.exam
{
    public partial class manage_questionaires : System.Web.UI.Page
    {
        private DevExpress.Xpo.Session session1;

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected override void OnInit(EventArgs e)
        {
            SetSession();
            base.OnInit(e);
        }

        void SetSession()
        {
            if (session1 == null)
                session1 = new DevExpress.Xpo.Session();

            XpoDataSource1.Session = session1;

        }

        protected void ASPxGridView1_RowInserting(object sender, DevExpress.Web.Data.ASPxDataInsertingEventArgs e)
        {
            e.NewValues.Add("EXAM_ID!Key", Request.QueryString["id"]);
        }

        protected void ASPxGridView1_CellEditorInitialize(object sender, DevExpress.Web.ASPxGridViewEditorEventArgs e)
        {
            if (e.Column.FieldName == "GROUP_TYPE" && !ASPxGridView1.IsNewRowEditing)
            {
                e.Editor.ReadOnly = true;
                e.Editor.Enabled = false;
            }

        }
    }
}
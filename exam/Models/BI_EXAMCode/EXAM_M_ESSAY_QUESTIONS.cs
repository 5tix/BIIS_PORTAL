using System;
using DevExpress.Xpo;
using DevExpress.Data.Filtering;
using System.Collections.Generic;
using System.ComponentModel;
namespace BI_EXAM.Models
{

    public partial class EXAM_M_ESSAY_QUESTIONS
    {
        public EXAM_M_ESSAY_QUESTIONS(Session session) : base(session) { }
        public override void AfterConstruction() { base.AfterConstruction(); }

        protected override void OnSaving()
        {
            if (Session.IsNewObject(this))
                DATE_CREATED = DateTime.Now;

            UP_BY_USER_ID = GetUserId();
            UP_BY_DATE = DateTime.Now;
            XpoHelper.OnSaving(this, Session.GetClassInfo(this));

            base.OnSaving();
        }

        string GetUserId()
        {
            if (System.Web.HttpContext.Current.Session["USER_ID"] != null)
                return System.Web.HttpContext.Current.Session["USER_ID"].ToString();

            return null;
        }
    }

}

using System;
using DevExpress.Xpo;
using DevExpress.Data.Filtering;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;
namespace BI_EXAM.Models
{

    public partial class EXAM_ACTUAL_RESULTS
    {
        public EXAM_ACTUAL_RESULTS(Session session) : base(session) { }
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

        [DevExpress.Xpo.DisplayName(@"Rating")]
        public Decimal? RATING
        {
            get
            {
                if (STATUS == "NO-SHOW")
                    return null;

                var max = 100 - EXAM_ID.MIN_SCORE;
                return Math.Round((SCORE / NO_OF_ITEMS) * max + EXAM_ID.MIN_SCORE, 2);

            }
        }

        [DevExpress.Xpo.DisplayName(@"Score")]
        public Decimal SCORE
        {
            get
            {

                if (STATUS == "NO-SHOW")
                    return 0;

                var qAnswer = new XPQuery<EXAM_ACTUAL_ANS>(Session);

                return (from a in qAnswer
                        where a.EXAM_ID == EXAM_ID && a.EMP_ID == EMP_ID
                        select a.POINTS_GAINED).Sum();
            }
        }

        [DevExpress.Xpo.DisplayName(@"# of Items")]
        public Decimal NO_OF_ITEMS
        {
            get
            {
                var qAnswer = new XPQuery<EXAM_ACTUAL_ANS>(Session);

                return Math.Floor((from a in qAnswer
                                   where a.EXAM_ID == EXAM_ID && a.EMP_ID == EMP_ID
                                   select a.QUESTION_WORTH).Sum());
            }
        }

        [DevExpress.Xpo.DisplayName(@"Status")]
        public string RATING_STATUS
        {
            get
            {
                if(!TAKE_DATE.HasValue)
                    return "NO-SHOW";
                  

                return RATING >= EXAM_ID.PASSING_RATE ? "PASSED" : "FAILED";
            }
        }
    }

}

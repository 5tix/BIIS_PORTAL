using System;
using DevExpress.Xpo;
using DevExpress.Data.Filtering;
using System.Collections.Generic;
using System.ComponentModel;
using System.Linq;

namespace BI_EXAM.Models
{

    public partial class EXAM_EXAMINATION
    {
        public EXAM_EXAMINATION(Session session) : base(session) { }
        public override void AfterConstruction() { base.AfterConstruction(); }
        

        protected override void OnSaving()
        {

            if (Session.IsNewObject(this))
                DATE_CREATED = DateTime.Now;

            UP_BY_USER_ID = GetUserId();
            UP_BY_DATE = DateTime.Now;
            XpoHelper.OnSaving(this, Session.GetClassInfo(this));
            // SCHED_TIME_END = GetDateTime(EXAM_DATE, SCHED_TIME_END.TimeOfDay);
            // SCHED_TIME_START = GetDateTime(EXAM_DATE, SCHED_TIME_START.TimeOfDay);
            EXAM_DATE = GetDateTime(SCHED_TIME_START, SCHED_TIME_START.TimeOfDay);
            base.OnSaving();
        }

        string GetUserId()
        {
            if (System.Web.HttpContext.Current.Session["USER_ID"] != null)
                return System.Web.HttpContext.Current.Session["USER_ID"].ToString();

            return null;
        }
    

        DateTime GetDateTime(DateTime date, TimeSpan time)
        {
            return new DateTime(date.Year, date.Month, date.Day, time.Hours, time.Minutes, time.Seconds, time.Milliseconds);
        }

        public double DURATION
        {
            get
            {
                return Math.Floor(SCHED_TIME_END.Subtract(SCHED_TIME_START).TotalMinutes);
            }
        }

        public decimal TIME_REMAINING
        {
            get
            {
                if (STATUS != "FOR EXAMINATION")
                    return -1;

                if (fSCHED_TIME_START.Subtract(DateTime.Now).TotalMilliseconds >= 300000)
                    return -1;

                return Convert.ToDecimal(SCHED_TIME_END.Subtract(DateTime.Now).TotalMilliseconds);
            }
        }

        public bool HasManualChecking
        {
            get
            {
               return GROUP_QUESTIONs.Where(w => w.GROUP_TYPE == "ESSAY").Count() > 0;
            }
        }
    }

}

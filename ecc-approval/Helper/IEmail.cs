using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using BIIS_PORTAL.ecc_approval.Helper;
namespace BIIS_PORTAL.ecc_approval.Helper
{
    public class IEmail : ConnectionString
    {
        SendEmail EmailCode = new SendEmail();
        public string ApplicNo(string AppNo)
        {
            return $"EMIGRATION CLEARANCE CERTIFICATE{Environment.NewLine}No. {AppNo}";
        }
        public string HeaderTitle(string AppNo)
        {
            return $" CERTIFICATE OF EXEMPTION{Environment.NewLine}CE. No. {AppNo}";
        }
    }
}

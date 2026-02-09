using System;
using System.Collections.Generic;
using System.Drawing;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.swp.classes
{
    public class swpcardclass
    {
        private swpcardclass()
        {

        }
        private static readonly swpcardclass _swpcardclass = new swpcardclass();

        public static swpcardclass GetSwpcardclass()
        {
            return _swpcardclass;
        }
        public Image SWP_IMAGE { get; set; }
        public string SWP_FULLNAME { get; set; }
        public string SWP_CITIZENSHIP { get; set; }
        public string SWP_BIRTHDATE { get; set; }
        public string SWP_SEX { get; set; }
        public string SWP_ADDRESS { get; set; }
        public string SWP_APPLICNO { get; set; }
        public string SWP_CARDNO { get; set; }
        public string SWP_SWPNO { get; set; }
        public string SWP_PETNAME { get; set; }
        public string SWP_NATURE { get; set; }
        public string SWP_PETADDRESS { get; set; }
        public string SWP_POSITION { get; set; }
        public string SWP_ISSUEDON { get; set; }
        public string SWP_VALIDUNTIL { get; set; }
        public string SWP_MORNO { get; set; }
    }
}
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace BIIS_PORTAL.ecc.Helper
{
    public class ArpsSearchResponse
    {
        public decimal SCORE { get; set; }
        public string Id { get; set; }
        public string SSRN { get; set; }
        public string FullName { get; set; }
        public string LastName { get; set; }
        public string FirstName { get; set; }
        public string MiddleName { get; set; }
        public string Suffix { get; set; }
        public DateTime BirthDate { get; set; }
        public string Sex { get; set; }
        public string Citizenship { get; set; }
        public string CivilStatus { get; set; }
        public string PassportNo { get; set; }
        public string IssuedAt { get; set; }
        public DateTime Expiry { get; set; }
        public byte[] Face { get; set; }
    }
}